# pt-product-evolution: round 4b findings

Fifteen journeys reviewed (home domain Product Evolution). Four findings, all labelled Proposals.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| pt:journey/product-retirement | 9 | 4 | `ontologies/product-team/domain-models/decisions-steward-survey.md` row pt3-038 (Option B, "the report alone": `record-retirement-step` emits `pt:event/product-retirement-execution/retirement-steps-done`, consumed by `record-succession-decision`); row pt4-045 (edge `product-retirement-execution` `triggers` `product-succession-and-retirement`); R-43 (`open-register-3/FINAL-SET.md`: Portfolio steward confirms on the Retirement coordinator's report) | Proposal: on stage 9 replace `pt:capability/product-results-reporting` with `pt:capability/product-retirement-execution` and add `mgmt:capability/product-succession-and-retirement`. Roles stay as pt5-048 set them. The completion report is the retirement execution's event, not a product results report. |
| pt:journey/product-transfer | 1 | 6 | `ontologies/product-team/domain-models/decisions-steward-survey.md` row pt5-046 (Option A: the receiving team's consensus is a precondition of stage 1, recorded by its `pt:role/consensus-facilitator` in Consensus decisions & escalation) | Proposal: remove the gap from stage 1. Its own text says it is "not a missing capability"; the decision already places the precondition. |
| pt:journey/compliant-path-redesign | 2 | 2 | `ontologies/business-support/knowledge-graph/graph.yaml` (`bss:capability/service-request-intake`, accepted in round 3) | Proposal: on stage 2 add `bss:capability/service-request-intake` (the stage already names the Service request coordinator). The gap stays open: it concerns the Product Team's own side of raising the request. |
| pt:journey/key-person-dependency-reduction | 4 | 2 | `bss:capability/access-provisioning`, already used with the Access administrator in stage 3 of `pt:journey/product-transfer` | Proposal: on stage 4 add `bss:capability/access-provisioning`. The gap stays open: it concerns the Product Team's own request for an access change. |

Checked and not flagged:

- *Reviewing product health and continuity* (`pt:journey/product-health-and-continuity-review`), stage 2. The gap on criteria for a failing team or product stays open. P-31 separates a failing team from a failing product, but it does not say which signs count (`ontologies/product-team/domain-models/decisions-steward-survey.md`, the P-31 note).
- *Reporting product results and receiving portfolio decisions* (`pt:journey/product-results-and-portfolio-exchange`), stage 5. The fourth register settled the profit definition used for profit sharing. How products that are not yet profitable are funded is still open, so the gap stays.
- *Retiring a product* (`pt:journey/product-retirement`), stage 6. Per pt-076, the harvested ontology goes to `tech:capability/semantic-model-registration` by a typed edge and adds no stage, so stage 6 is correct as it stands.
- I found no recorded decision on these gaps, so they stay open: members joining an authorized venture, customer-contract notice on transfer, moving the budget and profit participation, cover roles from outside the team, the team after retirement, and the Management decision on a changed product mandate.

No other findings: I consent to the rest.
