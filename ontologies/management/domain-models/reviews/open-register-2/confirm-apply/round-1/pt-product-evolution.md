---
id: mgmt:review/open-register-2-confirm-round-1-pt-product-evolution
status: draft
owner: pt-product-evolution
---

# Round 1: pt-product-evolution

Answers to the T items of [`../QUESTIONS.md`](../QUESTIONS.md) that name this agent (Q-007, Q-139, Q-140), and to Q-130 for the codes of the Product Evolution domain. I checked these files before answering: `ontologies/product-team/domain-models/decisions-steward-survey.md` (Product Evolution 1, 2, 5, 6, 11, 13, 18, 19), `ontologies/business-support/domain-models/decisions-steward-survey.md` (Legal 12, line 92), `../../CONFIRMATIONS.md` (row 15), `../../FINAL-SET.md`, `../../register-product-team.md` (pt2-009) and `../../LEFT-OPEN.md` (point 15(d)). I edited no other file.

## Q-007: `pt.not-ready.proposed-ontology-not-approved` (point 15(d))

**Answer: A.** Keep the code in all three citing files, `contracts/proposed-ontology-drafting.md` (error row), `contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md` (error row) and `tools/operations/proposed-ontology-drafting.yaml`, and take it off the point 15 list.

Why:
- Confirmation 15 B covers "codes kept because still cited although their questions are decided". This code is not a placeholder for an undecided question. It is a `not-ready` code for a live state. Guarantee 2 of `proposed-ontology-drafting` says nothing is the proposed ontology until the Venture proposer has approved it. Product Evolution 2 moved the drafting to Strategic domain modeling but kept that condition.
- pt2-009 (`register-product-team.md`, line 21) names `pt.undecided.proposed-ontology-not-approved`, and no such code exists. The row rests on Product Evolution 2, which made the *drafting location* question obsolete, not the approval wait.
- Option B (`pt.declined.ontology-outline-not-approved`) covers an outline that was reviewed and declined. An outline still waiting for review would then have no code. Option C leaves guarantee 2 without an error.

Because this reads The Board's Confirmation 15 as not reaching this code, The Board should confirm that reading. It is not a team settlement of Confirmation 15 itself.

**What would change my mind:** `pt-product-ontology` could show that Domain modeling & context mapping only reacts to the `proposed-ontology-approved` event (which it now consumes) and never asks for the proposed ontology. In that case I would accept removing the row from the cross-domain contract only, and keep it in `proposed-ontology-drafting`. The venture proposal inside this domain can still ask for an outline before it is approved.

## Q-139: Legal 12, retirement completion

**Answer: apply now, in this round's apply.** The content is already settled by Business Support decisions-steward-survey, Legal 12 (line 92): "data kept under a legal hold or the retention schedule counts as complete, and Product portfolio management confirms completion". Only the carry-through is left, and Confirmation 16 does not cover it. The exact changes on this domain's side:

1. `ontologies/product-team/knowledge-catalog/contracts/product-retirement-execution.md`
   - **Precondition 4:** add after "...the product is switched off": "Data that was to be deleted and is kept under a legal hold or the retention schedule counts as done (Legal 12)." Replace "Who confirms it is Open (open question 5)" with "Product portfolio management confirms completion (Legal 12)."
   - **Inputs:** narrow the row "The Retirement coordinator's confirmation" to "the plan or a notice", and drop "and for completion to be recorded". Add a row: "Product portfolio management's confirmation that the retirement is complete | A fact about the product | Product portfolio management, Management Team (Legal 12). No context-map row carries it (open question 1) | no | for completion to be recorded".
   - **Exposed row "That the retirement is complete" to the Portfolio steward:** reword it to "That every step is done where it sits (data kept under a hold counted as done)", which is what Product portfolio management confirms.
   - **Open question 5:** mark settled on what shows completion and where it is confirmed (Legal 12). Leave open only "whether the team also agrees it by consensus". Product Evolution 1 does not list it among the results that commit the team. Strike the last sentence of open question 2 ("that part ... is not yet carried").
   - Add the source line "Business Support decisions-steward-survey, Legal 12 (completion)".
