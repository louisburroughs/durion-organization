---
id: mgmt:review/open-register-2-confirm-round-3-outcome
status: draft
owner: Management Team
---

# Confirmation apply, round 3 outcome (10 December 2026)

Collated by the knowledge steward on 10 December 2026 from [`ROUND-3.md`](ROUND-3.md), the "Round 3" section of [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md) and the 15 files in [`round-3/`](round-3/). **This file settles nothing and invents nothing.** Every wording is a proposal until The Board's answer is recorded. No agent objected in round 3. Where an agent labelled something a Proposal, it keeps the label. The choices that remain for The Board are in [`CHOICES.md`](CHOICES.md).

## Counts

| Result | Items | Item ids |
| --- | --- | --- |
| Consent | 3 | Q-047, Q-052, Q-130 |
| Consent with condition | 9 | Q-036, Q-049, Q-050, Q-067, Q-095, Q-104, Q-119, Q-126, Q-135 |
| Stand aside (whole item) | 0 | none (agents stood aside only on parts, named below) |
| Still for The Board | 0 as team items; the Board confirmations attached to Q-036, Q-104, Q-119, Q-126 and Q-135 are in the section "Items whose consent depends on The Board" | |
| Objection | 0 | none |

Responses: the 15 files in `round-3/` answer every item `ROUND-3.md` assigns. One part has no consenting answer: `defence-direction` (Q-050).

## Items whose consent depends on The Board

- **Q-036:** every form rests on The Board confirming that the member is told at the start of a termination case. `mgmt-human-resources` states that if The Board does not confirm it, Q-036 must come back. `pt-management` says the same (the team cannot be told at the start either).
- **Q-126:** the two Proposals that widen two capabilities across teams (availability view and hand-over for Product portfolio management) go to The Board; both codes stay open until it confirms.
- **Q-135:** stage 7 of `pt:journey/production-release` changes, so The Board confirms.
- **Q-104:** `record-withdrawal` is a Proposal of `mgmt-human-resources`; it becomes a decision only when The Board confirms it (`bss-team-management`).
- **Q-119:** the stage 3 change of `tech:journey/mcp-generator-release` goes to The Board with the other journey stage changes (ROUND-2-OUTCOME section 2, J4).
- **Q-067:** nothing is applied until the vendor-check move (Q-100, option a) is agreed; Q-100 changes a capability and a journey's stages (ROUND-2-OUTCOME section 2, C3 and J7 to J11).

## The items

### Q-036: who tells the team that a termination case has started

**Responses:** `mgmt-human-resources`, `pt-management`, `mgmt-strategy-governance`: can live with the R3-1 candidate (items 1 to 4). Informed: `bss-team-management`, `tech-team-management`, `context-map-cartographer` (no response needed).

**Result: Consent with condition.** The condition is The Board's confirmation that the member is told at the start of a case.

**Agreed wording:**

1. Employment & separation tells the team that a termination case concerning the member has started, when the case starts and after the member has been told that it has started.
2. The notice is its own message and its own context-map row, separate from the departure notice (row 331), so a case that ends without termination produces no departure notice. It says only that a case under the TMLU procedures concerning the member has started and that the original TMLU is to be handed to Governance; it never states the grounds.
3. No routine request goes from Governance. Governance acts only if the original does not arrive, under the existing `not-held` row of `tmlu-procedure-stewardship`, and that follow-up keeps the precondition "the member has been told the case has started". If the team prefers a request after the notice, that is also acceptable to all three: it is sent only after the notice has reached the team, carries only the request and names no grounds.
4. The same row is drawn for the Business Support and Technical Teams; on their side only the input's `from` changes.

**Points the round closed:** (1) form of the notice: all three can live with either form; all three prefer its own row (a preference, not a condition); `mgmt-strategy-governance` withdraws its widening of row 331 and the mirror rows that carried the cue. (2) A Governance request: `mgmt-human-resources` would have none; `mgmt-strategy-governance` can live with none; `pt-management` slightly prefers one message and can live with either. (3) The Board's confirmation: not the agents' to give.

**Stays as it is:** `termination-decision` precondition 3 and guarantee 5 (no decision before the original is held, never on a copy); `mgmt.not-ready.original-tmlu-not-obtained`.

