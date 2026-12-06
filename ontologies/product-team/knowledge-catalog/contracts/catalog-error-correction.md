---
id: pt:catalog/contract/catalog-error-correction
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/catalog-error-correction
graph_nodes: [pt:capability/catalog-error-correction]
sources:
  - pt:catalog/capability/catalog-error-correction
  - pt:catalog/specification/catalog-error-correction
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/contract/catalog-version-history
  - pt:catalog/contract/production-ai-agent-oversight
  - pt:catalog/capability/meaning-approval
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Catalog error correction: capability contract

Promises the team, and everything that relies on the product's approved catalog, that an approved entry found wrong is corrected only on the Catalog steward's approval, that the wrong version is kept in the history, and that what relies on the entry is told what was wrong and since when. It promises that it changes nothing that relies on the entry itself. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/ai-agent-misbehaviour`, stage 4. The grouping of inputs and outputs, and the names "drafted correction" and "correction notice", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The entry found wrong | An approved term, policy, invariant, state model or specification of the product's catalog | Catalog stewardship & change control | no | always |
| That the entry is wrong, and the evidence | The finding that the entry is wrong, with what shows it (an agent's wrong action, an incident, a rule review, a support question or a customer dispute) | Catalog steward, at stage 4 of `pt:journey/ai-agent-misbehaviour` with the Contract and tool curator and the Product engineer; at stage 2 of `pt:journey/catalog-error-correction` with the Practitioner researcher and the Domain modeler. No context-map row carries it in from SRE, Incident response or Customer support (open question 5) | Open: an agent's action trail or a customer's question may hold personal data, held in SRE or Customer support (open question 6) | always |
| When the wrong version was in force | The version in force at a given time | Catalog stewardship & change control (Catalog version history, `pt:capability/catalog-version-history`) | no | to issue the notice. Which moment counts is Open (open question 2) |
| What relies on the entry | The contracts, tools, support answers, help content and product behaviour built on the entry | Catalog stewardship & change control (Change impact tracing, `pt:capability/change-impact-tracing`, same subdomain). *Proposed:* taken from there, not traced here | no | to issue the notice |
| The approval or decline | That the Catalog steward approves or declines the drafted correction and the notice | Catalog steward | Open: whether the approver recorded is a role or a person (`pt:catalog/contract/catalog-version-history`, open question 4) | always, before a correction stands or a notice is issued |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted correction | The corrected entry and the notice, not yet standing | Catalog steward | no |
| The corrected entry | A new version of the entry in the approved catalog | Catalog stewardship & change control (Catalog version history; Approved knowledge publishing); Contracts & MCP tool catalog (row "rules to enforce") | no |
| The correction notice | What was wrong in the entry and since when | Contract and tool curator (Contracts & MCP tool catalog); Customer support (row "grounded answers"); Customer onboarding & education (row "approved knowledge"); Product engineer (no row, open question 5); Site reliability engineer (no row, open question 5) | no |
| That the correction is declined | The drafted correction does not stand | Catalog steward | no |

## Preconditions

1. The entry is part of the approved catalog (entry, Exceptions; graph description, "an approved catalog entry").
2. The entry has been found wrong (Background of the specification; `pt:journey/ai-agent-misbehaviour`, stage 4; confirmation against evidence at stage 2 of `pt:journey/catalog-error-correction`). What counts as the finding in the agent journey is Open (open question 7).
3. Before a correction stands or a notice is issued: the Catalog steward has approved it (scenarios "A correction stands only once the Catalog steward has approved it" and "What relies on the entry is told what was wrong and since when"; graph candidate mode). Whether Meaning approval must also approve the corrected meaning is Open (open question 1).
4. Before a notice is issued: when the wrong version was in force has been established from the catalog history (scenario "What relies on the entry is told what was wrong and since when"; `pt:journey/catalog-error-correction`, stage 3 before stage 5).

## Guarantees

1. No correction stands without the Catalog steward's approval; a declined correction leaves the approved catalog unchanged; AI drafts and does not approve (scenario "A correction stands only once the Catalog steward has approved it"; `pt:catalog/policy/domain-agents-propose-stewards-decide`, point 2).
2. An approved correction is a new version of the entry; the wrong version stays in the history as it was approved, with when it ceased to be in force (scenario "The wrong version stays in the catalog history"; `pt:catalog/contract/catalog-version-history`, guarantee 3).
3. Once approved, the Contract and tool curator, Customer support, Customer onboarding & education and Product engineering are told what was wrong and since when; nobody is told before the notice is approved (scenario "What relies on the entry is told what was wrong and since when"; graph description and role edges).
4. The corrected entry stands in the catalog before contracts, the agent's tools and code change to follow it (scenario "The catalog is corrected before contracts, tools and code follow it"; `pt:catalog/policy/catalog-updated-before-behavior-changes`, points 1 and 2).
5. It changes no contract, tool, support answer, help content or product code, and does not halt, restrict or restore the product's AI agent (scenario "The correction changes nothing that relies on the entry"; graph role edges; `pt:catalog/contract/production-ai-agent-oversight`, guarantee 7).

## Error behaviour

Codes marked (new) are reported in the run's notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A correction is asked for an entry that is not part of the approved catalog | `pt.not-permitted.correction-only-of-approved-entries` (new) | Nothing is drafted (precondition 1) | Change the draft or proposal in its own approval |
| A correction is asked and the entry has not been found wrong | `pt.not-ready.catalog-error-not-confirmed` (new) | Nothing is drafted (precondition 2) | Have the entry checked against evidence (Rule correctness review), or the cause found |
| A drafted correction or notice is to stand or be issued and the Catalog steward has not approved it | `pt.not-ready.entry-correction-not-approved` (new) | The catalog is unchanged and nobody is told (guarantees 1 and 3) | Take the draft to the Catalog steward |
| The Catalog steward declines the drafted correction | `pt.declined.entry-correction-not-accepted` (new) | The correction does not stand (guarantee 1) | Change the draft and put it again |
| A drafted correction is looked for and none exists | `pt.not-found.entry-correction-not-found` (new) | Nothing is changed | Check which correction is meant |
| A notice is to be issued and when the wrong version was in force has not been established | `pt.not-ready.error-period-not-established` (new) | No notice is issued (precondition 4) | Have the version in force established from Catalog version history |
| It must be said since when, and no rule says which moment a version is in force from | `pt.undecided.version-in-force-not-defined` (existing) | Open | Stop and raise the open question (open question 2) |
| Who approves the corrected meaning is needed and not decided | `pt.undecided.approver-of-meaning-not-defined` (existing) | Nothing is recorded as approved on an assumed authority | Stop and raise the open question (open question 1) |
| The wrong version is to be changed or removed rather than superseded | `pt.not-permitted.catalog-history-not-rewritten` (existing) | The wrong version stays (guarantee 2) | Correct by a new version |
| The capability is asked to regenerate a contract or tool, correct an answer, help content or code, or halt or restore the agent | `pt.not-permitted.correction-changes-nothing-relying` (new) | Nothing is changed here (guarantee 5) | Take it where it sits: Contracts & MCP tool catalog, Customer support, Customer onboarding & education, Product engineering, or Production AI agent oversight in SRE |

## Rules enforced

- `pt:catalog/policy/catalog-updated-before-behavior-changes`: guarantee 4.
- `pt:catalog/policy/domain-agents-propose-stewards-decide`: precondition 3 and guarantee 1.
- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: guarantee 5 (the agent's halt, restoration and risk report sit in SRE).
- Preconditions 1, 2 and 4 and guarantees 2 and 3 rest on the graph's description and role edges, the journeys' order and `pt:catalog/contract/catalog-version-history`, not on a catalog rule.

## Related capabilities

Edges to capabilities of `pt:journey/ai-agent-misbehaviour` only. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/incident-response` | precedes | `pt:capability/catalog-error-correction` | Stage 3 before stage 4; order only. In `pt:journey/catalog-error-correction` incident handling (stage 4) also comes before correction (stage 5) |
| `pt:capability/catalog-error-correction` | parallel_with | `pt:capability/agent-tool-exposure` | Both at stage 4, "Finding the cause: rule, tool exposure or model": the cause is looked for in the rule and in the tool's exposure side by side |
| `pt:capability/catalog-error-correction` | precedes | `pt:capability/mcp-catalog-generation` | Stage 4 before stage 5; the catalog is corrected before tool metadata follows it (`pt:catalog/policy/catalog-updated-before-behavior-changes`, point 2). Not `requires`: the tools are regenerated only when the cause was the rule |
| `pt:capability/catalog-error-correction` | precedes | `pt:capability/live-product-maintenance` | Stage 4 before stage 5; code follows the catalog (same policy); the Product engineer contributes "Correction of product behaviour built on the wrong entry" |

