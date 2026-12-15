# Recheck notes: Delivery Practices & Tooling (core), 14 December 2026

| capability | was | now | reason |
| --- | --- | --- | --- |
| agent-action-observability | build | open_source | Open-source telemetry platform exists; Durion adds agent-specific views. |
| api-documentation-standards | buy | open_source | Publishing a standard needs no hosted SaaS; avoids a subscription in a core domain. |
| backup-and-recovery-practice | buy | open_source | Guidance published on an open-source documentation platform. |
| capacity-planning-practice | buy | open_source | Same. |
| component-inventory-tooling | buy | open_source | Open-source inventory and bill-of-materials tooling; Durion keeps the data. |
| contract-compatibility-checking | buy | open_source | Open-source comparison tools in the pipeline. |
| dependency-watch-tooling | buy | open_source | Open-source dependency and vulnerability scanners. |
| documentation-and-permissions-checks | build | build | Durion's own rules; small; no platform offers them. |
| incident-practice-guidance | buy | open_source | Guidance on an open-source documentation platform. |
| mandatory-change-tooling | buy | open_source | Open-source workflow and tracking platform plus Durion's deadline behaviour. |
| mcp-catalog-refresh | build | build | Tied to Durion's own MCP catalog format; small. |
| monitoring-tooling-provision | build | open_source | Open-source monitoring stack teams run themselves; Durion adds configuration. |
| observability-pattern-adoption | buy | open_source | Guidance on an open-source documentation platform. |
| ontology-check-integration | build | build | Glue between Durion's own checks and the pipeline. |
| openapi-specification-generation | buy | open_source | Open-source generators reading code annotations. |
| permissions-file-tooling | build | build | Durion's own file format; small. |
| pipeline-tooling-provision | build | open_source | Open-source CI/CD platform; Durion supplies templates. |
| release-and-roll-back-practice | build | open_source | Practice guidance, not a tool; documentation platform and the pipeline platform. |
| reliability-practice-guidance | buy | open_source | Guidance on an open-source documentation platform. |

Counts: before 11 buy, 8 build; after 15 open_source, 4 build.

## Questions for The Board

None.

## Cross-team points

- Several rows share one open-source documentation platform (the former "publishing application"), one open-source pipeline platform and one component registry. Their choice is one decision per application, to be made with `tech-architecture-standards` (Component sourcing) and, for a registry used across teams, Procurement.
- Any open-source licence outside the pre-cleared list goes to `bss-legal` (Intellectual property support).

## Proposals

- Treat the documentation platform, the pipeline platform and the component registry as three build-or-buy records, not nineteen. This is a proposal built on the draft's note that decisions are per component.
