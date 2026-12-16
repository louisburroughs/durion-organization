# Round 7 follow-up: Product Team

Source: `apply/CHANGES.md` and the twelve `apply/notes/pt-*.md`. `python3 scripts/generate_tools.py --check` says the tools files are up to date.

## Carried

Hand-written descriptions, `ontologies/product-team/tools/permissions.yaml` (only the `description` value; `described: true` kept):

- `pt:permission/product-launch-coordination/record-launch-decision` (pt-go-to-market-a, -b).
- `pt:permission/subscription-order-handling/record-subscription-order` (pt-go-to-market-a, -b).
- `pt:permission/opportunity-management/record-opportunity-outcome` (pt-go-to-market-a, -b).
- `pt:permission/subscription-order-handling/record-subscription-end` (pt-go-to-market-a, -b).
- `pt:permission/member-selection-and-hiring/check-selection-readiness` (pt-management-a, -b).
- `pt:permission/member-selection-and-hiring/request-partner-search`: "TODO" replaced, `described: false` set to `true` (pt-management-a, -b).
- `pt:permission/member-selection-and-hiring/request-partner-engagement-help`: same (pt-management-a, -b).
- `pt:permission/rule-correctness-review/hand-over-rule-finding` (pt-product-ontology-b).

`ontologies/product-team/tools/access-capabilities.yaml` (pt-go-to-market-b):

- `pt:access/...` labelled "Coordinating a product launch": "record the go or no-go judgement" became "record the team's consensus on the launch".
- "Take and change subscription orders": now begins "Take agreed orders and activate them, carry out changes ...".
- "Product marketing": now begins "Draft the product's positioning, draft and approve marketing material and campaigns ...". The notes say the campaign part is list a's to confirm.

Error vocabulary, `ontologies/product-team/knowledge-catalog/contracts/errors.md`:

- `pt.undecided.product-marketing-disclosure-gate`: Status `draft` became `retired` (B21; pt-go-to-market-a, -b). A search of `ontologies/` found no contract, specification or tool design that cites it. Only these still name it: the capability entry `knowledge-catalog/capabilities/product-launch-coordination.md`, two review notes in `product-team/domain-models/reviews/`, and round 5b and round 7 working notes. The row's "used by" cell still names three contracts that do not use it; the record gives no new text, so it is unchanged.

## Not carried

- `ontologies/product-team/tools/operations/reliability-monitoring.yaml`: consumes entry for `pt:event/customer-contract-register/promised-service-levels`, `operation` should read `pt:operation/reliability-monitoring/record-reliability-measurement` instead of `.../record-reliability-review` (pt-go-to-market-a, item 2). An operations file; not mine to edit.
- Error codes pt-product-development-b reports as no longer cited (`pt.undecided.classification-review-by-compliance`, `pt.undecided.classification-handback-not-agreed`, `pt.undecided.vulnerability-notice-handover-not-agreed`): the note says the record gives no new status, so I did not retire them. `pt.undecided.catalog-entries-on-withdrawn-source` (pt-product-ontology-a) stays `draft`: whether it becomes `accepted` is open.
- `pt.not-ready.actuals-not-received` (pt-finance, later work): not checked in the vocabulary and no row asks a change.
- Reassembly after the operations changes (A8, A9 and others): `generate_tools.py --check` passes, so nothing further was needed in the assembled files.

## For other teams' files

- `ontologies/management/tools/operations/team-purchase-payment.yaml`, consumes entry for `pt:event/purchase-submission-for-payment/purchase-for-payment` (pt-finance): `fact` "that the team made a purchase within its limits and received it" -> "that the team made a purchase within its limits, or above them with the Management Team's recorded decision, and received it".
- `ontologies/technical/tools/operations/` file for the knowledge graph and catalog method, event `tech:event/knowledge-graph-and-catalog-method/method-version-approved`, fact (pt-product-ontology-b): "The approved method" -> "The knowledge graph and catalog method".
- `ontologies/technical/tools/operations/ontology-rule-correction-method.yaml`, event `.../method-version-approved` (pt-product-ontology-a): its fact "The approved correction method" differs from the contract row and the Product Team's consuming entry ("That the method was revised or withdrawn"). Open; no text given.
- `ontologies/technical/tools/operations/contract-compatibility-checking.yaml`, event `fault-warning-issued` (pt-product-development-a): its longer fact differs from the consuming entry's wording. No change asked; for `tech-delivery-practices-tooling` to choose.
- `ontologies/management/tools/operations/above-limit-price-decision.yaml` and the Business Support credit and refund advice design (pt-customer-experience-b): the events `above-limit-credit-or-refund-requested`, `price-exception-decided` and `financial-effect-advice` are named as counterpart sides; no text given.
- `ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-pt-project-management-team-risk-report.md` (pt-management-b): the next version drops the Proposal mark on `team-risk-report-handed-over`. No text given.
- `ontologies/business-support/knowledge-catalog/contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`, open question 6 (pt-management-b): waits for Business Support to confirm the id `pt:event/tmlu-negotiation/facilitation-requested`. No text given.
- B30 (assembled file, noted elsewhere): `bss:access/satisfaction-result-reading` loses the People-practice trainer. This is a Business Support file, not a pt note's ask.

## Later work

- `errors.md` row for `pt.undecided.product-marketing-disclosure-gate`: "used by" cell names three contracts that no longer use it (pt-go-to-market-a, -b).
- `capabilities/product-launch-coordination.md` (open question, line 98) still cites the retired code (found in this follow-up).
- `contracts/marketing-material-compliance-check.md`, Error behaviour: "Code needed" wording for codes that are now in `errors.md`; and the Error behaviour opening paragraph of the contract that calls two accepted codes "proposed" (pt-go-to-market-a).
- `contracts/rule-correctness-review.md`: row for `pt.not-ready.rule-review-evidence-not-de-identified` still says "(new, to be added)" (pt-product-ontology-b, B37).
- `contracts/budget-tracking-and-variance.md` defines `pt.not-ready.actuals-not-received`, which `record-budget-comparison` does not list (pt-finance).
- Management contract `compliance-to-sales-customer-contracts-trade-screening.md`, row "The decision on a match": personal-data cell "as above" is unclear (pt-go-to-market-a). Business Support contract `contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md`: cell "Open, as above" has no *Proposed* mark; a point for `bss-legal` (pt-go-to-market-b).
- Technical contracts with no row for an event the Product Team consumes: reliability-observability practices (agent observability tooling offered; pt-product-development-b) and specification-contract methods (decision record practice; pt-product-ontology-b, needs agreement).
- A9: `release-deployment/notify-deployment` and `shipped-component-inventory/record-shipped-components` set to `on_behalf_of: required`; Security policy & risk may record a rule 9 exception (pt-product-development-b). Tool check on `required` for an event-kind operation not run.
- Confirm: `innovation-sharing.yaml` subdomain-id item removed after reading the Technical graph, not the tool check (pt-product-evolution). `product-handover.yaml` context-map row and `roadmap-prioritization.yaml` phrase "a change the team asked Legal about" not checked (pt-product-evolution).
- Confirm: `evidence-handoff/read-evidence-package` stays proposed while its code is `draft` (pt-product-ontology-a).
- Personal-data cells the contracts doubt but the tool designs follow (B33), and B3, B9, B11, B14, B18, B19, B28 open points: see each note's later-work list.
