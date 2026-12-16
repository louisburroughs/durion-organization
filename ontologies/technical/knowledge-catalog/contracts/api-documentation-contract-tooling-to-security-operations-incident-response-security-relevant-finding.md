---
id: tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/api-documentation-contract-tooling
  to: bss:subdomain/security-operations-incident-response
  carries: "A security-relevant fault in, or finding about, the contract compatibility check or the OpenAPI generation tooling, once, to Security operations & incident response for vulnerability tracking"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [tech:subdomain/api-documentation-contract-tooling, bss:subdomain/security-operations-incident-response]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md, tech:catalog/contract/contract-compatibility-checking, tech:catalog/contract/openapi-specification-generation, tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault, tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding, "ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-14)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-052, tech4-056)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-064, X20)"]
---

# API documentation & contract tooling to Security operations & incident response, security-relevant finding: cross-domain contract

Promises Business Support's Vulnerability tracking that a confirmed fault in, or finding about, a released version of the contract compatibility check or the OpenAPI generation tooling, if it is security-relevant, is referred to it once, with no personal data; and leaves deciding whether it is a security incident, tracking it and telling the teams concerned to Business Support. Agreed in the fifth open register (tech5-064 option A, with X20: these findings reach Security operations & incident response no other way; 11 December 2026); draft. It follows the pattern of the MCP tool generation contract of tech4-052 ([`mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md`](mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md)), so the team has one pattern, not two.

## Context-map link realized

- Technical Team context map, Business Support Team table: the row "API documentation & contract tooling | A security-relevant fault in, or finding about, the contract compatibility check or the OpenAPI generation tooling, once, to Security operations & incident response for vulnerability tracking (Experimentation & Innovation 5; fifth open register, tech5-064) | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Business Support context map: its mirror row "Security operations & incident response | A security-relevant fault in, or finding about, the contract compatibility check or the OpenAPI generation tooling, once, from API documentation & contract tooling, for vulnerability tracking (Experimentation & Innovation 5; fifth open register, tech5-064) | Into Business Support" (`ontologies/business-support/domain-models/context-map.md`).

## Owner

API documentation & contract tooling (Technical Team, Delivery Practices & Tooling) owns the meaning of the finding it sends. Security operations & incident response (Business Support) owns what it does with it: deciding whether it is a security incident, tracking the vulnerability and telling the teams concerned. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities and operations: `tech:capability/contract-compatibility-checking` (`tech:operation/contract-compatibility-checking/issue-fault-warning`) and `tech:capability/openapi-specification-generation` (`tech:operation/openapi-specification-generation/issue-fault-warning`). Receiving operation: `bss:operation/vulnerability-tracking/record-advisory` (its `consumes` entries name both events, tech5-064).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The security-relevant finding about the contract compatibility check (event `tech:event/contract-compatibility-checking/security-relevant-finding-referred`) | Which released version is affected, what is wrong and what its security effect is | no | Once, when the API contract steward issues the fault warning for a fault or finding that meets a test below |
| The security-relevant finding about the OpenAPI generation tooling (event `tech:event/openapi-specification-generation/security-relevant-finding-referred`) | Which released version is affected, what is wrong and what its security effect is | no | Once, when the API contract steward issues the fault warning for a fault or finding that meets a test below |

A fault or finding counts as security-relevant if it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE). When in doubt, it is sent (P-14, third open register; draft).

The referral names teams, never a person.

## Required

Nothing. The referral needs no answer for the warning to go to adopting teams.

## Permitted interactions

Kind of interface: an agreed message between two teams' domains, sent once. It is not an approval gate in either direction: the warning to adopters (through DevOps, tech4-056) is not held back for it, and Business Support approves nothing of the Technical Team's warning.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| API documentation & contract tooling | Send a security-relevant fault or finding once, with no personal data | Track the vulnerability, respond to a security incident, or tell teams about the security effect itself; hold back the warning to adopters for the referral |
| Security operations & incident response (Business Support) | Record the finding as an advisory, decide whether it is a security incident, track it and tell the teams concerned | *Proposed:* Open: nothing recorded that it may not do. Releasing a corrected version stays with API documentation & contract tooling |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Security-relevant finding | Technical Team | Proposed term; tests from P-14 |
| Vulnerability tracking | Business Support | Business Support's capability that records the advisory |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Business Support asks this link to track the vulnerability or respond to an incident on its behalf | `tech.declined.vulnerability-handling-sits-in-security-operations` (existing) | Does it itself, in Security operations & incident response |

## Links

- Capability contracts on the sending side: [`contract-compatibility-checking.md`](contract-compatibility-checking.md) and [`openapi-specification-generation.md`](openapi-specification-generation.md) (guarantee 8 of each). Business Support side: the tool design `ontologies/business-support/tools/operations/vulnerability-tracking.yaml` (`record-advisory`).
- Specifications: [`../specifications/contract-compatibility-checking.feature`](../specifications/contract-compatibility-checking.feature) and [`../specifications/openapi-specification-generation.feature`](../specifications/openapi-specification-generation.feature) ("A security-relevant fault is referred once to Vulnerability tracking").
- Decisions: Technical decisions-steward-survey, Experimentation & Innovation 5; open register 3, P-14; open register 4, tech4-052 (the pattern) and tech4-056 (the warning to adopters); open register 5, tech5-064 and X20.

## Open questions

1. *Closed*: the `consumes` entries naming this contract and its two events are in `record-advisory` (tech5-064).
2. No period for sending the referral is recorded. Whether any law or customer contract requires notice of such a fault has no source in the RAG (US federal and Canadian federal law not checked).
