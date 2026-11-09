# On-call

The Platform team keeps one engineer on call for Trecho's internal systems: the terminal status page, the staff handbook site, the internal servers they run on, and the platform underneath Waypoint. This page says who is on call, how to reach them, and who to call at each terminal when the fault is on site.

If this page is wrong, somebody gets paged who can't help. Fix it through a pull request as soon as you notice.

## How on-call works

- A shift is one week. It starts on Monday at 09:00 and ends the next Monday at 09:00, Lagos time.
- One engineer is **primary**. The next engineer in the rota is **secondary**, and takes the page if the primary hasn't acknowledged it within 15 minutes.
- Pages go to the phone number in the rota. The on-call chat room gets a copy of every page, sent by `scripts/notify.sh`.
- Swaps are fine. Agree the swap in the team channel, then change this page through a pull request before the shift starts.
- If neither engineer has answered after 30 minutes, call the Engineering Manager, Adaeze Okonkwo, on +234 000 555 0100.

## Rota

The rota for 2027. It starts on Monday 4 January 2027. Engineers take the primary shift in the order of this table, one week each, and then the table starts again. The last column gives each engineer's first primary week of the year.

| Engineer | Role | Phone | First primary week in 2027 |
| --- | --- | --- | --- |
| Kemi Alabi | Platform Engineer | +234 000 555 0113 | 4 January |
| Tunde Bakare | Senior Platform Engineer | +234 000 555 0111 | 11 January |
| Segun Ajayi | Platform Engineer | +234 000 555 0112 | None |
| Chidi Okafor | Platform Engineer | +234 000 555 0115 | 18 January |
| Halima Sani | Site Reliability Engineer | +234 000 555 0114 | None |
| Yusuf Danjuma | Platform Engineer | +234 000 555 0116 | 25 January |

## What the on-call engineer does

1. Acknowledges the page within 15 minutes.
2. Finds the matching runbook in [the runbook list](runbooks/README.md) and follows it. If there isn't one, works the problem and writes the runbook afterwards.
3. Posts in the on-call chat room when the work starts, when the cause is known, and when it's fixed.
4. Calls the terminal's duty manager if the fault is at a terminal. The numbers are in the next section.
5. Writes a short note in the ticket before the shift ends: what happened, what was done, what is left.

## Escalation contacts by terminal

When the fault is at a terminal (power, the network link, a departure display, a ticket gate), the on-call engineer calls that terminal's duty manager. The line is answered at any hour.

| Terminal | Code | Duty manager line |
| --- | --- | --- |
| Lagos (Jibowu) | `LOS-JIB` | +234 000 555 0201 |
| Lagos (Oshodi) | `LOS-OSH` | +234 000 555 0202 |
| Abuja (Utako) | `ABJ-UTK` | +234 000 555 0203 |
| Ibadan (Challenge) | `IBA-CHL` | +234 000 555 0204 |
| Enugu (Holy Ghost) | `ENU-HOL` | +234 000 555 0205 |
| Port Harcourt (Waterlines) | `PHC-WTL` | +234 000 555 0206 |
| Kano (Sabon Gari) | `KAN-SBG` | +234 000 555 0207 |

If a duty manager line isn't answered, call Operations on +234 000 555 0300 and ask for the Head of Operations' office.

## Other teams

| For | Ask | How |
| --- | --- | --- |
| Waypoint, the passenger app | Ibrahim Musa, Tech Lead | The Waypoint team channel |
| Anything that might be a security incident | Ngozi Eze, Security Engineer | Phone first: +234 000 555 0120 |
| Telling passengers and terminal staff | Funke Adeyemi, Passenger Support Lead | The support channel |
