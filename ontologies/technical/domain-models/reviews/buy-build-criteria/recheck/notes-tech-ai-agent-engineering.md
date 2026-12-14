# Recheck notes: AI & Agent Engineering (core), 14 December 2026

All values are Proposals under the criteria (recommendations, not decisions).
| capability | was | now | reason |
| --- | --- | --- | --- |
| agent-action-trail-tooling | build | open_source | Logging and tracing plumbing is not distinctive; run an open-source platform, add Durion's record format. |
| agent-conducted-practitioner-interviews | buy | open_source | Holds interview and consent data; a SaaS adds a subscription and personal data. |
| agent-confirmation-and-halt-controls | build | build | Small, distinctive agent behaviour. |
| agent-evaluation-tooling | build | open_source | Open-source evaluation harness exists; Durion adds test sets and scoring. |
| agent-framework-evaluation | build | build | Small lab register; platform not worth a subscription. |
| agent-led-domain-research | buy | build | Core method; SaaS would run a core workflow. |
| agent-requirements-drafting | buy | build | Distinctive, core; SaaS would hold specification content. |
| agent-tooling-fault-notification | build | open_source | Alerting is commodity plumbing. |
| agent-tooling-from-methods | build | build | Distinctive core work. |
| ambiguity-detection | buy | build | The domain-agent method itself; catalog content stays in-house. |
| customer-off-boarding-automation-tooling | buy | open_source | Customer data and deletion; workflow platform Durion runs. Legal rules come via Legal. |
| generator-fault-notification | build | open_source | Same alerting platform as the other fault notifications. |
| generator-validation-for-other-languages | build | build | Compares generators with Durion's own portable generator. |
| mcp-specification-tracking | build | open_source | Feed and change watching is plumbing. |
| mcp-tool-catalog-generation | build | build | Durion's distinctive, portable generator. |
| model-integration | build | open_source | Open-source model gateway, local models possible; Durion adds provider list and data checks. |
| model-provider-watch | build | open_source | Scheduler and feed watching are plumbing. |
| pipeline-automation | build | open_source | Workflow platform is not distinctive. |
| rule-proposal-for-stewards | buy | build | Core domain-agent method. |
| tool-catalog-refresh-in-pipelines | build | build | Small deterministic step. |

Counts: before 6 buy, 14 build; after 10 open_source, 10 build, 0 buy.

## Questions for The Board

None.

## Cross-team points

- Model-integration depends on Business Support's list of approved AI providers and the data-sent-to-a-hosted-AI-provider policy (`bss-data-management-security`).
- Customer off-boarding: law-set duties (deletion, retention) must come from outside experts through `bss-legal`; the tool only carries the result.
- The four notification and pipeline items (fault notifications, pipeline-automation) probably share one alerting and workflow platform with `tech-delivery-practices-tooling`; the choice should be made once.
- The publishing application (once proposed as a bought product) no longer has a bought component for these capabilities; `tech-architecture-standards` should reread the application grouping.

## Proposals

- One shared open-source alerting platform and one workflow platform for the items marked open_source (Proposal; not decided).
