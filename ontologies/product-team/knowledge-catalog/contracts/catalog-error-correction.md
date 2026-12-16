---
id: pt:catalog/contract/catalog-error-correction
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-006)
---

# Catalog error correction: capability contract

Promises the team, and everything that relies on the product's approved catalog, that an approved entry found wrong is corrected only on the Catalog steward's approval, that the wrong version is kept in the history, and that what relies on the entry is told what was wrong and since when. It promises that it changes nothing that relies on the entry itself. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/ai-agent-misbehaviour`, stage 4. The grouping of inputs and outputs, and the names "drafted correction" and "correction notice", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The entry found wrong | An approved term, policy, invariant, state model or specification of the product's catalog | Catalog stewardship & change control | no | always |
| That the entry is wrong, and the evidence | The finding that the entry is wrong, with what shows it (an agent's wrong action, an incident, a rule review, a support question or a customer dispute) | Catalog steward, at stage 4 of `pt:journey/ai-agent-misbehaviour` with the Contract and tool curator and the Product engineer; at stage 2 of `pt:journey/catalog-error-correction` with the Practitioner researcher and the Domain modeler. *Proposed:* No context-map row carries it in from SRE, Incident response or Customer support (open question 3) | *Proposed:* Open: an agent's action trail or a customer's question may hold personal data, held in SRE or Customer support (open question 4) | always |
| The approved assessment | Data governance's approved assessment of the wrong entry, taken as the correction's evidence (Product Ontology 13) | *Proposed:* Business Support, Data governance & stewardship (`bss:subdomain/data-governance-stewardship`). Open: no context-map row carries it here | *Proposed:* Open: as for the evidence above | always, once the finding is to be corrected |
| The correction method | The Technical Team's approved rule correction method, and the notice that a version was revised or withdrawn, used only if the team chooses, as coaching (Product Ontology 12) | Ontology engineering methods (Technical Team), on the row "The method for correcting a wrong catalog entry" (third open register, tech3-036) | no | optional |
| When the wrong version was in force | The version in force at a given time | Catalog stewardship & change control (Catalog version history, `pt:capability/catalog-version-history`) | no | to issue the notice. A version is in force from release (Product Evolution 16) |
| *Proposed.* What relies on the entry | The contracts, tools, support answers, help content and product behaviour built on the entry | Catalog stewardship & change control (Change impact tracing, `pt:capability/change-impact-tracing`, same subdomain). *Proposed:* taken from there, not traced here | no | to issue the notice |
| The approval or decline | That the Catalog steward approves or declines the drafted correction and the notice | Catalog steward | no (the approver is recorded as the team with its decision record id, or as a role id, never a person: `pt:catalog/contract/catalog-version-history`, guarantee 10; third open register, R-44) | always, before a correction stands or a notice is issued |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted correction | The corrected entry and the notice, not yet standing | Catalog steward | no |
| The corrected entry | A new version of the entry in the approved catalog | Catalog stewardship & change control (Catalog version history; Approved knowledge publishing); Contracts & MCP tool catalog (row "rules to enforce") | no |
| The correction notice | What was wrong in the entry and since when | Contract and tool curator (Contracts & MCP tool catalog); Customer support (row "grounded answers", on which the notice crosses, Product Ontology 13; Support request handling tells the customers given a wrong answer); Customer onboarding & education (row "approved knowledge"); *Proposed:* Product engineer (no row, open question 3); Site reliability engineer (no row, open question 3) | no |
| That the correction is declined | The drafted correction does not stand | Catalog steward | no |
| A rule needing remodeling | A wrong rule that cannot be corrected without changing the model, put in as a scope change | *Proposed:* Product roadmap & improvement (`pt:subdomain/product-roadmap-improvement`) (Product Ontology 13). Open: no context-map row carries it there | no |

## Preconditions

1. The entry is part of the approved catalog (entry, Exceptions; graph description, "an approved catalog entry").
2. The entry has been found wrong (Background of the specification; `pt:journey/ai-agent-misbehaviour`, stage 4; confirmation against evidence at stage 2 of `pt:journey/catalog-error-correction`). *Proposed:* What counts as the finding in the agent journey is Open (open question 5).
3. Before a correction stands or a notice is issued: the Catalog steward has approved it (scenarios "A correction stands only once the Catalog steward has approved it" and "What relies on the entry is told what was wrong and since when"; graph candidate mode). The Catalog steward approves under the team's decision rights agreed in Ontology bundle setup (Product Ontology 1).
4. Before a notice is issued: when the wrong version was in force has been established from the catalog history (scenario "What relies on the entry is told what was wrong and since when"; `pt:journey/catalog-error-correction`, stage 3 before stage 5).
5. Before a correction is drafted: Data governance's approved assessment of the wrong entry is to hand (scenario "A correction rests on Data governance's approved assessment"; Product Ontology 13).

## Guarantees

1. No correction stands without the Catalog steward's approval; a declined correction leaves the approved catalog unchanged; AI drafts and does not approve (scenario "A correction stands only once the Catalog steward has approved it"; `pt:catalog/policy/domain-agents-propose-stewards-decide`, point 2).
2. An approved correction is a new version of the entry; the wrong version stays in the history as it was approved, with when it ceased to be in force (scenario "The wrong version stays in the catalog history"; `pt:catalog/contract/catalog-version-history`, guarantee 3).
3. Once approved, the Contract and tool curator, Customer support, Customer onboarding & education and Product engineering are told what was wrong and since when; nobody is told before the notice is approved (scenario "What relies on the entry is told what was wrong and since when"; graph description and role edges).
4. The corrected entry stands in the catalog before contracts, the agent's tools and code change to follow it (scenario "The catalog is corrected before contracts, tools and code follow it"; `pt:catalog/policy/catalog-updated-before-behavior-changes`, points 1 and 2).
5. It changes no contract, tool, support answer, help content or product code, and does not halt, restrict or restore the product's AI agent (scenario "The correction changes nothing that relies on the entry"; graph role edges; `pt:catalog/contract/production-ai-agent-oversight`, guarantee 7).
6. The correction notice crosses to Customer support on the "grounded answers" row; customers given a wrong answer are told by Support request handling, not here (scenario "The notice crosses on grounded answers and Support tells the customers"; Product Ontology 13).
7. A wrong rule that needs remodeling is not remodeled here: it goes in as a scope change through Product roadmap & improvement (scenario "A rule needing remodeling goes in as a scope change"; Product Ontology 13).
8. The Technical Team's rule correction method is optional coaching: a correction is not held for want of it (scenario "A correction does not wait for the Technical correction method"; Product Ontology 12).

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A correction is asked for an entry that is not part of the approved catalog | `pt.not-permitted.correction-only-of-approved-entries` | Nothing is drafted (precondition 1) | Change the draft or proposal in its own approval |
| A correction is asked and the entry has not been found wrong | `pt.not-ready.catalog-error-not-confirmed` | Nothing is drafted (precondition 2) | Have the entry checked against evidence (Rule correctness review), or the cause found |
| A drafted correction or notice is to stand or be issued and the Catalog steward has not approved it | `pt.not-ready.entry-correction-not-approved` | The catalog is unchanged and nobody is told (guarantees 1 and 3) | Take the draft to the Catalog steward |
| The Catalog steward declines the drafted correction | `pt.declined.entry-correction-not-accepted` | The correction does not stand (guarantee 1) | Change the draft and put it again |
| *Proposed.* A drafted correction is looked for and none exists | `pt.not-found.entry-correction-not-found` | Nothing is changed | Check which correction is meant |
| A notice is to be issued and when the wrong version was in force has not been established | `pt.not-ready.error-period-not-established` | No notice is issued (precondition 4) | Have the version in force established from Catalog version history |
| A correction is asked and Data governance's approved assessment is not to hand | `pt.not-ready.data-governance-assessment-not-approved` | Nothing is drafted (precondition 5) | Obtain the approved assessment from Data governance |
| The wrong version is to be changed or removed rather than superseded | `pt.not-permitted.catalog-history-not-rewritten` | The wrong version stays (guarantee 2) | Correct by a new version |
| The capability is asked to regenerate a contract or tool, correct an answer, help content or code, or halt or restore the agent | `pt.not-permitted.correction-changes-nothing-relying` | Nothing is changed here (guarantee 5) | Take it where it sits: Contracts & MCP tool catalog, Customer support, Customer onboarding & education, Product engineering, or Production AI agent oversight in SRE |

## Rules enforced

- `pt:catalog/policy/catalog-updated-before-behavior-changes`: guarantee 4.
- `pt:catalog/policy/domain-agents-propose-stewards-decide`: precondition 3 and guarantee 1.
- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: guarantee 5 (the agent's halt, restoration and risk report sit in SRE).
- Preconditions 1, 2 and 4 and guarantees 2 and 3 rest on the graph's description and role edges, the journeys' order and `pt:catalog/contract/catalog-version-history`, not on a catalog rule.

## Related capabilities

Edges to capabilities of `pt:journey/ai-agent-misbehaviour`, as in the Product Team graph, and two `triggers` edges outside it.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/incident-response` | precedes | `pt:capability/catalog-error-correction` | Stage 3 before stage 4; order only. In `pt:journey/catalog-error-correction` incident handling (stage 4) also comes before correction (stage 5) |
| `pt:capability/catalog-error-correction` | parallel_with | `pt:capability/agent-tool-exposure` | Both at stage 4, "Finding the cause: rule, tool exposure or model": the cause is looked for in the rule and in the tool's exposure side by side |
| `pt:capability/catalog-error-correction` | precedes | `pt:capability/mcp-catalog-generation` | Stage 4 before stage 5; the catalog is corrected before tool metadata follows it (`pt:catalog/policy/catalog-updated-before-behavior-changes`, point 2). Not `requires`: the tools are regenerated only when the cause was the rule |
| `pt:capability/catalog-error-correction` | precedes | `pt:capability/live-product-maintenance` | Stage 4 before stage 5; code follows the catalog (same policy); the Product engineer contributes "Correction of product behaviour built on the wrong entry" |
| `pt:capability/catalog-error-correction` | triggers | `pt:capability/support-request-handling` | Support request handling tells the customers given a wrong answer (steward survey, Product Ontology 13); outside this journey, listed because the graph holds it |
| `pt:capability/catalog-error-correction` | triggers | `pt:capability/scope-change-initiation` | A rule needing remodeling goes in as a scope change (Product Ontology 13; guarantee 7) |

