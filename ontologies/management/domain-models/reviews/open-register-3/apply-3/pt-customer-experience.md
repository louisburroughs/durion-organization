# Apply 3: pt-customer-experience

Notes from the Customer Experience domain agent (Product Team) for Step 1 of `APPLY-3.md`. All changes are `status: draft`. No checks were run.

## Changed

Paths are under `ontologies/product-team/`.

| Capability | Files | Source | Change |
| --- | --- | --- | --- |
| Incident intake and reporting | `knowledge-catalog/contracts/incident-intake-and-reporting.md`, `knowledge-catalog/specifications/incident-intake-and-reporting.feature`, `tools/operations/incident-intake-and-reporting.yaml` | pt3-037 | New input: the closure of a declared emergency (`mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`). Precondition 4 now says "closure not received". New guarantee 8: no emergency messages are sent after closure. The `mgmt.not-ready.emergency-not-declared` row now also covers the time after closure. New scenario. The issue-emergency-message operation has a new input and consumes the event on `mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`. Open question 9 added: there is no context-map row from Enterprise risk to Customer support. |
| Service credit and refund decisions | capability entry, contract, specification, `tools/operations/service-credit-and-refund-decisions.yaml`, `knowledge-catalog/policies/team-decides-service-credits-and-refunds.md` | pt3-025, mgmt3-047, code 43, P-20, P-31, P-64, R-31 | The limit takes P-31's value: up to one month's fees, with a dollar cap The Board sets at the first operating budget. New input and guarantee 12: the customer's discretionary credits and refunds over the last 12 months (P-64). New operation `request-above-limit-credit-or-refund`, which goes to Governance, and its permission. The Governance answer cites R-31: the CEO decides and the Corporate secretary records. An exception travels with the credit to Revenue collection; a declined request is not passed on (P-20, B4). Three new scenarios. Code 43 narrowed. `pt.not-ready.above-limit-item-not-decided` added to the approve operation. Policy points 5 to 8 added. |
| (cross-domain) | `knowledge-catalog/contracts/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md` | mgmt3-047 (b), B4 | Error row 81: raised on both sides, and the Management code is narrowed to "the limit has no value". Open question 3 settled (B4). Shared-meaning row updated. |
| Feedback collection and consolidation | contract, `tools/operations/feedback-collection-and-consolidation.yaml` | pt3-023 A, pt3-024 B | The business-analyst caller is removed from list-feedback, so the list is read only inside the subdomain. The optional fallback event is accepted but not written (see Open points). |
| Feedback loop closure | capability entry, contract, specification, tool design | codes 52, 56 | New guarantee 8: feedback that was not considered is still acknowledged and kept. New guarantee 9: no date is given unless the need was handed to planning. New guarantee 10: no reply goes to a customer who asked not to be contacted. Error row narrowed to a customer who has left. Three new scenarios. |
| Support launch readiness confirmation | capability entry, contract, specification, tool design | P-51, code 71 | Guarantee 1 now holds the P-51 minimum list: support briefed, known issues listed, escalation route named. One new input, carried on the row "Marketing → Customer support". Three new codes proposed (below). `pt.undecided.launch-readiness-handover-not-agreed` retired from this capability. New scenario. |
| Customer training delivery; User guide and help content authoring | capability entries, contracts, tool designs | code 71 | `pt.undecided.launch-readiness-handover-not-agreed` removed. The hand-over now cites the row "Marketing → Customer onboarding & education". |
| Support issue pattern capture; Ontology-grounded answering | contracts, tool designs | code 82 | Unanswered questions travel on row 134. The code is narrowed to a suspected catalog error. list-unanswered-questions no longer raises it. |
| Customer discovery research | capability entry, contract, specification, tool design | code 7, P-52, P-57 | New guarantee 7: the P-57 research safeguards. New guarantee 8 (P-52): recordings are deleted 90 days after the findings; masked notes and transcripts are kept 2 years; consent records are kept as long as the material they cover; a legal hold stops deletion. `pt.undecided.customer-research-privacy-safeguards` replaced by a proposed new code (below). Code 7 narrowed. Two new scenarios. |
| Customer off-boarding | capability entry, contract, specification, tool design | code 40, P-34, pt3-048 | Guarantee 11: off-boarding happens 90 days after non-payment, with reminders at 30 and 60 days. Error row narrowed. Outputs cite the DevOps closure row, and row 112 once it is widened. New scenario. |
| Stopped-service customer handling | capability entry, contract, specification | P-33, P-34 | Guarantee 6: customers are told within 4 hours (P-33). Guarantee 7: the 90-day period (P-34). Error row and open question 5 updated. New scenario. |

**Escalation wording (E-0 to E-3).** I searched my domain's capability entries, contracts and tool designs for any wording that sends a matter to Governance or The Board when a team cannot agree. None was found, so nothing was changed. Mentions of "The Board's answer ..." are citations of decisions, not escalation routes.

## Graph changes needed

- **pt3-022** (journeys owned by `pt-product-evolution`): rename these stage labels.
  - `pt:journey/roadmap-cycle` stage 2: "Gathering of stated customer needs".
  - Improvement review journey stage 3: "Collection of usage and support signals, and of feedback on the change as stated needs".
  - The improvement review journey's exact id is not stated in my sources; see Open points.
- **pt3-024:** none in the graph. The business-analyst caller was removed in the tool design only.
- **New operation (tools, not graph):** `pt:operation/service-credit-and-refund-decisions/request-above-limit-credit-or-refund` and its permission. Run `generate_tools.py` to reassemble the generated files.
- **Typed edge (proposed):** `pt:capability/service-credit-and-refund-decisions` `triggers` the Management above-limit price decision capability (`mgmt:capability/above-limit-price-decision`), for the above-limit request. This needs agreement from the Management Team's steward.

