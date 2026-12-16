# Round 6 apply notes: tech-ai-agent-engineering-b

## Left open (fix not plain from the record)

- `tech:catalog/contract/customer-off-boarding-automation-tooling`, Related capabilities (tech-ai-agent-engineering-b:27): the graph's edges `precedes` `tech:capability/adoption-documentation` and `parallel_with` from `tech:capability/non-production-isolation` are not listed; the section is limited to one journey. Add them or widen the scope line: open, text left.
- `tech:catalog/contract/customer-off-boarding-automation-tooling`, Error behaviour row `tech.undecided.off-boarding-tools-release-and-fault-route` (tech-ai-agent-engineering-b:23): the release route is now carried by recorded rows; the "When" cell fix is open. Row marked *Proposed.*, text left.
- `tech:catalog/contract/generator-fault-notification`, Open questions 7 (tech-ai-agent-engineering-b:47): "Who approves besides the MCP generator maintainer (entry, open question 7)" has no entry question; left as written, open. The Related capabilities row to MCP tool catalog generation ("entry, open question 6") and the "Not reported" sentence ("entry, open question 2") also cite old numbers with no matching entry question (old 6: whether the corrected release depends on the warning; old 2: whether regeneration is required, decided by AI & Agent Engineering 2); left as written, open.
- `tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`, Shared meaning "Rule proposal" (tech-ai-agent-engineering-b:29): marked proposed.
- `tech:catalog/contract/mcp-specification-tracking`, Error behaviour row `tech.undecided.mcp-change-handover-not-agreed` (tech-ai-agent-engineering-b:75): still cites "(entry, open question 5)", now about agent frameworks; whether the row is still needed is open. Row marked *Proposed.*, citation left.
- `tech:catalog/contract/mcp-specification-tracking`, intro "written for" and anchor journey (tech-ai-agent-engineering-b:78): anchor journey open (entry, open question 6); the `triggers` edge is now listed in Related capabilities.
- `tech:catalog/contract/model-integration`, Related capabilities (tech-ai-agent-engineering-b:130): the graph's edges `model-integration` precedes `agent-tooling-from-methods` and `agent-tooling-fault-notification`, and `agent-evaluation-tooling` parallel_with `model-integration`, are not listed; the section is limited to one journey. Add them or widen the scope line: open, text left. The row to the Recommendation and adoption register still says "no row carries the integration to the register"; left for the same review.
- `tech:catalog/contract/model-provider-watch`, Related capabilities (tech-ai-agent-engineering-b:147): the graph's edges `model-provider-watch` precedes `bss:capability/vendor-dependency-advice` and `pt:capability/change-impact-tracing` are not listed; the section is limited to `pt:journey/team-vendor-exit`. Add them or widen the scope line: open, text left.
- `tech:catalog/contract/rule-proposal-for-stewards`, Open questions 4 (tech-ai-agent-engineering-b:33): "(entry, open question 4)" points to the parked role question, not "whether the Agent methods engineer alone approves"; fix open, text left.
- `tech:catalog/contract/rule-proposal-for-stewards`, Error behaviour row `tech.not-found.rule-proposal-method-not-found` (tech-ai-agent-engineering-b:31): only the "read" case rests on nothing decided, but the not-found code covers all three cases; whole row marked *Proposed.*

## Error codes

- `tech.undecided.generator-fault-security-referral`: retired (fourth open register, tech4-052); `generator-fault-notification` contract now says "retired". Source row tech-ai-agent-engineering-b:50. Check errors.md marks it retired.
- `tech.undecided.sandbox-data-rules-not-stated`: retired, replaced by `tech.declined.data-not-allowed-in-sandbox` (K-21). Source rows tech-ai-agent-engineering-b:17 and :151. Check errors.md.
- `tech.undecided.catalog-refresh-step-route-to-teams`: its meaning narrows to "whether the row 'MCP generators' also carries the catalog refresh step" (the route to DevOps is decided, Delivery Practices & Tooling 4, tech-033). Reword in errors.md if its text still asks which row. Source row tech-delivery-practices-tooling-b:174.
- `tech.undecided.catalog-refresh-stale-input-handling-not-defined`: retirement decided (fourth open register, tech4-062; entry open question 3, "The code is no longer raised"); `tool-catalog-refresh-in-pipelines` contract no longer says "retirement proposed". Source row tech-ai-agent-engineering-b:101. Check errors.md marks it retired.

## Glossary

- "Rule proposal": no Technical glossary row (tech-ai-agent-engineering-b:29); add one if the steward agrees. Term stays proposed.
- "Security-relevant finding": no Technical glossary row (tech-ai-agent-engineering-b:118); term stays proposed.

## Progress

done: tech:catalog/contract/customer-off-boarding-automation-tooling, 11 marked proposed, 8 changes
done: tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods, 2 marked proposed, 2 changes
done: tech:catalog/contract/generator-fault-notification, 15 marked proposed, 9 changes
done: tech:catalog/contract/generator-validation-for-other-languages, 16 marked proposed, 0 changes
done: tech:catalog/contract/mcp-specification-tracking, 11 marked proposed, 3 changes
done: tech:catalog/contract/mcp-tool-catalog-generation, 2 marked proposed, 4 changes
done: tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh, 8 marked proposed, 5 changes
done: tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators, 2 marked proposed, 5 changes
done: tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault, 2 marked proposed, 6 changes
done: tech:catalog/contract/model-integration, 10 marked proposed, 5 changes
done: tech:catalog/contract/model-provider-watch, 15 marked proposed, 2 changes
done: tech:catalog/contract/pipeline-automation, 2 marked proposed, 6 changes
done: tech:catalog/contract/rule-proposal-for-stewards, 2 marked proposed, 4 changes
done: tech:catalog/contract/tool-catalog-refresh-in-pipelines, 12 marked proposed, 4 changes