Outside this journey, Catalog version history establishes "since when" (precondition 4); that edge belongs to `pt:journey/catalog-error-correction` and is not reported here.

Decided 10 December 2026 (open register 2, pt2-006; basis FINAL-SET pt-007 and `tech:catalog/contract/ontology-rule-correction-method`), in `pt:journey/catalog-error-correction`: `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction`, both at stage 5, "Correction of the entry"; the method is optional coaching during the correction (guarantee 8). The edge is held in the Technical graph only (The Board's confirmations of 10 December 2026, point 11).

## Links

- Capability entry: [`../capabilities/catalog-error-correction.md`](../capabilities/catalog-error-correction.md)
- Specification: [`../specifications/catalog-error-correction.feature`](../specifications/catalog-error-correction.feature)
- Rules: [`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md), [`domain-agents-propose-stewards-decide`](../policies/domain-agents-propose-stewards-decide.md), [`team-owns-and-oversees-its-own-ai-agent`](../policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: steward survey, Product Ontology 1 (the Catalog steward approves under the team's decision rights), 12 and 13 (`ontologies/product-team/domain-models/decisions-steward-survey.md`); Product Evolution 16 (a version is in force from release, so "since when" in the notice is the release that carried the wrong version: `pt:catalog/contract/catalog-version-history`, guarantee 7). Product Ontology 13 also settles that Support request handling tells customers given a wrong answer (guarantee 6) and that the notice crosses on "grounded answers".
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-support-grounded-answers`](catalog-stewardship-change-control-to-customer-support-grounded-answers.md) and [`catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge`](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) carry the published language; the grounded-answers contract exposes the correction notice; the approved-knowledge contract does not (open question 2). No event is emitted here. The correction method and the event `tech:event/ontology-rule-correction-method/method-version-approved` come in on [`ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method`](../../../technical/knowledge-catalog/contracts/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method.md) (owned by the Technical Team; tech3-036).

## Open questions

1. When a catalog error is reported to Enterprise risk (gap on stage 8 of `pt:journey/catalog-error-correction`).
2. Whether the notice also crosses to Customer onboarding & education and Marketing is not recorded.
3. No context-map row carries a suspected error in from SRE, Incident response or Customer support, or the notice out to SRE or Product engineering.
4. Whether the evidence that an entry is wrong (an agent's action trail, a customer's question) holds personal data, and where it is kept.
5. In `pt:journey/ai-agent-misbehaviour`, who settles that the cause is the rule rather than the tool exposure or the model.
6. Guarantee 5's part on the agent rests on the Production AI agent oversight contract; no AI standard is written.
7. No legal point is stated. Whether US federal or state law (states not listed) or Canadian law requires correcting or disclosing a wrong rule a product or AI agent applied has no source in the RAG.
