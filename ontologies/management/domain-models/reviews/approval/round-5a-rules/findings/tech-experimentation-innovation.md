# tech-experimentation-innovation: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| tech:catalog/policy/scouted-work-share-of-planned-research | tech:role/technology-researcher |
| tech:catalog/policy/tools-development-sandboxes-are-non-production | tech:role/sandbox-steward |

Reasons: the share is applied and its "used up" state raised in Research agenda setting (accountable role Technology researcher); Team work planning only keeps the counts. The sandbox rule governs Sandbox provisioning and Sandbox upkeep, both owned by the Sandbox steward.

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| tech:catalog/policy/scouted-work-share-of-planned-research | 5 | `ontologies/technical/domain-models/context-map.md`, line 108 (subdomain link Project management to Technology research & experiments, tech5-048) and line 148 (Team Management to Experimentation & Innovation) | The row the open point says is not drawn is now drawn. Remove the bullet under "Not settled by this rule". Old: "No context-map row is drawn yet from Project management to Technology research & experiments for the counts; the row is agreed (tech5-048) and is the cartographer's to draw." New: (removed). |
| tech:catalog/policy/tools-development-sandboxes-are-non-production | 2 | Statement points 5 (what AI may do unattended: patches, rebuilds, retiring an idle sandbox, the monthly cap) and 6 (records of a retired sandbox); `graph.yaml` capability `tech:capability/sandbox-upkeep` ("Keeping the tools-development sandboxes usable, current and retired when no longer needed", owned by `tech:role/sandbox-steward`) | Add `tech:capability/sandbox-upkeep` to `graph_nodes`, and add `[../capabilities/sandbox-upkeep.md](../capabilities/sandbox-upkeep.md)` under "Governs". Points 5 and 6 govern upkeep and retirement, not provisioning. Do not add `tech:capability/non-production-isolation`: the rule leaves isolation to that capability ("Not settled by this rule"). |
| tech:catalog/policy/tools-development-sandboxes-are-non-production | 4 | Point 5 itself cites The Board, P-23, tech4-075, 11 December 2026 | The note calls a Board decision a Proposal. Old: "*Agents' note:* the 10% is a Proposal figure, not checked against any cost data." New: "*Agents' note:* the 10% is The Board's figure (P-23) and is not checked against any cost data." |

The kinds are correct for both rules (application policies: choices a later decision could change, stating no law). The sandbox rule's statements of law (point 4, PIPEDA, Canada federal; the US federal and state gaps; point 6's retention gaps) name their jurisdiction and stay open as evidence still needed. They are not findings.

No other findings: I consent to the rest.
