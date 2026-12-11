---
id: tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/mcp-tool-generation
  to: bss:subdomain/security-operations-incident-response
  carries: "Referral of a security-relevant generator fault (P-14), an over-granting mapping among them, to Security operations & incident response"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [tech:subdomain/mcp-tool-generation, bss:subdomain/security-operations-incident-response]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md, tech:catalog/capability/generator-fault-notification, tech:catalog/specification/generator-fault-notification, tech:catalog/contract/generator-fault-notification, tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding, "ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-14, bss3-061; tech3-051)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-052)"]
---

# MCP tool generation to Security operations & incident response, security-relevant generator fault: cross-domain contract

Promises Business Support's Vulnerability tracking that a confirmed fault in a released MCP generator, if it is security-relevant, is referred to it once, with no personal data; and leaves deciding whether it is a security incident, tracking it and telling the adopting teams about the security effect to Business Support. An over-granting mapping (one that grants more than a team's `permissions.yaml` allows) is one such fault. Agreed in the fourth open register (tech4-052, option (a), 11 December 2026); draft. It follows the same pattern as the agent tooling contract ([`automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md`](automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md)), so the team has one pattern, not two.

## Context-map link realized

- Technical Team context map, section 5, Business Support Team: the row "MCP tool generation | Referral of a mapping that grants more than `permissions.yaml` allows, to Security operations & incident response | Out to the team" (`ontologies/technical/domain-models/context-map.md`), widened by tech4-052 to "a security-relevant generator fault (P-14), an over-granting mapping among them". The widening is the cartographer's to draw.
- Business Support context map: the mirror row "Security operations & incident response | Referral of a mapping that grants more than permissions.yaml allows, from MCP tool generation | Into Business Support" (`ontologies/business-support/domain-models/context-map.md`), widened the same way.

## Owner

MCP tool generation (Technical Team, AI & Agent Engineering) owns the meaning of the fault it sends. Security operations & incident response (Business Support) owns what it does with it: deciding whether it is a security incident, tracking the vulnerability and telling the teams concerned. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability and operation: `tech:capability/generator-fault-notification`, `tech:operation/generator-fault-notification/approve-generator-fault-warning`. Receiving operation: `bss:operation/vulnerability-tracking/record-advisory` (the `consumes` entry is `bss-data-management-security`'s to add, tech4-052).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The security-relevant generator fault (event `tech:event/generator-fault-notification/security-relevant-finding-referred`) | Which released generator version is affected, what is wrong in the catalog or permission mapping it produces, and what its security effect is; for an over-granting mapping, the mapping and what it grants beyond the team's `permissions.yaml` | no | Once, when the MCP generator maintainer confirms the fault and approves the warning, for a fault that meets a test below |

A generator fault counts as security-relevant if it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE). When in doubt, it is sent (P-14, third open register, bss3-061 and tech3-051; draft). An over-granting mapping meets the second test.

The referral names teams, never a person.

## Required

Nothing. The referral needs no answer for the warning to go to adopting teams.

## Permitted interactions

Kind of interface: an agreed message between two teams' domains, sent once. It is not an approval gate in either direction: the warning to adopting teams is not held back for it, and Business Support approves nothing of the Technical Team's warning.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| MCP tool generation | Send a security-relevant generator fault once, with no personal data | Track the vulnerability, respond to a security incident, or tell teams about the security effect itself; hold back the warning to adopters for the referral |
| Security operations & incident response (Business Support) | Record the fault as an advisory, decide whether it is a security incident, track it and tell the teams concerned | Open: nothing recorded that it may not do. Releasing a corrected generator stays with MCP tool catalog generation |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Security-relevant finding | Technical Team | Proposed term; tests from P-14 |
| Vulnerability tracking | Business Support | Business Support's capability that records the advisory |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Business Support asks this link to track the vulnerability or respond to an incident on its behalf | `tech.declined.vulnerability-handling-sits-in-security-operations` | Does it itself, in Security operations & incident response |

## Links

- Capability contract on the sending side: [`generator-fault-notification.md`](generator-fault-notification.md) (guarantees 9 and 10). Business Support side: the tool design `ontologies/business-support/tools/operations/vulnerability-tracking.yaml` (`record-advisory`).
- Specification: [`../specifications/generator-fault-notification.feature`](../specifications/generator-fault-notification.feature) ("A security-relevant generator fault is referred once to Vulnerability tracking"; "A generator fault in doubt is referred").
- Decisions: Technical decisions-steward-survey, AI & Agent Engineering 3; open register 3, P-14 and tech3-051; open register 4, tech4-052.

## Open questions

1. Needs `bss-data-management-security` to add the `consumes` entry in `record-advisory` naming this contract and event (tech4-052; ROUND-2-OUTCOME section 6).
2. No period for sending the referral is recorded. Whether any law or customer contract requires notice of such a fault has no source in the RAG (US federal and the states involved, not listed; Canada differs federally and by province).
