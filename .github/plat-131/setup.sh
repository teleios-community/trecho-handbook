#!/usr/bin/env bash
# Gets a new fork (or other copy) of trecho-handbook ready for ticket PLAT-131.
# Run by the "Set up PLAT-131" workflow. Safe to run more than once.
#
# It makes sure of two things and then switches the workflow off:
#
#   1. The PLAT-131 issue exists. In a new repository it is issue #1.
#   2. The branch rota-2027 exists and shares its history with main, so
#      that it can be merged into main through a pull request.
#
# Why the second one is needed: a fork keeps the shared history but may
# have been made with the default branch only, and then the branch is
# copied from the original. A copy made with "Use this template" (not the
# route the project uses, but handled) gets every branch as a separate
# commit with no history in common, which GitHub can't open a pull request
# between, so the branch is rebuilt on top of main.
#
# Needs: git, gh and jq (all present on GitHub's Ubuntu runners), and
#   GITHUB_REPOSITORY   owner/name of this repository
#   GH_TOKEN            a token that may write contents and issues, and
#                       disable a workflow
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source-path=SCRIPTDIR source=rota-2027.env
. "$here/rota-2027.env"

repo="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is not set}"
workflow="${PLAT131_WORKFLOW:-plat-131-setup.yml}"
# The two addresses can be overridden so that the script can be tested
# against repositories on local disk.
remote_url="${PLAT131_REMOTE_URL:-https://x-access-token:${GH_TOKEN:?GH_TOKEN is not set}@github.com/${repo}.git}"
upstream_url="${PLAT131_UPSTREAM_URL:-}"

problems=0

say() {
  echo "$*"
  if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then echo "- $*" >> "$GITHUB_STEP_SUMMARY"; fi
}
warn() {
  echo "::warning::$*"
  if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then echo "- **Warning:** $*" >> "$GITHUB_STEP_SUMMARY"; fi
}
problem() {
  echo "::error::$*"
  if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then echo "- **Not done:** $*" >> "$GITHUB_STEP_SUMMARY"; fi
  problems=$((problems + 1))
}

info="$(gh api "repos/$repo")"
# The workflow's own guard can't be trusted to keep it out of the template:
# a push event doesn't say whether the repository is a template. A fork of
# a template is marked as a template too, and is a copy like any other.
if [ "$(jq -r '.is_template' <<<"$info")" = true ] && [ "$(jq -r '.fork' <<<"$info")" != true ]; then
  say "This is the template itself, not a copy of it. Nothing to do."
  exit 0
fi
default_branch="$(jq -r '.default_branch' <<<"$info")"
has_issues="$(jq -r '.has_issues' <<<"$info")"
upstream="$(jq -r '.parent.full_name // .template_repository.full_name // empty' <<<"$info")"
if [ -z "$upstream_url" ] && [ -n "$upstream" ]; then
  upstream_url="https://github.com/${upstream}.git"
fi
pull_requests="$(gh api "repos/$repo/pulls?state=all&per_page=1" | jq 'length')"

# ---------------------------------------------------------------- the issue

title="$(sed -n '1s/^# //p' "$here/issue.md")"

if [ "$has_issues" != "true" ]; then
  problem "Issues are switched off in this repository, so the PLAT-131 issue can't be opened. Switch them on (Settings, General, Features, tick Issues), then run this workflow again."
else
  number="$(gh api "repos/$repo/issues?state=all&per_page=100" |
    jq -r '[.[] | select(has("pull_request") | not) | select(.title | startswith("PLAT-131"))] | sort_by(.number) | .[0].number // empty')"
  if [ -n "$number" ]; then
    say "The PLAT-131 issue is already open as #$number."
  else
    body="$(mktemp)"
    tail -n +3 "$here/issue.md" > "$body"
    number="$(gh api "repos/$repo/issues" -f title="$title" -F body=@"$body" | jq -r '.number')"
    rm -f "$body"
    say "Opened the PLAT-131 issue as #$number."
  fi
  if [ "$number" != "1" ]; then
    warn "The PLAT-131 issue is #$number, not #1, because something else took the first number. The project brief expects 'Closes #1'. See 'If the issue isn't number 1' in the README."
  fi
