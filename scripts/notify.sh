#!/usr/bin/env bash
# notify.sh: post a message to the Platform on-call chat room.
#
# Usage: scripts/notify.sh "Message text"
#
# The chat room only accepts posts from inside Trecho's network, so from
# anywhere else this script reports that it couldn't send.

WEBHOOK_URL="https://hooks.trecho.test/chat/platform-oncall/Xq7RmT2v-Lc9KdWp4-ZsNb8HyG-f3Jt6AeU"

if [ "$#" -ne 1 ]; then
  echo "Usage: notify.sh \"Message text\"" >&2
  exit 2
fi

message="$1"

if curl --fail --silent --show-error --max-time 10 \
  --header "Content-Type: application/json" \
  --data "{\"room\": \"platform-oncall\", \"text\": \"${message}\"}" \
  "$WEBHOOK_URL" > /dev/null; then
  echo "Sent to the on-call chat room."
else
  echo "notify.sh: the message was not sent." >&2
  exit 1
fi
