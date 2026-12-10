---
id: mgmt:domain-model/review/open-register-2/choices
status: draft
owner: Management Team (Governance)
---

# Second open register: choices for The Board

Drawn on 10 December 2026 from [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md) (sections "Consent, choice of options (7)" and "For The Board"). **This file decides nothing and invents nothing.** Round 2 left no item unresolved, so no round 3 was run. Each "Proposed pick" is the preference the responding agents stated in round 2, a proposal until The Board's answer is recorded in [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md). Every option below is acceptable to every responding agent unless the row says otherwise. Questions are put to The Board one at a time, in the order below.

## Choices between options (consent on more than one)

| # | Item | Question | Options acceptable to all | Proposed pick |
| --- | --- | --- | --- | --- |
| 1 | mgmt2-011 | How the founder-role case (the board states the need, defines the vacancy and selects) is shown in `mgmt:journey/mgmt-member-hiring`; this also asks whether journey branches may be used beyond the fraud journey | A: a branch `founder-role` that `omits` the team's stages 1, 3 and 6, with the note "the team gives the board its view"; B: the same branch shown by stage `variants` adding `mgmt:role/board-member` to stages 1, 3 and 6; C (only if branches stay limited to the fraud journey): an `omit-capability` deviation | B (both agents prefer it); it needs branches allowed beyond the fraud journey and a branch shown through `variants` alone counted by `validate_graphs.py` |
| 2 | bss2-018 | In `bss:journey/profit-participation-calculation` the use moves to stage 4 with a `requires` edge: keep or replace the reverse `relates_to` | A: keep it; B: replace it | Either (neither agent minds); B is the tidier graph |
| 3 | tech2-044 | Stage 6 sender of the reply and credit back to Local innovation is `product-team-innovation-intake`; C also closes open question 2 of `innovation-generalization` | B: leave open question 2 open; C: close it (the meaning check is by advice; approval does not wait; the origin team's advice is an offer and does not bind it to adopt) | C (`pt-product-evolution` prefers it; `tech-experimentation-innovation` accepts B or C) |
| 4 | pt2-001 | Edges for the customer breach notice: `pt:capability/customer-breach-notice-delivery` `requires` the approved notice (FINAL-SET pt-056); retire the older `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling` | B: the `requires` edge only; B+: also `relates_to` `bss:subdomain/privacy-data-protection` | B (`bss-data-management-security` does not need the second edge; `pt-customer-experience` accepts it) |
| 5 | pt2-024 | After a "does not fit" result, the revised draft budget never opens the vacancy for that hire; when may a later check give "fits"? | A: only in a new journey, against the budget in force; B: never against a budget the team changed by its own consensus so that the hire fits | A (closest to the decision of 5 December 2026 that the budget check is a check, not an approval); each agent accepts the other |
| 6 | pt2-025 | Does `role-and-pay-frameworks` stay at stage 1 of `bonus-structure-and-payout`? | A: it stays, the `precedes` edge is dropped, the stage reads "the corporate bonus and pay rules" and the entry and contract say "beside"; B: it is removed from stage 1 | B (`pt-finance` and `mgmt-human-resources` prefer it) |
| 7 | pt2-047 | Which capability disposes of AI agent logs | A: `backup-and-restore-operation`, after `production-ai-agent-oversight` confirms that no open AI-agent incident or review still needs them; B: `production-ai-agent-oversight` | B (`pt-product-development` prefers it) |

## Points the agents raised for The Board

| # | Item | Point | Proposed answer |
| --- | --- | --- | --- |
| 8 | tech2-017 | Conflict 20 (a TMLU is recorded after the agreement of those affected; whole-team consensus only for a dispute) and FINAL-SET bss-118 (a renegotiation after a held review needs the consensus of the member and the team) say different things. Round 2 reached consent on B, holding the Technical Team to Conflict 20; `bss-team-management` reads bss-118 as the later, specific rule for Business Support's own TMLUs | Keep both: bss-118 applies to Business Support's own renegotiations, Conflict 20 to the other teams (no change to the Technical Team) |
| 9 | tech2-012 | Is Technical Team Management 8 (each team keeps its own conflict-of-interest shape until Governance's rule exists) superseded by Management Team Management 10 (one shape)? The Technical contract already follows the latter | Yes: mark it superseded |
| 10 | mgmt2-065 | When the member in a termination case works in Governance, Governance would hold the TMLU original about one of its own people, while Team Management 8 and 9 send complaints about someone in Governance to Employment & separation | Park it: which role holds the record is a role question (kept open under Management open question 13) |

## Not a team question

- mgmt2-059 (whether a member's own TMLU is a personal stake): policy content (P), kept open under Management open question 13, with `pt-management`'s wording as a proposal for Governance's conflict-of-interest rule.