fi

# --------------------------------------------------------------- the branch

git fetch --quiet --force --prune "$remote_url" "+refs/heads/*:refs/plat131/heads/*"
main="refs/plat131/heads/$default_branch"
rota="refs/plat131/heads/$ROTA_BRANCH"
# The first commit of main: the original's first commit, in a fork.
root="$(git rev-list --max-parents=0 "$main" | tail -n 1)"

# Builds Adaeze's commit on top of the first commit of main, from a commit
# that holds her version of the files, and puts the branch there.
rebuild_branch() {
  local source="$1" tree commit changed
  tree="$(git rev-parse "$source^{tree}")"
  commit="$(
    GIT_AUTHOR_NAME="$ROTA_AUTHOR_NAME" GIT_AUTHOR_EMAIL="$ROTA_AUTHOR_EMAIL" GIT_AUTHOR_DATE="$ROTA_AUTHOR_DATE" \
      GIT_COMMITTER_NAME="$ROTA_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$ROTA_AUTHOR_EMAIL" GIT_COMMITTER_DATE="$ROTA_AUTHOR_DATE" \
      git commit-tree "$tree" -p "$root" -F "$here/rota-2027-message.txt"
  )"
  changed="$(git diff --name-only "$root" "$commit")"
  if [ "$changed" != "docs/on-call.md" ]; then
    problem "Couldn't rebuild $ROTA_BRANCH: it should differ from the first commit of $default_branch in docs/on-call.md only, and it differs in: $(echo "$changed" | tr '\n' ' '). See 'If the rota-2027 branch is missing' in the README."
    return 0
  fi
  git push --quiet --force "$remote_url" "$commit:refs/heads/$ROTA_BRANCH"
  say "Rebuilt $ROTA_BRANCH as one commit by $ROTA_AUTHOR_NAME on top of $default_branch."
}

if git rev-parse --verify --quiet "$rota^{commit}" > /dev/null; then
  if git merge-base "$main" "$rota" > /dev/null 2>&1; then
    say "The branch $ROTA_BRANCH shares its history with $default_branch. Nothing to do."
  else
    rebuild_branch "$rota"
  fi
elif [ "$pull_requests" != "0" ]; then
  say "There is no branch $ROTA_BRANCH, but this repository already has pull requests, so it is taken as merged and deleted. Nothing to do."
elif [ -z "$upstream_url" ]; then
  problem "There is no branch $ROTA_BRANCH and this repository doesn't say which repository it was copied from. See 'If the rota-2027 branch is missing' in the README."
elif ! git fetch --quiet --force "$upstream_url" "+refs/heads/$ROTA_BRANCH:refs/plat131/upstream" 2> /dev/null; then
  problem "There is no branch $ROTA_BRANCH and it couldn't be fetched from ${upstream:-the original repository}. See 'If the rota-2027 branch is missing' in the README."
elif git merge-base "$main" refs/plat131/upstream > /dev/null 2>&1; then
  git push --quiet "$remote_url" "refs/plat131/upstream:refs/heads/$ROTA_BRANCH"
  say "Copied the branch $ROTA_BRANCH from ${upstream:-the original repository}."
else
  rebuild_branch refs/plat131/upstream
fi

# ------------------------------------------------------------- switch off

if [ "$problems" -ne 0 ]; then
  echo "Set-up is not complete. This workflow stays switched on: fix what is listed above and run it again."
  exit 1
fi

# A copy made with every branch starts two runs, one per branch. The second
# finds the workflow already switched off by the first, and GitHub refuses to
# switch it off again.
state="$(gh api "repos/$repo/actions/workflows/$workflow" 2> /dev/null | jq -r '.state // empty' || true)"
if [ "$state" = disabled_manually ]; then
  say "Set-up is complete. This workflow is already switched off."
elif gh api -X PUT "repos/$repo/actions/workflows/$workflow/disable" > /dev/null 2>&1; then
  say "Set-up is complete. This workflow has switched itself off."
else
  warn "Set-up is complete, but this workflow couldn't switch itself off. That does no harm: it changes nothing when it runs again."
fi
