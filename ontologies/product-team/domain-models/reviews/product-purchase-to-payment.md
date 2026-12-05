---
id: pt:domain-model/review/product-purchase-to-payment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Buying for the product, from need to payment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-purchase-to-payment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `mgmt-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Does licence advice reach a team before or after a Business Support role has seen it? The graph's candidate mode is AI-autonomous ('routine clearances flow through within set limits, unusual ones need a role holder's approval'), but no limit is recorded, the policy says a role 'instructs them and approves or works with the result', and every other Legal advice capability written so far is AI-led and human-approved. | The specification's outcome (a scenario on review before or after the advice is passed on, and one for unusual clearances) and the capability's mode. |
| `bss-legal-1` | Is a team obliged to ask for licence advice before it uses, ships or buys a third-party or open-source component, or is asking always its choice? | The specification's outcome, and whether stage 2 of pt:journey/product-purchase-to-payment (and the clearance journeys) is a required stage or an optional service. |
| `bss-legal-1` | Does licence advice sit in Intellectual property support with the IP recorder accountable? The domain map and the role description name only recording, assignments and registrations; the Technical graph points Vendor and licence assessment's legal doubts at Contract support. | The capability's owner (subdomain and accountable role). |
| `bss-legal-1` | In stage 2, what is the order of Open-source licence advice, Vendor and licence assessment and Build-or-buy evaluation? The Business Support journey puts Build-or-buy evaluation before the advice, the Technical journey after, and this journey puts all three in one stage. | The journey's stages (pt:journey/product-purchase-to-payment stage 2; bss:journey/open-source-licence-clearance; tech:journey/build-or-buy-decision) and the typed edges. |
| `mgmt-team-management-1` | pt:journey/product-purchase-to-payment (stage 7) and pt:journey/budget-tracking-and-variance (stage 1) use mgmt:capability/budget-spend-tracking, which by its description follows the Management Team's own spending. Should those stages use Team spend reporting (mgmt:capability/team-spend-reporting, in Payables) instead? | Stage 7 of pt:journey/product-purchase-to-payment and stage 1 of pt:journey/budget-tracking-and-variance (the capability used), or else this capability's scope and the outcome of the specification's last scenario. |
| `mgmt-team-management-1` | Does Budget spend tracking itself adjust plans (graph description) or only make the drift known for Team work planning to adjust them (graph mode reason)? | The outcome of the scenario 'Drift is made known so that plans are adjusted' and whether Team work planning joins stage 5 of mgmt:journey/mgmt-operating-budget-cycle. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | tech:subdomain/component-sourcing-build-or-buy | bss:subdomain/intellectual-property-support | A request for licence advice on a component under build-or-buy evaluation, and the advice back |
| `bss-legal-1` | pt:subdomain/product-engineering | bss:subdomain/intellectual-property-support | A request for licence advice on a component the product would use or ship, and the advice back |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | tech:subdomain/reusable-frameworks-components | Licence advice on recommended or shared components (the graph relates the capability to the register of recommended components) |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | external party: third-party legal expert service | The licence question out and the advice back; the context-map row names 'External law firms' ('specialist advice') and no row or contract names the expert service |
| `mgmt-team-management-1` | mgmt:subdomain/payables | mgmt:subdomain/team-budget | The Management Team's own spend report (expense and company-card spend against its budget); the context map has rows to the other three teams only |
| `mgmt-team-management-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/team-budget | The Management Team's actuals from the books (graph relates_to edge; no context-map row) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | What law governs the licence terms of third-party and open-source software components (copyright licences and their enforceability as conditions or contract terms) | US federal and the US states involved (not listed); then Canada | Statute and regulator or standards-body material (US Copyright Office, Cornell LII; OSI and SPDX for licence texts) |
| `bss-legal-1` | Whether using or buying a component means accepting its licence terms as a contract, and so whether delegated signature limits apply | US (Delaware and the states involved); then Canada | Statute or case-law summary (Cornell LII, UCC where goods or software sales are in scope) |
| `bss-legal-1` | Who may give legal advice, and how advice from an outside service passed on without a lawyer's review is protected from disclosure | US states involved (not listed); then Canadian provinces | State bar or American Bar Association material |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | Order of Build-or-buy evaluation and Open-source licence advice: bss:journey/open-source-licence-clearance (Business Support journey map) puts Build-or-buy evaluation at stage 1 before the advice at stage 2; tech:journey/build-or-buy-decision (Technical journey map) puts the advice at stage 2 and Build-or-buy evaluation at stage 3; pt:journey/product-purchase-to-payment puts both in stage 2. Would change journey stages and typed edges; for the steward. |
| `bss-legal-1` | Where a legal doubt on a licence is referred: the Business Support graph places licence advice in Intellectual property support, while the Technical graph relates tech:capability/vendor-and-licence-assessment to Contract support ('support for the contracts') and not to Intellectual property support. Would change a capability's owner or the relates_to edges; needs agreement from tech-architecture-standards. |
| `bss-legal-1` | Mode against policy: the graph's candidate mode for bss:capability/open-source-licence-advice is AI-autonomous (review after the effect), while bss:catalog/policy/legal-advice-from-third-party-expert-service records that a Business Support role 'instructs them and approves or works with the result'. Within Business Support, not cross-team; would change a specification's outcome. |
| `bss-legal-1` | Two licence-clearance records (bss:capability/licence-clearance-recording and tech:capability/licence-clearance-record-keeping): already a recorded gap in both teams' journey maps; no answer changes this capability's contract. Parked. |
| `mgmt-team-management-1` | ontologies/product-team/knowledge-graph/graph.yaml (pt:journey/product-purchase-to-payment stage 7, pt:journey/budget-tracking-and-variance stage 1) uses mgmt:capability/budget-spend-tracking for a Product Team's spend, while ontologies/management/knowledge-graph/graph.yaml describes that capability as following the Management Team's own spending and places the report to teams in mgmt:capability/team-spend-reporting. Would change a journey's stages; needs agreement from pt-finance and mgmt-finance-investor-relations. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | No context-map row links Intellectual property support with Product engineering, Component sourcing (build or buy) or Reusable frameworks & components; no cross-domain contract and no event could be written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the third-party expert service is the context map's 'External law firms' party, and which capability puts it in place (same point as the policy's open question 1). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What happens when the outside service cannot deliver licence advice, and whether a time limit applies. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether accepting a component's licence terms is a signature within the delegated signature limits (not yet defined), and where the acceptance is recorded. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Two capabilities record a licence clearance (bss:capability/licence-clearance-recording, tech:capability/licence-clearance-record-keeping); which is authoritative is a recorded journey gap. How the advice reaches either is not designed. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether a licence question can hold personal data (a licensor or author who is one person) and what may go to the outside service; for review by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the capability covers licence advice on material that is not software (gap in pt:journey/rag-source-lifecycle stage 2). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | How earlier askers are told when a component's licence terms change after advice was given (tech:journey/recommended-component-watch). | ontologies/technical/domain-models/domain-map.md |
| `bss-legal-1` | The policy bss:catalog/policy/legal-advice-from-third-party-expert-service does not list this capability in its graph_nodes; not edited in this run. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | 'Enable, don't gate' and who records the components a product ships have no catalog policy entry in the Business Support catalog; guarantees 3 and 4 cite the maps directly. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The tool design names 'open' for the asking team's subdomain on four inputs and two outputs, because no context-map row carries the request or the advice. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-team-management-1` | What counts as drift, who is told and when. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether spend against the corporation's own capital spending plan is tracked in this capability (mgmt:journey/mgmt-corporate-capital-spending stage 7). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether the Management Team's own spend report names a person, and whether supplier spend is in it: open in Team spend reporting. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | The graph's secondary mode (AI-autonomous, explaining drift) has no operation while drift is undefined. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