**Leaves for the apply (after The Board's answer):**
- A new row, Employment & separation to the member's team, in the Management, Business Support and Technical maps; in the Product Team map the row comes into Responsibilities & TMLUs (Product Team `context-map.md` line 285); the departure row (line 281) stays. `context-map-cartographer` draws them, then `python3 scripts/generate_diagrams.py`.
- Withdraw the widening of row 331 and its mirror rows.
- `request-original-tmlu` keeps the precondition "the member has been told the case has started"; `tmlu-procedure-stewardship` gains no new sending operation if there is no routine request, and gains the sending operation if a request after the notice is chosen.
- `bss-team-management` and `tech-team-management` change the input's `from` in their tool designs.

### Q-047: codes kept open after the owning agents rejected the matches

**Responses:** `mgmt-finance-investor-relations` (objection withdrawn), `pt-finance`, `mgmt-risk-compliance`: can live with the R3-2 candidate.

**Result: Consent.**

**Agreed wording:** replace "no responder proposes retiring any of the six named codes" with the R3-2 sentence: `mgmt-finance-investor-relations` proposes retiring `mgmt.undecided.team-budget-not-available-for-spend-report` with no replacement, because the message it said was missing now exists (the row "Product Teams to Accounting & financial reporting: the team's agreed budget, registered", from which Payables reads) and for a team not yet registered the spend report goes out with the spend only and states that no agreed budget is registered. The other five named codes stay open. `mgmt-shared-operations`' doubtful codes all stay open (including `purchase-need-handover-not-agreed`). `mgmt-risk-compliance`'s Proposal to retire `compliance-part-in-offering-filing` stands.

**Attribution correction** (from `mgmt-finance-investor-relations`): the spend-only behaviour is not a recorded decision in its own words. The sentence reads "(Proposal, resting on SS Finance & Investor Relations 1 and conflict 6)" where it cites the decision.

**Conditions (all accepted):**
- The retirement of `compliance-part-in-offering-filing` removes only the stop on a call beside Offering filings; the gate clearance and the inquiry takeover in `regulatory-filings-and-inspections` stay (Finance & Investor Relations 14). Compliance's part in an offering remains the securities and offering rules on row 74.
- No responder showed a recorded decision that a spend report to a team not yet registered must be withheld. If one appears, `mgmt-finance-investor-relations` keeps the code open.
- `mgmt-risk-compliance`'s other doubtful codes stand as in its round-1 table: rows 65 and 87 retire once the Q-083 row is drawn, row 79 once Q-078 is applied, row 82 stays conditional on `mgmt-strategy-governance`.

**Stood aside:** `mgmt-risk-compliance` and `pt-finance` on the retirement of the spend-report code (not their code; `pt-finance` confirms it from the Finance side).

**Leaves for the apply:** retire the spend-report code (one error row in `team-spend-reporting`, contract and tool design; only Management files cite it; no Finance file changes); retire `compliance-part-in-offering-filing`; no journey stage, capability owner or specification outcome changes.

### Q-049: typed edges for facilitation, escalation and product handover

**Responses:** `pt-management`: Proposal (edge 1 and 2), stands aside on edge 3. `bss-coaching-advice`: Proposal agreeing with edge 1; information on edge 2 (no objection to either type); stands aside on edge 3. `pt-product-development`: answer on edge 3 (rests on a recorded decision, Product Evolution 14), stands aside on edges 1 and 2.

**Result: Consent with condition.** The edge type is a Proposal (no decision names it).

**Agreed wording:**

1. `pt:capability/deadlock-escalation` **`requires`** `bss:capability/consensus-facilitation`, drawn in the Product Team graph. It replaces `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation`, which is removed from the Business Support graph. Basis: precondition 3, guarantee 3 and the error row `pt.not-ready.consensus-facilitation-not-tried` of the `deadlock-escalation` contract; Strategy & Governance 7; Business Support Coaching & Advice 1.
2. `pt:capability/facilitation-and-mediation-requests` `precedes` `pt:capability/deadlock-escalation` stays `precedes`, with its note reworded: "Every request for consensus facilitation goes through this capability (Management 11); the condition on escalation is carried by `deadlock-escalation` `requires` `bss:capability/consensus-facilitation`. Order only."
3. `pt:capability/product-handover` `requires` `pt:capability/on-call-and-operating-procedures` is already in the Product Team graph (line 26242; basis Product Evolution 14); no new edge.

**Conditions:**
- The `requires` in edge 1 means facilitation was **tried**, not that it succeeded; it does not cover a reserved matter (referred, not escalated; Q-046); its `basis` names consensus facilitation only, not conflict coaching, mediation or `escalation-readiness-guidance` (`bss-coaching-advice`).
- Edge 3 holds for confirming a **transfer's** handover (stage 7 of `pt:journey/product-transfer`); it is not widened to the cover handover (`pt:journey/product-cover-handover`), which is for `pt-product-evolution` to say (`pt-product-development`).
- `pt-product-evolution` owns `product-handover` and was not asked in round 3; the graph and contract already carry the edge, so nothing is asked of it beyond being informed.

**Leaves for the apply:**
- Add edge 1 and remove the Business Support `precedes` edge (line 25127 of the Business Support graph); reword the note of the `facilitation-and-mediation-requests` edge (Product Team graph line 26842); cite the `facilitation-and-mediation-requests` contract's guarantee 4 in edge 1's basis if it is already reworded for every matter, otherwise it is a work item.
- In `deadlock-escalation.md` "Related capabilities" (lines 113 and 115): the `consensus-facilitation` row becomes the `requires` edge, the request row keeps `precedes`, and "left for the steward" is removed from both.
- Fix the on-call contract row: in `on-call-and-operating-procedures.md`, replace the row "`product-handover` precedes `on-call-and-operating-procedures`" (line 93) with the `requires` row ("Approved runbooks and receiving members on call, before a transfer's handover is confirmed (Product Evolution 14; `product-handover` precondition 3)"); remove the "Not reported" paragraph (line 98); in open question 1 (line 112) remove the words listing the `requires` edge for the steward.
- Run `python3 scripts/validate_graphs.py`.

### Q-050: Management `consumes` entries

**Responses:** `mgmt-human-resources`: can live with, agreement given. `mgmt-team-management`: can live with, agreement given.

**Result: Consent with condition on two parts; no consenting answer on the third.**

**Agreed wording:**
- `mgmt:event/venture-establishment/team-capacity-needs-stated` is consumed by `mgmt:operation/workforce-planning/propose-workforce-plan` (input "Team capacity needs" from `mgmt:subdomain/product-portfolio-management`, `required: always`), not by vacancy design: a capacity need never decides any team's hiring, and a vacancy is opened by the hiring team on its own consensus after its budget check. This answers open question 4 of the cross-domain contract for the venture case only; its open question 1 (which capability states the needs of an existing product) stays open.
- `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force` is consumed by `mgmt:operation/member-tmlu-agreement/propose-tmlu-draft` (its input "The TMLU procedures" from `mgmt:subdomain/governance`, which stays `required: open` until the procedures' content is recorded). Format: Q-051 option B (one event, second consumer in Responsibilities & TMLUs); `mgmt-team-management` can also live with option A on `mgmt-strategy-governance`'s condition; the form is Governance's to choose.

**Condition:** the Management `context-map.md` has no row from Governance to Responsibilities & TMLUs; the consumer needs one ("Governance | Responsibilities & TMLUs | The TMLU procedures in force and their changes"). It needs `mgmt-strategy-governance`'s agreement, which was not asked in round 3.

**Proposal** (`mgmt-team-management`, not a condition): `record-tmlu-agreed` reads which version of the procedures was in force when the negotiation opened, as an input fact (builds on Q-051 point 5).

**No answer:** `defence-direction` (not `mgmt-strategy-governance`'s; nobody else answered). It stays open.

**Leaves for the apply:** `tools/operations/workforce-planning.yaml` consumer entry; `member-tmlu-agreement.yaml` (input note line 97, open question 4), contract `member-tmlu-agreement.md` (Inputs line 45, open question 3, line 111), and the event's consumer list in `tmlu-procedure-stewardship.yaml`; the new row drawn by `context-map-cartographer` once `mgmt-strategy-governance` agrees; `member-tmlu-record-keeping` operations consume no event.

### Q-052: Product Team rows with no exact receiving operation

**Responses:** `pt-management`: can live with, agreement given.

**Result: Consent.** `mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published` is consumed by `pt:operation/mandatory-change-planning/propose-plan`, which already takes the declared change and its date as an input from `mgmt:subdomain/shared-services-management`. Fits Product Team Management 17.

**Leaves for the apply:** reword the note at line 260 of `mandatory-change-planning.yaml` ("not as a consumed event"); choosing the other receiving operations in the Product Team files stays `pt-management`'s work item, not a point of consent.

### Q-067: edges for the vendor-check move

**Responses:** `bss-people-enablement`: can live with, agreement given.

**Result: Consent with condition.** The condition is that nothing is applied until Q-100 option (a) is agreed (it follows that option).

**Agreed wording:** add `uses` `bss:capability/vendor-security-requirements` at `bss:journey/recruiting-partner-engagement` stage 3 and `bss:journey/recruiting-partner-sourcing-advice` stage 3, keeping the guidance's `uses`; `external-training-programme-adoption` stage 3 already uses both. The two existing `precedes` edges to `vendor-security-requirements-guidance` (from `recruiting-partner-search` and `external-training-programme-sourcing`) stay.

**Proposal** (`bss-people-enablement`, rests on the Q-067 rule and Data Management & Security 12; consent of `bss-data-management-security` to the rule covers it; it can live with keeping only the stage-order edges if that agent prefers no new typed edge):
- `bss:capability/recruiting-partner-search` `precedes` `bss:capability/vendor-security-requirements`. Basis: the two recruiting-partner journeys. Note: "Stage 2 before stage 3. The partners to check come from the search, but a team may name a vendor itself, so this is not `requires`."
- `bss:capability/external-training-programme-sourcing` `precedes` `bss:capability/vendor-security-requirements`. Basis: `external-training-programme-adoption` (stage 2 before 3) and `external-programme-adoption` (stage 1 before 2). Note: "A judgment that no provider fits needs no check (Q-101), so this is not `requires`."
- Reword the note on the existing `external-training-programme-sourcing` `precedes` `vendor-security-requirements-guidance` edge from "before the provider's check at stage 3" to "before the explanation of the check at stage 3".

**Open, narrowed:** `bss.undecided.vendor-check-required` covers only whether a provider that receives no personal or restricted data needs a check, and whether a renewal needs a re-check; both are `bss-data-management-security`'s.

**Leaves for the apply:** the edges above, together with the journey stage changes J7 to J11 and `bss-procurement-advisory`'s optional edge `sourcing-options-advice` `precedes` `vendor-security-requirements` (apply with the rest or leave for the steward).

### Q-095: `bss.undecided.disputed-figure-route`

**Responses:** `pt-finance`: can live with, condition met.

**Result: Consent with condition.** `pt-finance` reads `mgmt-finance-investor-relations`' round-2 consent (consistent with Finance & Investor Relations 10) as covering the second leg: a disputed figure that does not feed pay is explained under Financial Advisory 9 and, where the books are wrong, corrected in Accounting & financial reporting.

**Agreed wording:** the wide reading of Round 2 stands. `bss.undecided.disputed-figure-route` retires; `pt-finance` drops its three citations in `product-p-l-review` (contract, tool design, capability entry; W-48) with no narrowed Product Team code.

**Condition:** `mgmt-finance-investor-relations`' round-3 file does not state whether its consent covered that leg. If it says its consent did not, `pt-finance` falls back to a narrowed Product Team code for that leg only. The apply confirms this with `mgmt-finance-investor-relations`.

**Leaves for the apply:** widen Business Support `context-map.md` line 266 to "Dispute of a figure in an explained P&L, from Team budget & P&L" with its Product Team mirror (`bss-financial-advisory`, per Q-095 round 2).

### Q-104: own hire approval, decline or withdrawal coming back

**Responses:** `bss-team-management`, `pt-management`: can live with `mgmt-human-resources`' Proposal.

**Result: Consent with condition.** It is `mgmt-human-resources`' Proposal until The Board confirms it.

**Agreed wording:** a new command `mgmt:operation/new-hire-intake/record-withdrawal` emitting `mgmt:event/new-hire-intake/selected-person-withdrew` to the handing-over team's Membership & hiring, carrying only the fact that the person withdrew (no reason, no other personal data). What the team does next (reopen selection or close the vacancy) is in Membership & hiring and not part of the message. When Business Support is the handing-over team, the output's `to` includes `bss:subdomain/membership-hiring` beside `pt:subdomain/membership-hiring`, as already set for `approve-hire` and `decline-hire`.

**Leaves for the apply:** the new operation and event on the Talent acquisition side; the row "Talent acquisition | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring | Into Business Support" in both maps now has an emitter for all three outcomes; `pt-management` names the receiving operation in `member-selection-and-hiring` (its work item, not a condition; the code `mgmt.withdrawn.selected-person-withdrew` is already cited at line 173 of that tool design). Until The Board confirms, the withdrawal part of the row has no emitter and the apply lists it.

### Q-119: generator permission-mapping check

**Responses:** `bss-data-management-security`: can live with option B as collated, the answer is that `bss:capability/security-policy-and-standards` **stays** at stage 3; stands aside on an optional `requires` edge to a Standards capability.

**Result: Consent with condition.** The condition is The Board's confirmation of the stage change (J4).

**Agreed wording:** option B stands (remove `mcp-tool-catalog-generation` `precedes` `security-policy-incorporation`, not redrawn, not `requires`). At stage 3 of `tech:journey/mcp-generator-release`: `uses` `tech:capability/mcp-tool-catalog-generation` is added, `security-policy-incorporation` leaves, and `bss:capability/security-policy-and-standards` stays. It supplies the published security policies (published only, never a draft); it does not check the mapping, approve the generator version or sign off a release. The role `bss:role/security-risk-architect` stays as a contributor who advises on the policy, not an approver. No new `requires` or `precedes` edge goes to `security-policy-and-standards`.

**What would change `bss-data-management-security`'s mind:** if `tech-architecture-standards` and `mgmt-shared-operations` record that the approved permission-mapping standard fully incorporates the relevant security policies, it could live with the capability leaving stage 3 on condition that the stage is renamed so it no longer says "against security policy" (for example "against the approved permission-mapping standard") and the role leaves too. It would object to wording that makes Security policy & risk approve or sign off a generator version.

**Optional edge:** nobody asked for a `requires` edge to Standards' capability; `mgmt-shared-operations` (`technical-standards-approval`) and `tech-architecture-standards` (`standards-publication-and-versioning`) would first have to agree one name. Not needed under B.

**Leaves for the apply:** remove the `precedes` edge; the stage 3 change; no capability's owner or specification's outcome changes.

### Q-126: Technical codes kept open

**Responses:** `tech-talent-development`: can live with both Proposals. `pt-product-ontology`: can live with both of `tech-knowledge-engineering`'s Proposals.

**Result: Consent with condition.** The condition is The Board's confirmation of the two widened Proposals (below).

**Agreed wording:**
- **Availability** (`tech.undecided.availability-outside-receiving-teams`; Proposal): Transfer candidate availability serves Product portfolio management the same counts-and-consent view it gives a selecting team, on a new context-map row (from Transfer candidate availability to Product portfolio management); Product portfolio management selects only when it forms a new team's first members or rebuilds a team that has lost most of its people; the member must agree (Human Resources 10). Condition of `pt-management`, accepted by `tech-talent-development`: the view does not replace a running Product Team's own selection of members from the Technical Team, which sits in Membership & hiring. `mgmt-strategy-governance` can live with it; `mgmt-human-resources` stood aside.
- **Hand-over** (`tech.undecided.hand-over-outside-receiving-teams`; Proposal): Member transfer handover runs for every agreed move the member consents to, and its receiver is the team the member joins. `mgmt-human-resources` and `mgmt-strategy-governance` agree.
- `tech.undecided.ontology-method-change-notice-not-defined`: retire with no replacement; a Product Team learns of a revised or withdrawn method from the method events on the existing "Ontology methods and coaching" row, and the notice binds no team (Knowledge Engineering 1; Product Ontology 16). The Product Ontology side already consumes all three events; no Product Team file changes.
- `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed`: retire with no replacement in `reverse-engineer-existing-product`; Product Ontology 17's terms cover a running product's decision records and business-rule documents as well as its code and stories (only at the team's request; drafts labelled proposals the team reviews; documents become evidence; conflicts with the code listed as gaps for the steward). Product Ontology 3 and 4 are unchanged; `pt-product-development` is informed, no agreement needed.

**Leaves for the apply:**
- The two retirements of `tech-knowledge-engineering`'s codes can be applied now (consent complete; no Product Team file changes).
- After The Board confirms: retire `availability-outside-receiving-teams` and `hand-over-outside-receiving-teams` with no replacement; draw the new row in both teams' maps (`context-map-cartographer`); reword the open questions of `transfer-candidate-availability` and `member-transfer-handover` (entry and contract) in the Technical catalog. Until then both codes stay open, parked with the Technical domain map's open questions.

### Q-130: doubtful Product Team codes

**Responses:** `bss-financial-advisory`: can live with the retirement, for the Business Support half; stands aside on the Enterprise risk half.

**Result: Consent.** `pt.undecided.budget-comparison-handover-not-agreed` retires with no replacement (`pt-finance` Proposal, row 16; the agreement it needed was `bss-financial-advisory`'s). Financial Advisory 7 is the only way the budget comparison reaches Business Support's advisors: the team assembles its product results, forecast and recorded spend and shares them with its advisor when it asks for advice, over the row "Team budget & P&L | pricing, expense, budget and funding advice | Two-way" (narrowed under Q-089); no Financial Advisory file reads the comparison through another route; the dispute row (widened under Q-095) is not a second route. Enterprise risk receives only the team's risk report (L3).

**Stood aside:** `bss-financial-advisory` on the Enterprise risk half (outside its domain; `mgmt-risk-compliance` and `pt-management` were not asked on it in round 3).

**Leaves for the apply:** remove the error row and close open question 4 in `ontologies/product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md`; the code in `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml` (line 103); its row in `ontologies/product-team/knowledge-catalog/contracts/errors.md`. No Business Support file cites the code. The rest of Q-130 (P, R and E parts) stays with its owners.

### Q-135: stage 7 of `pt:journey/production-release`

**Responses:** `pt-management`: can live with, agreement given (the Work coordinator receives the stage 7 input). `mgmt-risk-compliance`: can live with, agreement given (`enterprise-risk-register` and `enterprise-risk-officer` leave stage 7).

**Result: Consent with condition.** The condition is The Board's confirmation of the journey's stage change.

**Agreed wording:** option (a): stage 7 is renamed "Periodic delivery-risk input to the team's risk report"; it `uses` `release-planning-and-rollback` with roles `pt:role/delivery-engineer` and `pt:role/work-coordinator` (owner of `pt:capability/team-risk-reporting`, which receives it); the `release-deployment` use is removed; `mgmt:capability/enterprise-risk-register` and `mgmt:role/enterprise-risk-officer` leave the stage and "Team risk reporting" is added to `hands_to`; the gap is reworded to say that what the periodic delivery-risk input holds is Enterprise risk's policy content (mgmt-103, kind P). Enterprise risk still receives delivery risk through the team's one risk report per cycle (`team-risk-reporting` `relates_to` `enterprise-risk`); a direct release-to-register path would bypass it.

**Leaves for the apply:** the stage change in the Product Team graph after The Board confirms; what the periodic input holds stays Enterprise risk's policy content.

## Work left for the apply, in one list

Items that can be applied now (consent complete, no Board confirmation attached): Q-047 (two retirements), Q-052, Q-095, Q-130, the two `tech-knowledge-engineering` retirements of Q-126, Q-049 (edges and contract rows; edge type is a Proposal), Q-050 (consumers named by `mgmt-human-resources` and `mgmt-team-management`; the new row waits for `mgmt-strategy-governance`).

Items that wait for The Board: Q-036 (rows), Q-104 (operation and event), Q-119 (stage 3), Q-126 (availability and hand-over), Q-135 (stage 7), Q-067 (with Q-100).

Still without an answer: `defence-direction` (Q-050); the optional `requires` edge for Q-119; `mgmt-strategy-governance`'s agreement to the Governance to Responsibilities & TMLUs row; `mgmt-finance-investor-relations`' confirmation of the second leg of Q-095.
