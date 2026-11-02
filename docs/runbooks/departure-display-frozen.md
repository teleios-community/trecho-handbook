# A departure display is frozen or blank

## When to use this

A terminal reports that a departure display in the concourse or at a bay has stopped updating, shows yesterday's departures, or is blank.

## Steps

1. Ask the person reporting it which terminal, which display, and whether it's one display or all of them. Write the terminal code in the ticket, for example `ENU-HOL`.
2. Open Waypoint for that terminal and compare it with what the display shows. If Waypoint is also wrong, stop here: this is a Waypoint problem, so tell the Waypoint team (see [Other teams](../on-call.md#other-teams)).
3. If Waypoint is right and one display is wrong, call the terminal's duty manager and ask for the display's controller to be switched off for ten seconds and on again. The numbers are under [Escalation contacts by terminal](../on-call.md#escalation-contacts-by-terminal).
4. If every display at the terminal is wrong, ask the duty manager whether the terminal's network link is up. A terminal with no link shows the last departures it received.
5. Wait five minutes, then ask the duty manager to read out the first line of the display. Compare it with Waypoint.

## Escalate

- Still wrong after a restart: raise a fault with the display supplier through the duty manager, who holds the contract details.
- More than one terminal at once: treat it as a Waypoint problem, not a display problem.

## Afterwards

Tell Passenger Support which terminal was affected and for how long, so that they can answer passengers. Note the display's label in the ticket: the same display failing twice in a month gets replaced.
