# Recheck notes: Experimentation & Innovation (core), 14 December 2026

Rule used throughout: open-source adopt is the usual outcome (inputs 2 and 3); build only for distinctive behaviour or small pieces; no full-featured SaaS (none of these is in the specialist-service class, and the domain is core). No capability needs legal judgement, and every provider is in-house.

| capability | was | now | reason |
| --- | --- | --- | --- |
| adopter-fault-notification | build | open_source | Open-source issue-tracking and notification platform; Durion adds adopter links. |
| adoption-documentation | buy | open_source | Open-source documentation-publishing platform; no subscription, content stays with Durion. |
| adoption-support | build | open_source | Open-source request-tracking platform costs less to adapt than a register built from nothing. |
| cross-context-validation | build | build | Distinctive validation of an innovation beyond its origin, built in Durion's sandboxes. |
| cross-team-migration-method | buy | open_source | Method is a published document set; open-source publishing platform. |
| innovation-adoption-register | build | build | Small deterministic report over records Durion holds; cheaper to write than to adapt a platform. |
| innovation-generalization | build | build | The lab's distinctive core work; no platform does it. |
| innovation-packaging | buy | open_source | Open-source package and component registry that Durion runs; same registry as Architecture & Standards. |
| migration-method-development | buy | open_source | Drafts are documents; open-source publishing platform. |
| non-production-isolation | build | open_source | Open-source container, network-policy and infrastructure-as-code tooling enforces separation. |
| portability-pattern-capture | buy | open_source | Patterns are documents; open-source publishing platform. |
| practical-experimentation | build | open_source | Experiments recorded on an open-source work-tracking platform with Durion's fields. |
| product-team-innovation-intake | build | open_source | Open-source form and workflow platform; an offer, never a gate. |
| research-agenda-setting | build | open_source | A ranked topic list fits an open-source work-tracking platform. |
| research-partnership-coordination | manual | manual | Human-only, few partnerships; legal advice comes from Legal, not a tool. |
| reuse-readiness-assessment | build | build | Durion's own readiness criteria; a small piece where adapting costs more. |
| sandbox-provisioning | build | open_source | Open-source infrastructure-as-code and container platforms; Durion adds templates and limits. |
| sandbox-upkeep | build | open_source | Open-source infrastructure automation with Durion's schedules; same platform as provisioning. |
| technical-service-offering | buy | open_source | Use the open-source service-request desk Business Support runs; no separate paid desk. |
| technology-scouting | build | build | Autonomous AI agent with Durion's own distinctive behaviour. |
| technology-transfer-experiments | build | build | Distinctive method work on moving applications without losing ontology. |
| technology-transfer-support | build | open_source | Support requests fit the same open-source request-tracking platform as adoption support. |
| tooling-needs-gathering | build | open_source | Intake and listing on an open-source form and work-tracking platform. |

Counts: before 6 buy, 16 build, 1 manual; after 16 open_source, 6 build, 1 manual, 0 buy.

## Questions for The Board

None. The criteria settle every line.

## Cross-team points

- **Technical service offering** depends on Business Support's service-request desk (`bss` side): it must be the same platform, not a second desk. Needs agreement from `bss-coaching-advice`/Business Support's owner of the desk.
- **Innovation packaging** depends on Architecture & Standards' shared component registry (`tech-architecture-standards`): one registry, not two.
- **Documentation publishing** (adoption documentation, migration methods, pattern capture) should use the same publishing platform that Architecture & Standards and Knowledge Engineering choose.
- **Lab register** capabilities (open_source above) assume one shared open-source work-tracking platform for the Technical Team; Team Management's project tooling may choose it.

## Proposals

- Proposal: one shared open-source work-tracking platform serves the lab register, intake, agenda, adoption support and scouting findings, so the lab carries no new subscription. Builds on the inputs 2 and 3; needs a Component sourcing decision on which platform kind.
