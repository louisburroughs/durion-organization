# Recheck notes: Architecture & Standards (core class), 14 December 2026

Status: draft. Applies the buy-or-build criteria to the 30 tool designs on the worklist. Each is a recommendation, not a decision.

| capability | was | now | reason |
| --- | --- | --- | --- |
| accessibility-practice-guidance | buy | open_source | Publishing content; an open-source documentation platform fits, no subscription. |
| adr-method-and-templates | buy | open_source | Same: open-source publishing platform plus Durion's templates. |
| ai-agent-standards-proposal | buy | open_source | Same. |
| architecture-demonstration | build | build | The demonstration is the distinctive part; cheap to build with AI tools. |
| backup-and-recovery-requirements-proposal | buy | open_source | Publishing platform. |
| billing-service-sourcing | build | build | Builds only the small sourcing record; billing stays a bought service (recorded decision). |
| build-or-buy-evaluation | build | build | Small, Durion's own criteria and record. |
| business-decision-traceability | build | build | Distinctive links in Durion's ontology and graph. |
| component-adoption-support | buy | open_source | Open-source component registry that Durion runs. |
| component-advisory-and-withdrawal | buy | open_source | Same. |
| component-intake | buy | open_source | Same. |
| component-maintenance-and-release | buy | open_source | Same, with open-source release tooling. |
| decision-input-to-standards | buy | open_source | Publishing platform. |
| design-method-guidance | buy | open_source | Publishing platform. |
| design-system-maintenance | buy | open_source | Open-source registry and design-system documentation, Durion's own components on top. |
| licence-clearance-record-keeping | build | build | Small deterministic record; legal advice stays with Legal. |
| observability-pattern-design | buy | open_source | Publishing platform. |
| pattern-catalog-curation | buy | open_source | Publishing platform. |
| recommendation-and-adoption-register | build | build | Distinctive, deterministic, Durion's own core data. |
| recommended-component-watch | build | open_source | Monitoring plumbing is available as open source; Durion adds its own matching. |
| reference-architecture-publication | buy | open_source | Publishing platform. |
| security-policy-incorporation | buy | open_source | Publishing platform; policies stay Business Support's. |
| shared-vendor-selection | buy | build | No purchasing application needed; small evaluation record; Procurement selects and signs in its own tools. |
| standard-billing-integration | build | build | Thin integration code only; billing service stays bought (specialist-service class). |
| standards-check-definition | buy | open_source | Publishing platform. |
| standards-exception-advice | buy | open_source | Open-source register or issue tracker; avoids an enterprise risk SaaS subscription. |
| standards-proposal-drafting | buy | open_source | Publishing platform. |
| standards-publication-and-guidance | buy | open_source | Publishing platform. |
| technical-risk-reporting | buy | open_source | Open-source register or tracker; shared with the Risk & Compliance register possibly. |
| vendor-and-licence-assessment | build | build | Small record; licence advice from Legal. |

Counts: before 21 buy, 9 build; after 21 open_source, 9 build, 0 buy.

## Questions for The Board

None. The criteria settle each line.

## Cross-team points

- **Risk register platform:** standards-exception-advice and technical-risk-reporting should share a register platform with Management's Risk & Compliance (`mgmt-risk-compliance`); needs agreement from that agent.
- **shared-vendor-selection:** Procurement (`mgmt-shared-operations`) selects, signs and keeps the subscription register; this capability only records the technical evaluation.
- **standard-billing-integration and billing-service-sourcing:** the billing service is a bought specialist-service SaaS, with `pt-product-development` embedding it and `bss-data-management-security` setting the data rules.
- **Licence points:** licence advice and the pre-cleared list sit with `bss-legal`.

## Proposals

- Treat the roughly 20 publishing and registry designs as one shared open-source documentation platform and one component registry (two applications, not many), to keep subscriptions and upkeep low. This is a proposal; it needs agreement from `tech-delivery-practices-tooling` where it shares CI and registry infrastructure.
