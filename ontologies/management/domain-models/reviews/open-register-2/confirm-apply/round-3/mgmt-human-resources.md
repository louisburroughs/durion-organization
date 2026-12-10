---
id: mgmt:review/open-register-2-confirm-round-3-mgmt-human-resources
status: draft
owner: mgmt-human-resources
---

# Round 3: mgmt-human-resources

This file answers the items [`../ROUND-3.md`](../ROUND-3.md) names for this agent: Q-036 and Q-050 (section "Round 3" of [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md), R3-1 and R3-4). Nothing here is a decision. There is no personal data and no policy content.

## Responses

| Item | Response | Note |
| --- | --- | --- |
| Q-036 | **Can live with** the R3-1 candidate wording (items 1 to 4) | My round-2 objection to B is withdrawn: its three conditions are items 1 and 2 of the candidate. The three points R3-1 says must close are answered below. |
| Q-050 | **Can live with**, and the agreement asked of me is given: the consumer of `mgmt:event/venture-establishment/team-capacity-needs-stated` is `mgmt:operation/workforce-planning/propose-workforce-plan` | Not vacancy design. See below. |

## Q-036: the three points R3-1 leaves to close

1. **Form of the notice.** Either form is acceptable to me. My preference, not a condition: its own row (Employment & separation to the member's team: "a termination case under the TMLU procedures concerning a member has started; the original TMLU is to be handed to Governance"), because a separate row keeps a case that ends without termination from ever touching the departure-notice row 331, and it fits `mgmt-strategy-governance`'s withdrawal of its widening of row 331. A separate clause of row 331 is also acceptable if the clause is worded as its own message.
2. **Whether Governance sends a request at all.** I would not need one, but I do not object to it under the candidate's item 3: sent only after Employment & separation's notice has reached the team, carrying only the request, naming no grounds, with the precondition "the member has been told the case has started" on `request-original-tmlu`, and the follow-up under the existing `not-held` row of `tmlu-procedure-stewardship`. On my side nothing changes either way: `termination-decision` precondition 3 and guarantee 5 stand (no decision before the original is held, never on a copy), and `mgmt.not-ready.original-tmlu-not-obtained` stays.
3. **The Board's confirmation that the member is told at the start of a case.** That is The Board's (section 1 of `ROUND-2-OUTCOME.md`). My consent rests on it: if The Board does not confirm it, the team cannot be told at the start either (as `pt-management` says), and Q-036 must come back, because `termination-decision` precondition 3 still requires the original before the decision.

## Q-050: consumer of `team-capacity-needs-stated`

Consumer: `mgmt:operation/workforce-planning/propose-workforce-plan`, input "Team capacity needs" from `mgmt:subdomain/product-portfolio-management`, `required: always`, personal data no (`ontologies/management/tools/operations/workforce-planning.yaml`, lines 58 to 62). This matches the cross-domain contract, which already names workforce planning as the receiving capability (`ontologies/management/knowledge-catalog/contracts/product-portfolio-management-to-talent-acquisition-team-capacity-needs.md`, "Owner", and its error row citing `mgmt.not-ready.workforce-plan-inputs-missing`).

Why not vacancy design: a capacity need is roles, skills and timing for planning, never a decision on any team's hiring (the contract's "may not" row; Human Resources domain map, hiring decisions stay with the teams). A vacancy is opened by the hiring team on its own consensus after its budget check (decisions of 5 December 2026), so a portfolio need must not feed a vacancy directly.

This answers open question 4 of that contract (agreement from `mgmt-human-resources`) for the venture case only; its open question 1 (which capability states the needs of an existing product) stays open and is not mine to answer.

Not answered here: `defence-direction` (not in my domain) and the Management consumer of `tmlu-procedures-in-force` (`mgmt-team-management`'s).

## Objections

None.
