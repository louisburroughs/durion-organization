---
id: pt:catalog/contract/lead-generation
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/lead-generation
graph_nodes: [pt:capability/lead-generation]
sources:
  - pt:catalog/capability/lead-generation
  - pt:catalog/specification/lead-generation
  - pt:catalog/contract/opportunity-management
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Lead generation: capability contract

Promises Sales & customer contracts that a prospect's interest shown through marketing reaches it as a lead, and promises the team that a lead qualifies nothing and commits nobody. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The prospect's interest | That a prospect has shown interest, and in what | External party: prospects (context map, section 3: "interest, leads") | yes where the prospect is a person or a contact person is named; held in Marketing | always |
| *Proposed.* Where the interest came from | The campaign or channel | Marketing | no | Open (entry, open question 3) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The lead | A prospect whose interest has been captured (Product Team glossary, "Lead") | Sales & customer contracts (context map: "leads") | yes, as above |
| *Proposed.* The leads handed over, for review | Which leads were captured and handed over | Product marketer | yes, as above |

## Preconditions

1. A prospect has shown interest through marketing (entry, "Starts when"; scenario "A prospect's interest becomes a lead handed to sales").

## Guarantees

1. Captured interest is recorded as a lead and the lead is handed to Sales & customer contracts ("A prospect's interest becomes a lead handed to sales").
2. A lead is not a qualified sales opportunity: this capability qualifies nothing, agrees no terms and binds nobody ("A lead is not a qualified sales opportunity"; `pt:catalog/contract/opportunity-management`).
3. *Proposed.* The Product marketer reviews lead quality after the hand-over; the hand-over does not wait for the review ("Lead quality is reviewed afterwards"; rests on the candidate mode).

## Error behaviour

`pt.undecided.prospect-data-safeguards` exists; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A lead is to be recorded and no prospect has shown interest | `pt.not-ready.no-prospect-interest-to-capture` | No lead is recorded | Waits for interest |
| *Proposed.* A lead is looked for and none is recorded | `pt.not-found.lead-not-found` | Nothing is returned | Checks whether the interest was captured |
| A lead is to be treated as a qualified opportunity, or this capability is asked to qualify or to agree anything with the prospect | `pt.not-permitted.lead-generation-qualifies-nothing` | Nothing is qualified or agreed (guarantee 2) | Takes the lead to Opportunity management |
| *Proposed.* A lead is to be scored, or held back on a score, and no scoring rule is recorded | `pt.undecided.lead-scoring-rules` | No score is given; the lead is handed over | Stops and raises the open question (entry, open questions 1 and 5) |
| *Proposed.* It must be known what may be kept about a prospect or how it may be contacted | `pt.undecided.prospect-data-safeguards` | Nothing is assumed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Interest arrives by a referral or a self-service sign-up, not through marketing | `pt.undecided.lead-from-outside-marketing` | Nothing is assumed about where it is captured | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- No catalog rule governs this capability yet. Guarantee 1 rests on the context-map rows; guarantee 2 on the Opportunity management contract; guarantee 3 on the graph's mode (candidate).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Opportunity management (`pt:capability/opportunity-management`) | requires | Lead generation | A lead is qualified only once it has been handed to Sales & customer contracts (that contract's `pt.not-ready.lead-not-handed-over`) |

## Links

- Capability entry: [`../capabilities/lead-generation.md`](../capabilities/lead-generation.md)
- Specification: [`../specifications/lead-generation.feature`](../specifications/lead-generation.feature)
- Rules: none written
- Decisions: none
- Cross-domain contracts it relies on: none. Marketing and Sales & customer contracts are in one domain and may share a model.

## Open questions

1. Scoring and what makes interest a lead (entry, open questions 1 and 5).
2. Prospect data and contact rules; no law is stated (entry, open question 2).
3. Referral and self-service sign-up as sources of leads (entry, open question 3).
4. What the review afterwards tests (entry, open question 4).
