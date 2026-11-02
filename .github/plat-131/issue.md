# PLAT-131: On-call page lists two engineers who have left and a dead Enugu number

Raised by Tunde Bakare, Senior Platform Engineer.

The on-call page, `docs/on-call.md`, is wrong in two places. Last month a page went to someone who left in April, and the Enugu duty manager couldn't be reached on the number we publish.

## What to change

1. **Take Segun Ajayi and Halima Sani out of the rota table.** Both left Trecho in April 2026. Remove their rows. Don't put anyone in their place: the engineers who remain keep their order.
2. **Correct the duty manager line for Enugu (Holy Ghost), `ENU-HOL`.** The number on the page, +234 000 555 0205, was disconnected in August. The working number is **+234 000 555 0275**. Hauwa Bello's office in Operations confirmed it.

Nothing else on the page changes under this ticket.

## What to watch for

- Adaeze Okonkwo has a branch open, `rota-2027`, that changes the same table. Hers is merged first. Your change has to land on top of it with nothing lost from either: her 2027 rota stays, and the two engineers go.
- One commit for each change, so that the review can go commit by commit.
- Ngozi Eze's request about `scripts/notify.sh` travels in the same pull request, as its own commit.

## Done when

- [ ] Neither name appears on the on-call page.
- [ ] The Enugu line reads +234 000 555 0275.
- [ ] The 2027 rota from `rota-2027` is on the page.
- [ ] The pull request that closes this issue is merged.
