---
id: pt:catalog/contract/customer-need-synthesis
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-need-synthesis
graph_nodes: [pt:capability/customer-need-synthesis]
sources:
  - pt:catalog/capability/customer-need-synthesis
  - pt:catalog/specification/customer-need-synthesis
  - pt:catalog/contract/feedback-collection-and-consolidation
  - pt:catalog/contract/customer-discovery-research
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Customer need synthesis: capability contract

Promises Product roadmap & improvement that every stated need it receives was drafted from the team's consolidated feedback or discovery findings and confirmed by the Customer insight steward, and promises the team that a stated need informs the roadmap and never orders or decides it. Written for `pt:journey/roadmap-cycle`, stage 2; the capability's other journeys were read for inputs. It states no law. The grouping of inputs and outputs and the name "drafted need" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The body of feedback | Customer problems raised, each held once with its sources | Customer feedback & discovery (Feedback collection and consolidation, same subdomain) | *Proposed:* Open: whether it may name a person (that contract, open question 3) | always, unless discovery findings are the ground |
| Discovery findings | What customer discovery research found on a customer problem | Customer feedback & discovery (Customer discovery research, same subdomain; *Researching customer problems*, stage 4) | *Proposed:* Open: *Proposed* in that entry, findings name no person | when research has been done |
| The confirmation of a drafted need | Confirmed or declined | Customer insight steward | no | before a need is stated |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted need | A customer need drafted from the feedback or findings, with what it rests on; not yet a stated need | Customer insight steward | *Proposed:* Open (open question 2) |
| The stated need | A confirmed customer need for the roadmap to act on | Product roadmap & improvement; Roadmap steward (row "feedback & needs"; [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md)) | *Proposed:* Open, as above |
| The stated need, for the customer experience | The same fact | Customer success & accounts (Customer experience design; *Designing the customer experience*, stage 1; same domain) | *Proposed:* Open, as above |

## Preconditions

1. To draft a need: the body of feedback or discovery findings hold something on the customer problem (scenarios "Needs drafted from consolidated feedback reach the roadmap once confirmed" and "Discovery findings are stated as needs here"; made true by `pt:capability/feedback-collection-and-consolidation` or `pt:capability/customer-discovery-research`).
2. *Proposed.* Before a drafted need is a stated need or reaches Product roadmap & improvement: the Customer insight steward has confirmed it (scenario "A drafted need does not reach the roadmap until a person has confirmed it"; graph mode reason).

## Guarantees

1. Every stated need was drafted from the body of feedback or from discovery findings and confirmed by the Customer insight steward ("Needs drafted from consolidated feedback reach the roadmap once confirmed"; "Discovery findings are stated as needs here").
2. *Proposed.* A drafted need that has not been confirmed is never given as a stated need and does not reach Product roadmap & improvement ("A drafted need does not reach the roadmap until a person has confirmed it"; rests on the candidate mode).
3. A declined draft is not a stated need, and *Proposed:* the feedback it was drafted from stays in the body of feedback ("A drafted need the Customer insight steward declines is not stated").
4. A confirmed stated need is available to Product roadmap & improvement for the Roadmap steward to take in (first scenario; context-map row "feedback & needs").
5. A stated need never orders the roadmap or stands as the team's decision; the roadmap is the team's consensus ("A stated need informs the roadmap and decides nothing"; `pt:catalog/invariant/consensus-not-voting`; role description).

It promises nothing about what a stated need must contain, whether it may name a person, or what follows a disagreement on it (open questions 1 to 3).

## Error behaviour

`pt.not-ready.drafted-need-not-confirmed`, `pt.declined.drafted-need-not-accepted`, `pt.not-found.stated-need-not-found` and `pt.undecided.stated-need-content` are new with this contract and are proposed in the notes. `pt.not-found.consolidated-feedback-not-found`, `pt.undecided.customer-feedback-personal-data` (both proposed in the notes of the run for *Off-boarding a customer*), `pt.declined.analysis-findings-are-not-a-decision` and `pt.undecided.new-product-scope-boundary` exist. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A need is to be drafted and nothing is held on the problem in the body of feedback or the findings | `pt.not-found.consolidated-feedback-not-found` | No need is drafted | Has the feedback consolidated or the research done |
| *Proposed.* A drafted need is to reach the roadmap and the Customer insight steward has not confirmed it | `pt.not-ready.drafted-need-not-confirmed` | It is not a stated need and does not cross (guarantee 2) | Has the Customer insight steward confirm or decline it |
| The Customer insight steward declines a drafted need | `pt.declined.drafted-need-not-accepted` | It is not a stated need; *Proposed:* the feedback stays (guarantee 3) | Drafts again from the feedback, or leaves it |
| *Proposed.* A stated need is looked for and none is held | `pt.not-found.stated-need-not-found` | Nothing is returned as a need | Checks the body of feedback, or has a need drafted |
| A stated need is asked to order the roadmap or stand as a decision | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is decided (guarantee 5) | Takes it to Roadmap prioritization and the team's consensus |
| *Proposed.* It must be said what a stated need contains, or the stewards disagree on whether it is stated rightly | `pt.undecided.stated-need-content` | Nothing is stated on an assumed rule | Stops and raises the open question (open questions 1 and 3) |
| *Proposed.* It must be known whether a stated need may name a customer or a person | `pt.undecided.customer-feedback-personal-data` | No need naming a person is stated | Stops and raises the open question (open question 2) |
| *Proposed.* It cannot be said whether a need lies within the product's existing scope | `pt.undecided.new-product-scope-boundary` | Open: where the line falls is not defined | Stops and raises the open question (open question 4) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 5.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the personal-data row; no requirement is published to Customer feedback & discovery.
- Precondition 2 and guarantee 2 rest on the graph's candidate mode and its reason; no catalog rule states them.

## Related capabilities

Edges within `pt:journey/roadmap-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer need synthesis | requires | Feedback collection and consolidation (`pt:capability/feedback-collection-and-consolidation`) | Precondition 1 holds only because that capability produced the body of feedback (both stage 2; graph description, "Turning consolidated feedback into stated customer needs") |
| Customer need synthesis | precedes | Roadmap prioritization (`pt:capability/roadmap-prioritization`) | Stage 2 before stage 6; stated needs are an input of that contract. Not `requires`: whether they must be present is open there (its open question 4) |

## Links

- Capability entry: [`../capabilities/customer-need-synthesis.md`](../capabilities/customer-need-synthesis.md)
- Specification: [`../specifications/customer-need-synthesis.feature`](../specifications/customer-need-synthesis.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md) (written in the run for *Off-boarding a customer*; this capability is its main source of "needs").

## Open questions

1. What a stated need must contain.
2. Whether a stated need may name a customer or a person; no privacy requirement is published to the subdomain, and no law is stated (US federal and state law, states not listed; Canada federal and provincial; no source in the RAG).
3. What follows when the Customer insight steward and the Roadmap steward disagree on a need, and whether the Roadmap steward's intake is a check or a receipt.
4. What happens to a need beyond the product's existing scope; no row runs from Customer feedback & discovery to New product & ontology proposals.
5. How a stated need is revised or withdrawn, and how long stated needs are kept.
