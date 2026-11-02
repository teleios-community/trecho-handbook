# Handing over the on-call shift

## When to use this

Every Monday at 09:00, Lagos time, when the primary shift passes to the next engineer in [the rota](../on-call.md#rota).

## Steps

1. The outgoing engineer lists every open ticket from the week in the team channel, with one line each: what it is, what state it's in, what is left to do.
2. The incoming engineer reads the list and asks about anything that isn't clear. The handover isn't finished until they say "I have it".
3. The incoming engineer checks that their phone number in the rota is the one they are carrying this week.
4. The incoming engineer sends a test message to the on-call chat room with `scripts/notify.sh "Handover test"` and sees it arrive.
5. The outgoing engineer stays reachable until 10:00 in case a question comes up.

## Escalate

If the incoming engineer hasn't appeared by 09:30, the outgoing engineer stays on call and tells the Engineering Manager. The number is under [How on-call works](../on-call.md#how-on-call-works).

## Afterwards

If the handover showed that the rota or a phone number is out of date, open a pull request against [the on-call page](../on-call.md) the same day.
