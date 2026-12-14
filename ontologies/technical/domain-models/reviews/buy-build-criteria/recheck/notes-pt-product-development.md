# Notes: Product Development re-review (14 December 2026)

Class: core. Guidance only for a Product Team; nothing here is a gate. Reviewed from the worklist and the criteria; capability entries were not opened, so each reason rests on the capability's label, subdomain and mode.

| capability | was | now | reason |
| --- | --- | --- | --- |
| accessibility-design | buy | open_source | Open-source design platform; team's accessibility rules added; no subscription. |
| architecture-and-framework-selection | build | open_source | Decision records fit an open-source repository and documentation platform. |
| automated-testing | buy | open_source | Deterministic; open-source test frameworks and pipeline runner. |
| backup-and-restore-operation | buy | open_source | Open-source backup tooling in the product's environment keeps data with the team. |
| billing-integration-operation | build | buy_and_extend | Billing is the one bought standard service (recorded decision); only the thin integration is built. A `build` here was against F6. |
| capacity-and-cost-planning | not_decided | open_source | Open-source metrics and cost tooling plus the team's model. |
| customer-data-loss-handling | buy | open_source | Recovery on open-source operations tooling; legal notification duty goes to Legal. |
| customer-environment-and-data-migration | build | open_source | Open-source migration tooling as base; product mapping built on top. |
| customer-environment-closure | build | build | Small, product-specific sequence; cheaper to build than adapt a platform. |
| customer-integration-building | buy | open_source | Open-source integration frameworks; team builds the customer-specific part. |
| delivery-pipeline-operation | buy | open_source | Open-source pipeline platform the team runs; avoids a subscription. |
| feature-implementation | buy | open_source | Open-source repository platform; hosted AI models need criterion 7. |
| go-live-readiness-check | not_decided | build | Small checklist over existing pipeline and monitoring data; distinctive. |
| imposed-change-assessment | not_decided | build | Small impact record; any legal reading comes from Legal's expert. |
| incident-response | buy | open_source | Open-source incident tracking and alerting; security hand-off added. |
| live-product-maintenance | buy | open_source | Open-source patching and configuration tooling. |
| on-call-and-operating-procedures | buy | buy_and_extend | Thin paging platform (open source if healthy), runbooks built on top. |
| plan-service-level-confirmation | not_decided | build | Small comparison record over monitoring output; distinctive. |
| post-incident-review | buy | open_source | Reviews are documents and actions on the team's repository and tracker. |
| product-design-system-upkeep | buy | open_source | Open-source design-token and component tooling keeps the system with the team. |
| product-trade-classification | buy | provider_handover | Export-control classification needs legal judgement in changing US law; outside expert through Legal. |
| production-ai-agent-oversight | buy | open_source | Open-source tracing run in the product's environment; no customer data leaves. |
| production-infrastructure-operation | buy | open_source | Open-source infrastructure-as-code; hosting bought as ordinary infrastructure. |
| recovery-exercising | buy | open_source | Open-source restore and fault-injection tooling against the sandbox. |
| release-deployment | buy | open_source | Deterministic job on an open-source deployment platform. |
| release-planning-and-rollback | buy | open_source | Plans kept on the team's open-source repository and deployment platform. |
| reliability-monitoring | buy | open_source | Open-source metrics, logs and traces on open standards. |
| sandbox-environment-provisioning | buy | open_source | Deterministic job on open-source infrastructure-as-code; masking added. |
| secure-coding | buy | open_source | Open-source code analysis and dependency scanning in the pipeline. |
| shipped-component-inventory | buy | open_source | Open-source bill-of-materials tooling; team keeps the record. |
| usability-testing | buy | open_source | People run sessions; open-source form and research repository holds records. |
| user-experience-design | buy | open_source | Open-source design workspace; avoids a design-tool subscription. |
| vendor-data-recovery | not_decided | build | Small, product-specific routine over vendors' exports. |

Counts: before 24 buy, 4 build, 5 not_decided; after 25 open_source, 2 buy_and_extend, 5 build, 1 provider_handover.

## Questions for The Board

None.

## Cross-team points

- **product-trade-classification:** the graph says provider in-house; the realization is now provider_handover (F5 mismatch). Either the graph's provider becomes third-party or the hand-over note stands. Needs agreement from `bss-legal` (instructs the expert) and the owner of the graph.
- **billing-integration-operation:** depends on the standard billing service chosen by `tech-architecture-standards` (conflict 22); needs agreement from `tech-architecture-standards`.
- **incident-response, customer-data-loss-handling:** hand-off and notification duties sit with `bss-data-management-security` and Legal.
- **Shared platforms:** most lines assume one open-source repository, pipeline and observability platform per product; the choice is per component, so read them per application too.
- **feature-implementation, secure-coding:** hosted AI models fall under Business Support's data-handling entries (criterion 7).

## Proposals

- None beyond the values above, which are proposals until adopted. No product names were used; platform kinds only.
