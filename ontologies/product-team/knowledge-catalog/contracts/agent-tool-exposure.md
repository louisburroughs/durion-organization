---
id: pt:catalog/contract/agent-tool-exposure
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/agent-tool-exposure
graph_nodes: [pt:capability/agent-tool-exposure]
sources:
  - pt:catalog/capability/agent-tool-exposure
  - pt:catalog/specification/agent-tool-exposure
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/policy/engineering-principles-ai
  - pt:catalog/contract/contract-definition
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 9)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.13)
---

# Agent tool exposure: capability contract

Promises the team, MCP catalog generation and Product engineering that a capability is exposed to the product's AI agent only when it has an approved contract, falls within the approved AI standards (or Standards has granted an exception; or, while no AI agent standard is approved, meets Business Support's security and privacy policies and is recorded as provisional) and the team has decided it by consensus, with the permissions its tool requires named; and that leaving a tool off the list is never offered as access control.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for a tool | A member or customer need for the product's AI agent to perform a capability | A member of the team, or a customer need as the team receives it (trigger of `pt:journey/agent-tool-exposure-request`) | no | when the capability starts from a request |
| The approved contract | The capability contract that stands for the capability | Contracts & MCP tool catalog (Contract definition) | no | always |
| The approved AI standards | The requirements for agent behaviour, autonomy and checks | Standards, Management Team (`mgmt:capability/ai-agent-standards-approval`). None is written yet; the row carrying approved standards lands in Product engineering (open question 1). The standards cover the production agent only (Product Ontology 9) | no | once one is approved |
| Business Support's security and privacy policies | The policies a provisional exposure is checked against | *Proposed:* Security policy & risk and Privacy & data protection (Data Management & Security, Business Support Team). Open: which row carries them to this subdomain (open question 1) | no | while no AI agent standard is approved (Product Ontology 9) |
| The team's consensus decision | That the team has agreed by consensus to expose the capability, or not | *Proposed:* Consensus decisions & escalation (Consensus decision-making). Open: no context-map row runs this way | no | always (Product Ontology 1) |
| The permissions a tool would require | What each operation of the tool requires | Contracts & MCP tool catalog (Permissions catalog maintenance); Product engineer (`pt:role/product-engineer`) | no | always |
| Standards' decision on an exception | Granted or refused | *Proposed:* Standards, Management Team. Open: no row from Standards to this subdomain (open question 1) | no | when an exception was asked |
| *Proposed.* What a wrong action was traced to | That a tool's exposure was the cause of a wrong action by the agent | SRE (Production AI agent oversight; `pt:journey/ai-agent-misbehaviour`, stage 4). Open: no row (open question 3) | no | when the capability starts from a wrong action |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The candidate list | Capabilities AI lists as candidate tools, each with the result of its check against the AI standards | Contract and tool curator (`pt:role/contract-and-tool-curator`) | no |
| The exposure decision | For each capability: exposed or not, provisional or not, and the permissions its tool requires | *Proposed:* Contracts & MCP tool catalog (MCP catalog generation); Product engineering (enforcement). Open: the cross-domain contract does not list it (open question 2) | no |
| A declined request | That the request is declined, with its reasons | The member who asked | no |
| A request for an exception | That an exposure falls outside the approved AI standards and the team asks for an exception | *Proposed:* Standards, Management Team. Open: no row from this subdomain (open question 1) | no |

No input or output is personal data.

## Preconditions

