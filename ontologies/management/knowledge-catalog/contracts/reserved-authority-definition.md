---
id: mgmt:catalog/contract/reserved-authority-definition
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/reserved-authority-definition
graph_nodes: [mgmt:capability/reserved-authority-definition]
sources:
  - mgmt:catalog/capability/reserved-authority-definition
  - mgmt:catalog/specification/reserved-authority-definition
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 19)
---

# Reserved authority definition: capability contract

Promises every team one definition in force of which decisions are reserved to the Management Team and which are delegated, changed only by agreement; promises a Product Team that a decision not named as reserved is its own to decide by consensus; and promises that the definition itself takes no reserved decision and approves none of a team's. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A change need | That the definition is due for review, a law has changed, a gap was exposed or a team asks for a change | Governance (journey stage 1); a team, as a request | no | when a change starts |
| A proposed definition, or a change to it | A draft; never the definition | Governance rules steward (`mgmt:role/governance-rules-steward`) | no | when the definition is set or changed |
| The agreement of the definition or the change | That the Management Team agreed it by consensus | Management Team (Consensus decisions & escalation) | no | before a change goes to the board |
| The board's approval of the definition or the change | That the board approved it (Strategy & Governance 1) | Board member (`mgmt:role/board-member`) | no | before a change is in force |
| A matter a team asks about | The kind of decision; never its content | *Proposed:* A team's Consensus decisions & escalation, as a question. Open: no context-map row | no | when a team asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The definition in force | Which decisions are reserved and which are delegated | Strategy (context-map row "Decision rights, approvals"); *Proposed:* each team's Consensus decisions & escalation: Open, no row | no |
| Whether a matter is reserved or delegated | An answer from the definition in force | The team that asked | no |
| The agreed definition, for documentation | The text to document and publish | Operating procedure documentation (Governance) | no |

## Preconditions

1. For a change to be in force: the Management Team has agreed it by consensus and the board has approved it ("A drafted change to the definition is not in force until it is agreed"; Strategy & Governance 1).
2. For a matter to be answered: a definition is in force ("A decision named as reserved is the Management Team's"). *Proposed:* Open: which recorded list is the definition (entry, open question 2).

## Guarantees

1. A decision the definition in force names as reserved is answered as reserved, and the team makes no decision on it ("A decision named as reserved is the Management Team's").
2. A decision not named as reserved is answered to a Product Team as the team's to decide by consensus, and the definition asks for no approval of it ("A decision not named as reserved is the Product Team's to decide by consensus"; Product Team context map, design rule 4).
3. A draft is never used as the definition ("A drafted change to the definition is not in force until it is agreed").
4. The definition takes no reserved decision; each is decided where it sits ("The definition takes no reserved decision").
5. The definition leaves the executive decision list as it is: the named authority of the CEO and the CTO is recorded beside it (entry, description).
6. A question about who may change the business model is answered: it is decided in Strategy by Management Team consensus, and is not reserved to the board ("The business model is decided by Management Team consensus"; Strategy & Governance 1 and 2).
7. Inside a team other than a Product Team, a role holder's approval suffices for routine internal work; what the team reports or commits outward needs the team's consensus, recorded in its decision record (Strategy & Governance other 19).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-permitted.matter-reserved-outside-team` exists; the others are new with this contract. Strategy & Governance other 19 settled how a team other than a Product Team is answered for a matter the definition does not name, so `mgmt.undecided.unnamed-matter-outside-product-team` is no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A team sets out to decide a matter the definition names as reserved | `mgmt.not-permitted.matter-reserved-outside-team` | The team makes no decision on it (guarantee 1) | Takes the matter to where the reserved decision sits |
| *Proposed.* The definition is asked for and no single definition is in force | `mgmt.not-found.reserved-authority-definition-not-in-force` | No draft is given in its place (guarantee 3) | Stops and raises the open question (entry, open question 2) |
| A drafted change is to be put in force and the Management Team has not agreed it, or the board has not approved it | `mgmt.not-ready.reserved-authority-change-not-agreed` | The definition in force stands | Takes the draft to agreement, then to the board |

## Rules enforced

- Product Team context map, design rule 4 (not a catalog entry): guarantees 1 and 2.
- `mgmt:catalog/invariant/only-management-ends-employment`, `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`, `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`, `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: the reserved decisions the definition names (guarantees 1 and 4); each is enforced by its own capability.
- Guarantee 3 and precondition 1 rest on decided scenarios and Strategy & Governance 1.
- No external constraint is enforced: what law reserves to the board or shareholders is not in the RAG.

## Related capabilities

Edges inside `mgmt:journey/operating-rule-revision`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Reserved authority definition | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The revised rule is drafted (stage 2) before the decision on the revision (stage 4) |
| Operating procedure documentation (`mgmt:capability/operating-procedure-documentation`) | requires | Reserved authority definition | A rule is documented and published only once its decided text exists (that contract's precondition 1) |

## Links

- Capability entry: [`../capabilities/reserved-authority-definition.md`](../capabilities/reserved-authority-definition.md)
- Specification: [`../specifications/reserved-authority-definition.feature`](../specifications/reserved-authority-definition.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/venture-authorization-reserved-to-the-management-team.md`](../policies/venture-authorization-reserved-to-the-management-team.md), [`../policies/product-succession-and-retirement-reserved-to-the-management-team.md`](../policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`../policies/ip-assignment-reserved-to-the-management-team.md`](../policies/ip-assignment-reserved-to-the-management-team.md), [`../policies/contracts-above-delegated-limits-signed-in-governance.md`](../policies/contracts-above-delegated-limits-signed-in-governance.md)
- Decisions: Management domain map, Scope ("reserved authority; it is not a line-management layer") and Governance row; Product Team context map, design rule 4.
- Cross-domain contracts it relies on: none. The row "Decision rights, approvals" (Governance to Strategy) is inside one domain; no row carries the definition to a team.

## Open questions

1. Which recorded list is the definition (entry, open question 2). Precondition 2 cannot be met until it is answered. Who agrees it is settled (Strategy & Governance 1).
2. No context-map row carries the definition, or a team's question about a matter, between Governance and a team's Consensus decisions & escalation (entry, open question 5).
3. Guarantee 2 is written for a Product Team only; guarantee 7 answers for the other teams (Strategy & Governance other 19; entry, open question 4).
