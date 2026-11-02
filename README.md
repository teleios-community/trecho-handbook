# Trecho Platform handbook

How the Platform team at Trecho works: who is on call, who to ring at each terminal, and what to do when a known problem comes round again. It is kept in Git so that every change is reviewed and none is lost.

> This repository is the starting point for **Project 04, "Your first merged pull request"**, in the Teleios DevOps path. Trecho is an invented company. The people, the phone numbers and every address in this handbook are invented too.

## What's here

| Path | What it is |
| --- | --- |
| [`docs/on-call.md`](docs/on-call.md) | The on-call rota, and the escalation contacts for each terminal |
| [`docs/runbooks/`](docs/runbooks/README.md) | Runbooks: the steps for problems that come round again |
| `scripts/notify.sh` | Posts a message to the on-call chat room |
| `.github/workflows/docs-check.yml` | The check that runs on every pull request |
| `.github/pull_request_template.md` | The headings every pull request description uses |
| `.github/workflows/plat-131-setup.yml` and `.github/plat-131/` | One-off set-up for Project 04, explained below |

## Before you start Project 04

Your copy of this repository is a **fork**, on your own account. It is ready when these three things are true. Check them **before you open your first pull request**: issues and pull requests draw their numbers from the same counter, and the PLAT-131 issue has to be number 1.

1. The **Issues** tab shows one issue, **#1**, whose title starts with `PLAT-131`.
2. The branch list (**Code**, then the branch menu, then **View all branches**) shows `main` and `rota-2027`, and `rota-2027` is **1 commit ahead** of `main` and 0 behind.
3. The **Actions** tab lists two workflows, `docs-check` and `Set up PLAT-131`, and the latest run of `Set up PLAT-131` has a green tick.

The `Set up PLAT-131` workflow does the first two for you, once you have switched issues and workflows on.

### Making your fork

1. On `https://github.com/teleios-community/trecho-handbook`, choose **Fork**. Keep your own account as the owner and `trecho-handbook` as the name. **Untick "Copy the `main` branch only"**, so that `rota-2027` comes with it. Then choose **Create fork**.
2. A new fork starts with issues switched off. In your fork's **Settings**, **General**, **Features**, tick **Issues**.
3. A new fork's workflows don't run until you allow them. Open the **Actions** tab and choose the button that enables them.
4. Still in **Actions**, choose **Set up PLAT-131**, then **Run workflow**. Nothing has been pushed to your fork yet, so it won't have run by itself. It takes about a minute.
5. Refresh the page and check the three things above. Clone your fork after that.

### Pull requests stay in your fork

Every time you open a pull request, GitHub offers `teleios-community/trecho-handbook` as the **base repository**. Change it to your own fork before you create the pull request: your protection rules, your checks and issue #1 are all in your fork, and the original repository doesn't accept pull requests from learners.

Don't use **Sync fork** on your fork. You need nothing more from the original once you have started, and syncing can offer to discard your commits.

## If the set-up didn't work

Open **Actions**, then **Set up PLAT-131**, and read the summary of the latest run: it lists what was done and what wasn't. Fix what it names and choose **Run workflow** again. Running it twice does no harm. If the workflow is shown as disabled and you still need it, choose **Enable workflow** first.

If you can't get the workflow to run at all, do its two jobs by hand.

### If the issue is missing

Open the **Issues** tab and choose **New issue**. The text is in [`.github/plat-131/issue.md`](.github/plat-131/issue.md): the first line, without the `#`, is the title, and everything under it is the description.

### If the issue isn't number 1

Something else took the first number, usually a pull request opened before the issue existed. If you have only just made your fork, the simplest fix is to delete it (**Settings**, at the bottom of **General**) and fork again. If you've already done work in it, carry on: write `Closes` with the number your PLAT-131 issue really has, and say so when you submit.

### If the `rota-2027` branch is missing

Usually **Copy the `main` branch only** was left ticked when the fork was made, and the set-up workflow couldn't fetch the branch from the original. This also applies if the branch is there but GitHub says there isn't anything to compare when you try to open its pull request. Build the branch yourself, in a clone of your repository, before `main` has any new commits:

```bash
git switch main
git fetch https://github.com/teleios-community/trecho-handbook.git rota-2027
git switch -c rota-2027 main
git restore --source=FETCH_HEAD -- docs/on-call.md
git add docs/on-call.md
git commit --author="Adaeze Okonkwo <adaeze.okonkwo@trecho.example>" -F .github/plat-131/rota-2027-message.txt
git push --force origin rota-2027
```

`git switch -c` fails if you already have a local branch called `rota-2027`. Delete it with `git branch -D rota-2027` and run that line again.

## The docs-check

Every pull request runs one check, `docs-check`. It fails if a Markdown file breaks the style rules in `.markdownlint-cli2.yaml`, or if a link from one page to another points at a file or a heading that doesn't exist. When it fails, click **Details** beside the check: the log names the file, the line and the rule.

The check also runs when `main` changes, and you can start it by hand from the **Actions** tab. If `docs-check` isn't offered when you search for it in your branch protection settings, it hasn't run in your repository yet: run it once by hand, wait for the tick, and search again.

## Licence

MIT. See [LICENSE](LICENSE).