1. The capability has an approved contract (`pt:capability/contract-definition`; `pt:catalog/contract/contract-definition`, guarantee 2). Specification, "A capability without an approved contract is not exposed".
2. The exposure has been checked against the approved AI standards and falls within them, or Standards has granted an exception (`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, point 2; domain map, Decisions from review, exceptions). Specifications, "A capability exposed within the approved AI standards goes to tool generation with its permissions" and "An exposure outside the approved AI standards is not made without an exception". While no AI agent standard is approved, the exposure has instead been checked against Business Support's security and privacy policies and meets them (Product Ontology 9; "Before any AI agent standard is approved, an exposure is provisional" and "A provisional exposure that does not meet the security and privacy policies is not made").
3. The permissions the tool would require are defined before the exposure; the exposure selects from documented operations whose permissions are defined (`pt:capability/permissions-catalog-maintenance`; guide 5; Product Ontology 7). Specifications, first scenario and "An exposure selects from operations whose permissions are already defined".
4. The team has decided the exposure by consensus (graph, mode reason; Product Ontology 1). Specifications, "An AI-listed candidate is not an exposure, and a declined request keeps its reasons" and "An exposure is decided by the team's consensus".

## Guarantees

1. An exposed capability is recorded with the permissions its tool requires, and the decision is available to MCP catalog generation and to Product engineering ("A capability exposed within the approved AI standards goes to tool generation with its permissions").
2. Nothing is exposed on an AI-listed candidate alone; a declined request is recorded with its reasons ("An AI-listed candidate is not an exposure, and a declined request keeps its reasons").
3. No capability without an approved contract is exposed ("A capability without an approved contract is not exposed").
4. Nothing outside the approved AI standards is exposed unless Standards has granted an exception ("An exposure outside the approved AI standards is not made without an exception").
5. Every exposed tool names the permissions it requires, and the tool's absence from a list is never offered as access control; authorization is enforced when the tool runs, in Product engineering ("Leaving a tool out of the list is not access control").
6. The capability generates no tool, keeps no `permissions.yaml` and halts or restricts no agent in production (entry, "Ends when"; no scenario).
7. An exposure made while no AI agent standard is approved is recorded as provisional, and is rechecked once a standard is approved; it stays only if it falls within the standard or Standards grants an exception ("A provisional exposure is rechecked once a standard is approved"; Product Ontology 9).
8. Nothing is exposed without the team's consensus; no single member or vote decides it ("An exposure is decided by the team's consensus"; Product Ontology 1).
9. An exposed action needs a person's confirmation when its capability's mode is "AI-led and human-approved" or "human-only", when it changes recorded data or touches personal data, or when it acts outside the product. Each operation's `approvals` field in the tool design states which applies, and the team agrees it with the exposure by consensus. The rule is checked against Business Support's security and privacy policies, provisionally where no standard exists yet (scenario "An exposed action needs a person's confirmation in the stated cases"; third open register, pt3-043.13, 10 December 2026; Product Ontology 1 and 9). Stricter triggers in those policies prevail, since teams accept them as they are.

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Exposure is asked for a capability with no contract | `pt.not-found.contract-not-found` | Nothing is exposed (guarantee 3) | Has a contract drafted in Contract definition |
| Exposure is asked for a capability whose contract is not approved | `pt.not-ready.contract-not-approved` | Nothing is exposed (guarantee 3) | Takes the contract to the Contract and tool curator |
| *Proposed.* An exposure decision is asked for and none is recorded | `pt.not-found.exposure-decision-not-found` | Nothing is returned as decided | Checks which capability is meant, or puts the request |
| An exposure is to be recorded and the permissions its tool requires are not defined | `pt.not-ready.tool-permissions-not-defined` | Nothing is exposed (guarantee 5) | Has the permissions defined in Permissions catalog maintenance |
| An AI-listed candidate is to be treated as exposed before people have decided | `pt.not-ready.exposure-not-decided` | Nothing is exposed (guarantee 2) | Puts the candidate to the people who decide |
| The exposure falls outside the approved AI standards | `pt.declined.exposure-outside-ai-standards` | Nothing is exposed (guarantee 4) | Changes the exposure, or asks Standards for an exception |
| An exception has been asked and Standards has not decided | `pt.not-ready.standards-exception-not-decided` | Nothing is exposed (guarantee 4) | Waits for Standards' decision |
| Standards refused the exception | `pt.declined.standards-exception-refused` | Nothing is exposed (guarantee 4) | Keeps within the standard |
| People declined the request | `pt.declined.exposure-request-not-accepted` | Nothing is exposed; the reasons are recorded (guarantee 2) | Changes the request and puts it again, or accepts the decision |
| Leaving a tool off the agent's list is offered as the control on what the agent may do | `pt.not-permitted.tool-list-filtering-is-not-access-control` | The tool's permissions still apply when it runs (guarantee 5) | Defines the permissions and has them enforced in Product engineering |
| No AI agent standard is approved and the exposure does not meet Business Support's security and privacy policies | `pt.declined.provisional-exposure-outside-security-policies` | Nothing is exposed (precondition 2) | Changes the exposure, or asks Data Management & Security |
| A provisional exposure, rechecked against a newly approved standard, falls outside it | `pt.declined.exposure-outside-ai-standards` | It does not stay exposed unless Standards grants an exception (guarantee 7) | Changes the exposure, or asks Standards for an exception |
| The team has not reached consensus on the exposure | `pt.declined.consensus-not-reached` | Nothing is exposed (guarantee 8) | Keeps seeking consensus, or asks for facilitation |

## Rules enforced

- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: point 2 in precondition 2 and guarantee 4.
- `tech:catalog/policy/engineering-principles-security` (EP-SEC-05, EP-SEC-13) and `tech:catalog/policy/engineering-principles-ai` (EP-AI-01, EP-AI-03, EP-AI-09, EP-AI-11): they govern this capability in the graph and the specification; which term each enforces is open.

Recorded statements the contract shows, without adding a rule: guidelines rule 5 (guarantee 2) and rule 9 (guarantee 5), both *Established*; the Product Team domain map's decision on exceptions to an approved standard (guarantee 4); `pt:catalog/contract/contract-definition`, guarantee 2 (precondition 1).

## Related capabilities

Only capabilities of `pt:journey/existing-product-ontology-build` are listed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent tool exposure | requires | Contract definition (`pt:capability/contract-definition`) | Precondition 1 holds only because Contract definition produced an approved contract |
| Agent tool exposure | precedes | MCP catalog generation (`pt:capability/mcp-catalog-generation`) | Order: exposure at stages 1 and 2, generation at stage 5 of `pt:journey/agent-tool-exposure-request`; both at stage 20 of this journey. Not `requires`: the catalog holds every documented operation and exposure selects a subset for the agent (Product Ontology 7) |
| Agent tool exposure | requires | Permissions catalog maintenance (`pt:capability/permissions-catalog-maintenance`) | Precondition 3: permissions come first (Product Ontology 7) |
| Agent tool exposure | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | Precondition 4 (Product Ontology 1) |

## Links

- Capability entry: [`../capabilities/agent-tool-exposure.md`](../capabilities/agent-tool-exposure.md)
- Specification: [`../specifications/agent-tool-exposure.feature`](../specifications/agent-tool-exposure.feature)
- Rules: [`../policies/team-owns-and-oversees-its-own-ai-agent.md`](../policies/team-owns-and-oversees-its-own-ai-agent.md); [`engineering-principles-security`](../../../technical/knowledge-catalog/policies/engineering-principles-security.md) (EP-SEC-05, EP-SEC-13); [`engineering-principles-ai`](../../../technical/knowledge-catalog/policies/engineering-principles-ai.md) (EP-AI-01, EP-AI-03, EP-AI-09, EP-AI-11)
- Decisions: Product Team domain map, Decisions from review: "Who owns the product's AI agent in production?" and "Who proposes retiring an approved standard, and who decides an exception to one?"; steward survey, Product Ontology 1, 7 and 9 (`ontologies/product-team/domain-models/decisions-steward-survey.md`). Settled questions: Product Ontology 9 (provisional exposure after a check against Business Support's security and privacy policies, rechecked once a standard is approved: precondition 2, guarantee 7); Product Ontology 1 (the team by consensus: precondition 4, guarantee 8); third open register, pt3-043.13, 10 December 2026 (guarantee 9; `pt.undecided.tool-confirmation-not-decided` retires with no replacement, and the gap on stage 4 of `pt:journey/agent-tool-exposure-request` can be removed). The rule in guarantee 9 has not yet been checked by Data Management & Security against Business Support's policies.
- Cross-domain contracts it relies on: [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md) (same subdomain, exposing side; it does not yet list the exposure decision).

## Open questions

1. The approved AI standards, Standards' decision on an exception and the request for one cross between Standards and Contracts & MCP tool catalog with no context-map row; the rows end in Product engineering.
2. Whether the exposure decision travels on the row "contracts, MCP catalog" to Product engineering; that contract does not list it.
3. A wrong action traced to a tool, and the hand-over to agent oversight, cross between SRE and Contracts & MCP tool catalog with no context-map row.