## Error codes needed

**Retire**
- `pt.undecided.launch-readiness-handover-not-agreed`. None of my files cite it any more. Check other teams' files before removing it.
- `pt.undecided.customer-research-privacy-safeguards`. It is still cited by `knowledge-catalog/contracts/research-privacy-safeguards.md` (open question 7, owned by pt-product-ontology) and by `domain-models/competency-questions.md`. Retire it once those are updated.
- `pt.undecided.off-boarding-after-non-payment`, once P-34's 90 days is published as policy.

**Add**
- `pt.not-ready.support-not-briefed`: the support people have not been briefed on the release.
- `pt.not-ready.known-issues-not-listed`: the release's known issues have not been listed for support.
- `pt.not-ready.escalation-route-not-named`: no escalation route has been named for the release.
- `pt.not-permitted.discovery-research-outside-safeguards`: discovery research would be done or kept outside the P-57/P-52 safeguards.

**Narrow**
- Code 7 (discovery-findings-handover).
- Code 40 (off-boarding-handover-not-agreed).
- Code 43 (`credit-or-refund-against-pricing-limit`): now only "the amount is above the limit, or the limit has no dollar cap yet".
- Code 52 (feedback-reply-content): now only a reply to a customer who has left.
- Code 82 (support-patterns-to-catalog-handover-not-agreed): now only a suspected catalog error. It retires if row 134 is widened to carry that too.

**Widen**
- `pt.not-ready.above-limit-item-not-decided`: add `pt:catalog/contract/service-credit-and-refund-decisions` to its raised-by list.
- `mgmt.not-ready.emergency-not-declared`: its meaning now also covers the time after an emergency is closed. Management's errors.md needs the same change.

**Keep**
- Codes 38, 39, 44, 50, 51, 83, 88 and 91.
- Code 56, until the roadmap-outcome row is drawn.
- Code 90, until the training row with customers is drawn.
- Code 87 (support-measures-undefined): parked under P-68.

## Context-map links implied

| From | To | Teams | Label |
| --- | --- | --- | --- |
| Customer success & accounts | Governance | Product Team → Management | Above-limit credit or refund request |
| Governance | Customer success & accounts | Management → Product Team | Exception recorded or request declined (R-31) |
| Enterprise risk | Customer support | Management → Product Team | Declared emergency closed |
| Product roadmap & improvement | Customer feedback & discovery | Product Team (internal) | Roadmap outcome for stated needs. Drawing this row retires code 56. |
| Customer onboarding & education | Customers (external, through the anti-corruption layer) | Product Team | Training delivery. Drawing this row retires code 90. |

- **Governance rows:** these belong in both the Product Team and Management context maps. A cross-domain contract is also needed before event entries can be written in the tool design.
- **Enterprise risk row:** the alternative is to name Customer support as a reader of the existing declared-emergencies contract.
- **Optional widenings:** widen row 134 to carry suspected catalog errors (this retires code 82). Widen row 112 (pt3-048).

## Other domains' files

- **Management:** `ontologies/management/tools/operations/above-limit-price-decision.yaml` should emit `mgmt:event/above-limit-price-decision/price-exception-decided` and include Customer success & accounts as a recipient. The input from Customer success & accounts already exists.
- **Management:** `ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml` should emit `emergency-closed-for-product-team`, with Customer support as a reader.
- **pt-product-evolution:** apply the pt3-022 stage renames to its journeys.
- **pt-product-development:** the usability-testing files should apply P-52's retention periods to recordings, if they keep any.
- **pt-product-development:** `customer-integration-building` and `customer-environment-and-data-migration` should record the pt3-047 dispositions: Customer onboarding & education decides the next step with the customer.
- **pt-product-ontology:** `knowledge-catalog/contracts/research-privacy-safeguards.md` should settle its open question 7 from P-57/P-52 and stop citing `pt.undecided.customer-research-privacy-safeguards`. `rule-correctness-review` should match code 82's narrower meaning.
- **pt-go-to-market:** `subscription-order-handling` should replace `subscription-change-outside-plan-rules` with a `pt.declined` code (pt3-048). P-51 may also let it retire `pt.undecided.launch-readiness-criteria`.

## Collisions with points to confirm

- **P-12 and P-52:** Business Support keeps research raw material for 12 months (P-12). Product Team customer-discovery recordings are deleted 90 days after the findings (P-52). Confirm whether P-52 applies only to customer discovery, or whether one of the two must change.
- **Code 43:** P-31 and P-64 give the limit a value and a measure, but the dollar cap is still unset. Code 43 was therefore narrowed, not retired. Confirm it retires once the cap is set.
- **P-51 and the launch-readiness criteria:** P-51's minimum list overlaps Go-to-Market's launch-readiness criteria. Confirm whether that settles `pt.undecided.launch-readiness-criteria`.

## Open points

- **pt3-024 fallback event:** no event id, operation or contract is named, so it was not written.
- **"One month's fees" (P-31):** not defined. Is it the current monthly fee, or an average? The dollar cap is unset until the first operating budget.
- **P-57's "only where agreed":** it does not say who agrees the use of research material beyond the agreed safeguards.
- **Event entries waiting for a contract:** `price-exception-decided` and the above-limit request are not written as event entries, because no cross-domain contract exists for them yet.
- **Improvement review journey (pt3-022):** its exact id was not given in my sources.
- **pt3-016:** the competency questions flagged for a retest were not retested.
- **pt3-015:** the checks are left to the main session.
- **P-33's 4 hours:** it is not stated whether this counts from detection or from declaration, so guarantee 6 follows the decision's wording only.