2. `ontologies/product-team/tools/operations/product-retirement-execution.yaml`, operation `record-retirement-complete` (id unchanged)
   - **purpose:** "Record that the retirement is complete, on Product portfolio management's confirmation."
   - **when_not_to_use:** delete "or while data that was to be deleted is kept under a legal hold and nothing says how that is counted". Keep "while any part is not done", and add "data kept under a hold counts as done".
   - **inputs:** replace the Retirement coordinator's confirmation with the fact "Product portfolio management's confirmation that the retirement is complete", `from: "mgmt:subdomain/product-portfolio-management"`, `personal_data: false`, `required: always`.
   - **outputs:** keep the output to `pt:subdomain/product-succession-continuity`. Drop the output to `mgmt:role/portfolio-steward`, because that side now gives the confirmation and does not receive it. The Portfolio steward already reads the steps through `read-product-retirement`, where it is a caller.
   - **callers:** unchanged (the Retirement coordinator records the operation on the confirmation; `ai_agent: none`).
   - **open_note:** "Contract open question 1: no context-map row carries completion to or the confirmation from Product portfolio management. Contract open question 5: whether the team also agrees completion by consensus."
   - `pt.undecided.retirement-completion-report-not-agreed` stays, because the missing context-map row is still missing.
3. No scenario is added (Confirmation 13). The scenario "Customer data under a legal hold is not deleted" stays consistent: a retirement is recorded complete with the held data counted as done, not on the ground that the data was deleted.

**Needed from other domains (not answered here):**
- `mgmt-strategy-governance`: which operation in Product portfolio management gives the confirmation of completion, and the matching output row in `mgmt:catalog/contract/product-succession-and-retirement` (its input "That the Product Team has completed ..." stays).
- `context-map-cartographer`: the row "Product succession & continuity ⇄ Product portfolio management: retirement steps done; completion confirmed" (contract open question 1).
- `bss-legal`: nothing beyond confirming that this reading matches Legal 12.

Which role in Product portfolio management confirms is a role question (R), and it stays parked in Management open question 13.

## Q-140: does consolidated feedback cross on its own?

**Answer: only through stated needs.** Product roadmap & improvement adds no consumer for `pt:event/feedback-collection-and-consolidation/feedback-consolidated`.

Why:
- The roadmap acts on needs, not on raw feedback. The cross-domain contract already declines "feedback asked for as a stated need" (`pt.declined.feedback-is-not-a-stated-need`). `roadmap-prioritization`'s `record-prioritization-proposal` already consumes `need-stated`, and its input is flagged as not personal data.
- Product Evolution 19 sets the pattern for what crosses into Product roadmap & improvement: account health crosses aggregated, without personal data. The emitter flags the body of feedback as personal data, and pushing it would carry personal data across a domain boundary on an unreviewed flag.
- The journeys that put the Roadmap steward beside the feedback (*Agreeing the product roadmap*, stage 2; *Reviewing whether an improvement achieved its aim*, stage 3) are already served by the query `list-feedback` in `feedback-collection-and-consolidation.yaml`. Its callers include `pt:role/roadmap-steward` and `pt:role/business-analyst`. That is a read on demand under the same cross-domain contract, not a pushed event.

