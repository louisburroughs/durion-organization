---
id: mgmt:review/open-register-4-round-2/bss-procurement-advisory
status: draft
owner: Business Support Team
---

# Round 2: bss-procurement-advisory

Items answered: the two T items whose rows name this agent (bss4-040, pt4-052) and the two conflicts that name it (C13, C22). bss4-069 and bss4-070 are P rows and go to The Board, so they are not answered here.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss4-040 | Can live with | The candidate wording as written: the first warning goes at once; a single warning if the date is 7 days away or less | It is this agent's round 1 answer. The warning exists to give the team time to decide without the advice (Procurement Advisory 3), and it applies P-06's two dates without setting a new period. `pt-finance` should make the "when" cell of the warning row in `team-vendor-management.md` (line 46) match. |
| pt4-052 | Can live with | (a), with one wording point | The request is optional and carries the budget line and amount only if the team chooses, which is exactly bss3-034; it never gates `check-purchase-fit` (`procurement-advice-is-advisory`). Wording point: the receiving subdomain is Sourcing & purchasing advice, so the `consumes` entry is this domain's: add it on `bss:operation/budget-and-limit-guidance/check-fit-within-budget-and-limits` and replace the note "No operation for the team to make the request" in `budget-and-limit-guidance.yaml` (and contract open question 1 of the cross-domain contract). |
| C13 | Can live with | Park in the Management domain map's open questions if `mgmt-shared-operations` gives no proposal for "used across teams" | A dependency, not a conflict: the rule and the list of shared vendors are `mgmt-shared-operations`'s (`shared-vendor-contract-ownership.md` guarantees 9 to 11). It changes no journey stage, owner or specification outcome in this domain beyond the bss4-070 Proposal, which goes to The Board as a P row. |
| C22 | Can live with | `mgmt-shared-operations`'s reading: P-05 covers Business Support's own purchases of outside help or training (and, as `mgmt-strategy-governance` adds for mgmt4-037, any team's purchases from its own team budget); it does not cover purchases for the corporation, which P-39 governs | P-05's recorded title is "The limit when Business Support buys outside help or training" (Business Support `decisions-steward-survey.md`, bss3-053), so "every team" means the teams' own buying. Read this way there is no contradiction with mgmt4-037 and no specification outcome changes; park the clarifying wording in the Management domain map's open questions beside mgmt4-037. I would object only if P-05 were read to bind corporate purchases. |

## Cross-team conflicts

None beyond C13 and C22 above. Checked: `pt-finance` (`team-vendor-management` warning row; `request-budget-and-limit-guidance` in pt4-052), `mgmt-shared-operations` (corporate purchasing, shared vendors), `bss-financial-advisory` (named on pt4-052; it does not hold the receiving operation).
