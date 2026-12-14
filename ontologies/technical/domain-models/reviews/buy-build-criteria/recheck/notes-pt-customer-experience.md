# Recheck notes: Customer Experience (pt:domain/customer-experience, class core), 14 December 2026

All 25 tool designs reviewed against the buy-or-build criteria. Only `realization:` and `realization_note:` were changed. Before: 23 buy, 2 not_decided. After: 17 open_source, 5 build, 2 manual, 1 provider_handover.

| capability | was | now | reason |
| --- | --- | --- | --- |
| account-expansion | buy | open_source | Core domain: an open-source customer-relationship platform, Durion's rules added; no SaaS holding customer account data. |
| account-health-monitoring | buy | build | Signals come from product usage and ontology data (distinctive); a small autonomous monitor is cheap to build. |
| customer-account-reviews | buy | open_source | Review records fit the same open-source customer-relationship platform; no extra subscription. |
| customer-breach-notice-delivery | not_decided | provider_handover | Breach-notice content and timing turn on state privacy law that may change; outside counsel via Legal. Durion keeps the duty and sends the notice. Graph provider says in-house: see Cross-team points. |
| customer-discovery-research | buy | open_source | Open-source research repository Durion runs keeps research data in its hands. |
| customer-experience-design | buy | manual | Human design judgement with ordinary tools; an application adds a subscription for little gain. |
| customer-need-synthesis | buy | build | Turning signals into roadmap needs, tied to the ontology, is the distinctive part. |
| customer-off-boarding | buy | open_source | Checklist workflow on an open-source platform; retention duties go to Legal as a request. |
| customer-onboarding | buy | open_source | Open-source workflow or customer-relationship platform, extended with Durion's setup behaviour. |
| customer-training-delivery | buy | open_source | Open-source learning platform that Durion runs. |
| feedback-collection-and-consolidation | buy | open_source | Open-source form and feedback platform; consolidation added by Durion. |
| feedback-loop-closure | buy | open_source | Same platform as feedback collection and the support desk; approval step added. |
| help-content-currency | buy | open_source | Open-source documentation platform; ontology currency check added by Durion. |
| incident-intake-and-reporting | buy | open_source | Ticketing on an open-source support desk; a SaaS desk would hold core data. |
| ontology-grounded-answering | buy | build | Answering from the product ontology is what sets the product apart; hosted model needs an approved data-handling entry. |
| renewal-management | buy | open_source | Renewal dates and pipeline on an open-source customer-relationship platform; billing stays in the standard billing service. |
| service-credit-and-refund-decisions | buy | open_source | Decision and limit-check workflow on open source; money moves only through the standard billing service. |
| stopped-service-customer-handling | buy | open_source | Ticket and notice flow on the open-source desk. |
| support-demand-planning | buy | build | Small forecast over the desk's own data; cheap to build. |
| support-issue-pattern-capture | buy | build | Pattern detection linked to ontology concepts feeds the roadmap; distinctive. |
| support-launch-readiness-confirmation | not_decided | open_source | Checklist and sign-off workflow on the open-source desk. |
| support-performance-measurement | buy | open_source | Deterministic measures from the open-source desk's reporting. |
| support-request-handling | buy | open_source | Core ticket flow on an open-source desk Durion hosts; no SaaS in a core workflow. |
| support-service-design | buy | manual | Team judgement recorded in ordinary documents; result configured in the desk. |
| user-guide-and-help-content-authoring | buy | open_source | Open-source documentation platform; drafts generated from the ontology. |

## Questions for The Board

None.

## Cross-team points

- **One shared platform set.** The 17 open-source choices rest on three platforms: a customer-relationship and workflow platform, a support desk with feedback collection, and a documentation and learning platform. They should be chosen once per Product Team, not per capability. Needs agreement from `pt-product-development` (DevOps hosting) and `pt-go-to-market` (renewal, contract and customer-record data sit near its Sales and contracts work).
- **Refunds and credits** move money only through the standard billing service (specialist-service class, bought). Needs agreement from `pt-go-to-market` (Pricing & subscriptions) and Business Support's billing owner.
- **Breach notice:** the graph says `provider: in-house` while the realization is `provider_handover`, a difference the brief asks me to explain. Law-based judgement is the reason; Legal (`bss-legal`) would instruct the outside counsel. Whether the graph's provider should change is the Technical Team's and Business Support's to settle.
- **Hosted AI** (answering, need synthesis, pattern capture) falls under Business Support's data-handling policy for hosted AI providers.

## Proposals

- Proposed (not decided): the three platforms above as the shared base for every Customer Experience capability, so the team manages few systems and no new SaaS subscriptions.