This settles open question 4 of `customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md` as: "Stated needs cross as a message; the body of feedback is read when needed through `list-feedback` and is not pushed." Whether what is read may name a person stays open (that contract's open question 2; needs `bss-data-management-security`).

**What I need from `pt-customer-experience` (the emitter's side, not answered here):** drop the event `feedback-consolidated`, and drop the output "The body of feedback, for the roadmap" from `record-feedback`, in `feedback-collection-and-consolidation.yaml`. On this side, `roadmap-prioritization.yaml`'s first open question already explains why the body of feedback is not consumed, and nothing changes in this domain's files.

**Position against `pt-customer-experience`'s note** (`../pt-customer-experience.md`, line 76, which asks this domain to consume the event on `roadmap-prioritization`). **What would change my mind:** either of these.
- `bss-data-management-security` rules that the body of feedback, as it crosses, names no customer or person.
- `pt-customer-experience` shows that a Product Evolution operation must act on each consolidation as it happens.

In either case I would accept a `consumes` on `pt:operation/improvement-outcome-review` (for evidence on a delivered improvement) rather than on `roadmap-prioritization`, because prioritization works from stated needs.

## Q-130: doubtful codes of this domain

All are kept open; none is settled by a recorded decision. One line each:

| Code | Answer |
| --- | --- |
| `pt.undecided.funding-of-unprofitable-product` | Not a team question: **P** (funding policy for products not yet profitable; bss2-022, Product Team domain map open question 4). |
| `pt.undecided.new-product-scope-boundary` | Not a team question: **P**. Where the line between an improvement and a new product falls is a portfolio rule; Product portfolio management (`mgmt-strategy-governance`) holds its side. Keep it. |
| `pt.undecided.key-dependency-report-not-agreed` | Keep it. The missing context-map rows from Product succession & continuity to Workplace technology & support, Enterprise risk and Product portfolio management are for `context-map-cartographer`, with `mgmt-shared-operations`, `mgmt-risk-compliance` and `mgmt-strategy-governance` naming their receivers. |
| `pt.undecided.product-handover-scope` | Not a team question: **E** and **P**. Whether customer contracts, vendor arrangements and personal data can pass at a handover turns on contract-assignment and privacy law: US federal and state law (states not listed), then Canada. There is no source in the RAG, and the transfer itself is a Management Team decision. Keep it. |
| `pt.undecided.portfolio-decisions-handover-to-budget-not-agreed` | Keep it. Confirmation 9 narrows it, but the funding envelope and the capacity received still have no row. Needs `pt-finance` to name the receiving operation in Team budget & P&L, and the cartographer to draw the row. |
| `pt.undecided.succession-case-team-agreement` | **Answer (Proposal):** the succession case is submitted on the team's consensus, because it commits the team's product to a Management Team decision, as with submitting a new product proposal (Product Evolution 1). Members who cannot agree take the consensus-failure route in Consensus decisions & escalation (Strategy & Governance 6 and 7). Where too few members remain, the remaining members speak, or, if none remain, Product portfolio management as Product Evolution 11 says. If adopted, the code retires with replacements `pt.not-ready.consensus-facilitation-not-tried` and `pt.not-ready.escalation-not-decided-by-members` (both already defined) in `succession-case-preparation`. Needs agreement from `pt-management`. |
| `pt.undecided.innovation-sharing-prior-steps` | **Answer (Proposal), narrowing:** no trial is required before sharing, because the Technical Team validates after hand-over (Product Evolution 5). Narrow the code to "whether an innovation must be recorded as Durion IP before it is shared", which is not this domain's to answer: needs `bss-legal` (IP) and `mgmt-strategy-governance`. |
| `pt.undecided.intended-result-form-not-defined` | Not a team question: **P** (pt2-056). |
| `pt.undecided.local-innovation-trial-decision-undefined` | **Answer (Proposal), narrowing:** under Product Evolution 1, the Innovation liaison starts a trial alone. The team's consensus is needed only where the trial commits the team, which includes committing the R&D share (Product Evolution 6). What bounds "small scale" is **P**: narrow the code to that and keep it. |
| `pt.undecided.domain-model-reading-not-agreed` | Keep it. Needs a context-map row "Domain modeling & context mapping → Product roadmap & improvement: domain model for scope comparison", drawn by `context-map-cartographer` with `pt-product-ontology`'s agreement. |
| `pt.undecided.product-receivers-readiness` (rejected as settled) | Not a team question: **R** (which role holds the confirmation; pt2-053, Management open question 13). |
| `pt.undecided.roadmap-item-content-not-defined` (rejected as settled) | Keep it, as narrowed (Confirmation 16). No decision says what a roadmap item holds beyond its measurable intended result and any binding date (Product Evolution 18 and 3). |
