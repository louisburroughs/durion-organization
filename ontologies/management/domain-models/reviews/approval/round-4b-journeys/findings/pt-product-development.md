# pt-product-development: round 4b findings

27 journeys reviewed. All findings are Proposals; none is a decision.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| pt:journey/feature-delivery | 4 | 6 | `ontologies/product-team/domain-models/decisions-steward-survey.md`, row Product Development 14 (usability testing for any change to a user workflow, otherwise at the team's choice) | Remove the gap "When a design must be usability-tested before build is not decided". |
| pt:journey/sandbox-lifecycle | 2 | 6 | `decisions-steward-survey.md`, row Product Development 15 (SRE's sandboxes receive synthetic or masked data only; anything else needs an exception in Security policy & risk) | Remove the gap "Rules for using production or customer data in sandboxes are not linked". |
| pt:journey/architecture-decision | 3 | 6 | `decisions-steward-survey.md`, row Product Development 16 (engineers decide choices inside the product; choices that change cost, vendors or the whole product need team consensus) | Remove the gap "Which architecture choices need the whole team's consensus and which the engineers make is not decided". |
| pt:journey/customer-environment-setup | 4 | 4 | `decisions-steward-survey.md`, row Product Development 9 (every change bound for production, customer integrations included, is approved by the Product engineer role and deployed by DevOps through Release deployment before hand-back) | On stage 4 add `pt:capability/release-deployment` and role `pt:role/delivery-engineer`. Today no stage deploys the integrations before stage 6 hands back. |
| pt:journey/contract-change-implementation | 5 | 3 | Technical graph: `tech:capability/documentation-and-permissions-checks` `owned_by` `tech:role/pipeline-tooling-engineer` | Stage 5 has no roles. Add role `tech:role/pipeline-tooling-engineer` (accountable). Also add `pt:role/delivery-engineer`, because an adopted check runs inside Delivery pipeline operation (row Product Development 8). |
| pt:journey/contract-change-implementation | 2 | 3 | Product Team graph: `pt:capability/agent-tool-exposure` `owned_by` `pt:role/contract-and-tool-curator` | Add role `pt:role/contract-and-tool-curator`. |
| pt:journey/ai-agent-misbehaviour | 4 | 3 | Product Team graph: `pt:capability/post-incident-review` `owned_by` `pt:role/incident-coordinator` | Add role `pt:role/incident-coordinator`. |
| pt:journey/production-environment-establishment | 1 | 3 | Product Team graph: `pt:capability/architecture-and-framework-selection` `owned_by` `pt:role/product-engineer` | Add role `pt:role/product-engineer`. |
| pt:journey/production-environment-establishment | 6 | 5 | `decisions-steward-survey.md`, row Product Development 6 (go-live readiness check before first customers) | The stage label leaves out the go-live check it uses. Old: "Readiness of on-call." New: "Readiness of on-call and the go-live readiness check." |

Not flagged, on purpose:
- Several stages name a Technical, Business Support or Management capability without that capability's accountable role from the other team (for example the Technical practice and tooling capabilities in feature-delivery stages 3 and 6). Row Product Development 3 makes a Technical practice in a Product Team stage an optional input. I leave it to the consent round, where each owning agent can say whether its role should be named.
- These gaps are still open, because no recorded decision settles them: production-release stages 1 and 3, defect-resolution stage 2, product-incident stage 3, security-incident-product-side stage 4, customer-environment-setup stage 3, sandbox-lifecycle stage 4, reliability-review stages 2 and 4, on-call-arrangement stage 1, design-system-upkeep stage 3, and product-trade-classification stages 2 and 5. In reliability-review stage 2, row Product Development 6 mentions "the team's own recorded targets" but does not say how the team agrees them.

No other findings: I consent to the rest.