Outside this journey, Catalog version history establishes "since when" (precondition 4); that edge belongs to `pt:journey/catalog-error-correction` and is not reported here.

## Links

- Capability entry: [`../capabilities/catalog-error-correction.md`](../capabilities/catalog-error-correction.md)
- Specification: [`../specifications/catalog-error-correction.feature`](../specifications/catalog-error-correction.feature)
- Rules: [`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md), [`domain-agents-propose-stewards-decide`](../policies/domain-agents-propose-stewards-decide.md), [`team-owns-and-oversees-its-own-ai-agent`](../policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-support-grounded-answers`](catalog-stewardship-change-control-to-customer-support-grounded-answers.md) and [`catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge`](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) carry the published language; neither exposes the correction notice (open question 4). No event is emitted here.

## Open questions

1. Whether the Catalog steward's approval is enough, or the corrected meaning must also go through Meaning approval, whose approver (Catalog steward alone or the team by consensus) is not decided.
2. Which moment a version is "in force" from, and so what "since when" in the notice means (`pt:catalog/contract/catalog-version-history`, open question 2).
3. Whether and how customers given a wrong answer are told, and when a catalog error is reported to Enterprise risk (gaps on stages 7 and 8 of `pt:journey/catalog-error-correction`).
4. The cross-domain contracts to Customer support, Customer onboarding & education and Marketing expose only "That the published language has changed"; whether the correction notice crosses on the same rows, and with what content, is not recorded.
5. No context-map row carries a suspected error in from SRE, Incident response or Customer support, or the notice out to SRE or Product engineering.
6. Whether the evidence that an entry is wrong (an agent's action trail, a customer's question) holds personal data, and where it is kept.
7. In `pt:journey/ai-agent-misbehaviour`, who settles that the cause is the rule rather than the tool exposure or the model.
8. Guarantee 5's part on the agent rests on the Production AI agent oversight contract; no AI standard is written.
9. No legal point is stated. Whether US federal or state law (states not listed) or Canadian law requires correcting or disclosing a wrong rule a product or AI agent applied has no source in the RAG.
