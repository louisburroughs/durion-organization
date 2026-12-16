---
id: tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/automation-agent-tooling
  to: bss:subdomain/security-operations-incident-response
  carries: "A security-relevant finding about recommended agent tooling, once, for vulnerability tracking"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [tech:subdomain/automation-agent-tooling, bss:subdomain/security-operations-incident-response]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md, tech:catalog/capability/agent-tooling-fault-notification, tech:catalog/specification/agent-tooling-fault-notification, tech:catalog/contract/agent-tooling-fault-notification, "ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)", "ontologies/management/domain-models/reviews/open-register-2/ROUND-2-OUTCOME.md (Q-082)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-039; P-14, bss3-061)"]
---

# Automation & agent tooling to Security operations & incident response, security-relevant finding: cross-domain contract

Promises Business Support's Vulnerability tracking that a confirmed fault in agent tooling the Technical Team recommended, if it is security-relevant, is referred to it once, with no personal data; and leaves telling the owning team about the security effect, and everything that follows, to Business Support. Proposed with tech3-039 (third open register, 10 December 2026).

## Context-map link realized

- Technical Team context map, section 4, Business Support Team: "Automation & agent tooling | A security-relevant finding about recommended agent tooling, once, to Security operations & incident response for vulnerability tracking (Experimentation & Innovation 5; agreed by Data Management & Security, Q-082) | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Business Support context map: "Security operations & incident response | A security-relevant finding about recommended agent tooling, once, from Automation & agent tooling, for vulnerability tracking (Experimentation & Innovation 5; agreed by Data Management & Security, Q-082) | Into Business Support" (`ontologies/business-support/domain-models/context-map.md`).

## Owner

Automation & agent tooling (Technical Team, AI & Agent Engineering) owns the meaning of the finding it sends. Security operations & incident response (Business Support) owns what it does with it: tracking the vulnerability and telling the owning team. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability and operation: `tech:capability/agent-tooling-fault-notification`, `tech:operation/agent-tooling-fault-notification/approve-agent-tooling-fault-notice`. Receiving operation: `bss:operation/vulnerability-tracking/record-advisory` (tech3-039).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The security-relevant finding (event `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred`) | Which recommended agent tooling and version is affected, and what its security effect is | no | Once, when the Agent tooling engineer approves the fault notice for a confirmed fault that meets a test below |

A fault counts as security-relevant if it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE). When in doubt, it is sent (P-14, third open register, bss3-061).

## Required

Nothing. The finding needs no answer for the fault notice to go to adopting teams.

## Permitted interactions

Kind of interface: an agreed message between two teams' domains, sent once. It is not an approval gate in either direction: the warning to adopting teams is not held back for it, and Business Support approves nothing of the Technical Team's notice.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Automation & agent tooling | Send a security-relevant finding once, with no personal data | Track the vulnerability, respond to a security incident, or tell the owning team about the security effect itself; hold back the warning to adopters for the referral |
| Security operations & incident response (Business Support) | Record the finding as an advisory, track it and tell the owning team | *Proposed:* Open: nothing recorded that it may not do. Changing the Technical Team's recommendation stays with the Technical Team |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Security-relevant finding | Technical Team | Proposed term; tests from P-14 |
| Vulnerability tracking | Business Support | Business Support's capability that records the advisory |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Business Support asks this link to track the vulnerability or respond to an incident on its behalf | `tech.declined.vulnerability-handling-sits-in-security-operations` | Does it itself, in Security operations & incident response |

## Links

- Capability contract on the sending side: [`agent-tooling-fault-notification.md`](agent-tooling-fault-notification.md) (guarantee 10). Business Support side: the tool design `ontologies/business-support/tools/operations/vulnerability-tracking.yaml` (`record-advisory`).
- Specification: [`../specifications/agent-tooling-fault-notification.feature`](../specifications/agent-tooling-fault-notification.feature) ("A security-relevant fault is referred once to Vulnerability tracking"; "A fault in doubt is referred").
- Decisions: Technical decisions-steward-survey, Experimentation & Innovation 5; open register 2, Q-082; open register 3, tech3-039 and P-14.

## Open questions

1. Agreed by Data Management & Security (Q-082); `record-advisory` consumes the event (tech3-039).
2. Decided (fourth open register, tech4-052): `tech:capability/generator-fault-notification` sends its security-relevant findings on a contract of its own, [`mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md`](mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md), on MCP tool generation's own row.
