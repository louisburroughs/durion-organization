---
id: pt:catalog/contract/opportunity-management
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/opportunity-management
graph_nodes: [pt:capability/opportunity-management]
sources:
  - pt:catalog/capability/opportunity-management
  - pt:catalog/specification/opportunity-management
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-134, confirmed by The Board on 10 December 2026)
---

# Opportunity management: capability contract

Promises the Product Team that every lead handed to sales is either qualified or not by a person's decision, that every opportunity ends with a recorded outcome, and that an opportunity which reaches the contract stage becomes a contract request with its deal facts. Promises everyone else that an opportunity agrees no terms and binds nobody. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The lead | That a prospect has shown interest, and in what | Marketing (context map: "leads"); held in Sales & customer contracts. *Proposed:* Open: other origins (entry, open question 3) | yes: a lead can name a contact person at the prospect | always |
| The qualification decision | Whether the lead is worth pursuing as an opportunity | Account executive | no | always |
| The outcome | Won or lost | Account executive | no | to close the opportunity |
| The deal facts | What the contract is for, with whom, and the commercial terms the team wants (Business Support glossary, "Deal facts") | Account executive; held in Sales & customer contracts | *Proposed:* Open: yes where the customer or a named signatory is a person | when a contract is asked for |
| A blocked trade-screening result | That Compliance has blocked the prospect | Sales & customer contracts (Customer screening referral) | no | when one is returned |
| The team's consensus to pursue an expansion that commits capacity | That the team agreed to pursue it | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | no | when an expansion opportunity commits capacity (steward survey, Go-to-Market 15) |
| That the contract is signed and the subscription changed | The end of an expansion opportunity | Contract signature routing; Subscription order handling (same domain) | no | to close an expansion opportunity as won |
| That the customer contract is signed and recorded in the customer contract register | The end of a new-customer opportunity: signed within the delegated limit through Contract signature routing, or above it by the Management Team, and entered in the register | Customer contract register (same domain) | no | to close a new-customer opportunity as won (second open register, Q-134) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The qualified opportunity | That a lead is being worked as a sales opportunity | Sales & customer contracts (held there) | yes, as the lead |
| The recorded outcome | Won or lost. Won means the customer contract is signed and recorded in the register (guarantees 6 and 7) | Sales & customer contracts (held there) | no |
| The contract request and the deal facts | As the cross-domain contract's "Required" row states them | Contract support (Business Support Team; context-map row "contract drafts for deals") | *Proposed:* Open, as the deal facts |

## Preconditions

1. A lead has been handed to Sales & customer contracts (context map, section 1, Marketing to Sales & customer contracts, "leads"; scenario "A lead from Marketing is qualified as a sales opportunity").
2. For an outcome or a contract request: the lead has been qualified as an opportunity (scenarios "Every opportunity ends with a recorded outcome" and "An opportunity that reaches the contract stage becomes a contract request").

## Guarantees

1. A lead is recorded as a qualified opportunity only on the Account executive's decision ("A lead from Marketing is qualified as a sales opportunity").
2. Every qualified opportunity that is closed has a recorded outcome, won or lost ("Every opportunity ends with a recorded outcome").
3. When the Account executive asks for a contract for the deal, the contract request and the deal facts are handed to Contract support, and the deal and its commercial terms remain the team's ("An opportunity that reaches the contract stage becomes a contract request").
4. It agrees no commercial terms and signs nothing: an opportunity, whatever its outcome, binds nobody ("An opportunity binds nobody"; Business Support policy, points 1 to 3).
5. An opportunity whose prospect has a blocked trade-screening result is closed, and is not worked further; a pending match does not stop it ("A blocked screening result closes the opportunity"; steward survey, Go-to-Market 2).
6. An expansion opportunity ends when the contract is signed and the subscription changed, or when it fails; one that commits capacity is pursued only once the team has reached consensus to pursue it ("An expansion opportunity ends on signature and change"; "An expansion that commits capacity needs the team's consensus"; Go-to-Market 15).
7. A new-customer opportunity is recorded as won only when the customer contract is signed (within the delegated limit through Contract signature routing, or above it by the Management Team) and recorded in the customer contract register; agreed terms alone do not make it won, and an active subscription is not needed for it ("A new-customer opportunity is won at signature"; second open register, Q-134; Go-to-Market 3).

## Error behaviour

All codes below with the prefix `pt` are new with this contract, except `pt.not-found.customer-contract-not-in-register`, which exists (Customer contract register) and replaces `pt.undecided.opportunity-won-not-defined` here (second open register, Q-134). `pt.declined.prospect-blocked-by-screening` and `pt.not-ready.capacity-commitment-not-agreed` are new with the steward-survey decisions and are defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The opportunity is to be worked further and Compliance has returned a blocked result for the prospect | `pt.declined.prospect-blocked-by-screening` | The opportunity is closed (guarantee 5) | Nothing further; the result binds |
| An expansion opportunity that commits capacity is to be pursued and the team has not reached consensus to pursue it | `pt.not-ready.capacity-commitment-not-agreed` | It is not worked further (guarantee 6) | Takes it to the team's consensus |
| Qualification is asked for and no lead has been handed over | `pt.not-ready.lead-not-handed-over` | Nothing is recorded as an opportunity | Has the lead handed over (Lead generation, Marketing) |
| An outcome or a contract request is asked for and the lead has not been qualified | `pt.not-ready.opportunity-not-qualified` | No outcome is recorded and nothing is handed to Contract support | Has the Account executive decide the qualification |
| *Proposed.* An opportunity is looked for and none is recorded | `pt.not-found.opportunity-not-found` | Nothing is returned | Checks whether the lead was handed over and qualified |
| Opportunity management is asked to agree terms with the customer, or to treat a won opportunity as a signed contract | `pt.not-permitted.opportunity-agrees-and-signs-nothing` | Nobody is bound (guarantee 4) | Takes the terms to Customer terms negotiation and the final contract to Contract signature routing |
| *Proposed.* A lead is to be qualified, or a self-service opportunity closed, by an AI agent alone, and no rule says within what limits | `pt.undecided.opportunity-qualification-rules` | Nothing is qualified or closed without the Account executive | Stops and raises the open question (entry, open question 2) |
| A new-customer opportunity is to be recorded as won and the register holds no entry for the signed customer contract | `pt.not-found.customer-contract-not-in-register` | It is not recorded as won (guarantee 7) | Has the signed contract entered in the register (Customer contract register), then closes it as won |
| *Proposed.* It must be known what may be kept about a prospect or its contact person, or how a prospect may be contacted | `pt.undecided.prospect-data-safeguards` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The prospect withdraws | `pt.withdrawn.prospect-withdrew` | Open: whether the opportunity is then lost | Open |
| *Proposed.* The deal facts are not given clearly enough for a draft | `bss.not-ready.contract-deal-facts-not-given` (Business Support Team; existing) | Nothing is drafted | Gives the deal facts, then asks again |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 4 and the not-permitted error.
- Guarantee 1 rests on the decided scenario "A lead from Marketing is qualified as a sales opportunity", not on a catalog rule.
- Steward survey, Go-to-Market 2 (Product Team decisions): guarantee 5. Not yet a catalog rule.
- Second open register, Q-134 (round-2 consent, confirmed by The Board on 10 December 2026): guarantee 7. Not yet a catalog rule.

## Related capabilities

Edges to capabilities of `bss:journey/contract-request-to-signature`, and the edge that guarantee 6 states.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Opportunity management | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | Only for an expansion opportunity that commits capacity: it is pursued only once the team has reached consensus (guarantee 6; steward survey, Go-to-Market 15) |
| Opportunity management | precedes | Contract drafting (`bss:capability/contract-drafting`) | Stage 1 before stage 4. Not `requires`: drafting is also asked for by Procurement and for purchases. The contract request for a deal goes straight to Contract support (bss3-047); this edge carries the hand-off on its own (fourth open register, pt4-046) |
| Opportunity management | precedes | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | Stage 1 before stage 5. Not `requires`: a renewal or expansion is negotiated with no new opportunity |

## Links

- Capability entry: [`../capabilities/opportunity-management.md`](../capabilities/opportunity-management.md)
- Specification: [`../specifications/opportunity-management.feature`](../specifications/opportunity-management.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: `ontologies/product-team/domain-models/decisions-steward-survey.md` (Go-to-Market 2, 3 and 15); `ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md` (Q-134); third open register bss3-047; fourth open register pt4-046
- Cross-domain contracts it relies on: [`contract-support-to-sales-customer-contracts-contract-drafts-for-deals`](../../../business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md) (Business Support Team owns it).

## Open questions

1. Settled (second open register, Q-134): a new-customer opportunity is won when the customer contract is signed and recorded in the register (guarantee 7).
2. The rules for AI qualification and self-service opportunities (entry, open question 2). The secondary mode (AI-autonomous) has no scenario.
3. Settled (third open register bss3-047, consent of `bss-legal`, `bss-service-management` and `pt-go-to-market`, 10 December 2026): a contract request for a deal goes straight to Contract support on the drawn row "contract drafts for deals", where `contract-drafting.yaml` consumes it; it does not go through Service request intake, and `service-request-intake.yaml` does not consume the event. Settled (fourth open register, pt4-046, consent of `bss-legal`, `bss-service-management` and `pt-go-to-market`, 11 December 2026): the `triggers` edge to Service request intake is removed; the `precedes` edge to Contract drafting stays, and so does `outside-service-contracting` `triggers` Service request intake (bss3-047 covers deal requests only).
4. No row carries the won opportunity to the contract register or the lost one anywhere; both sit in Sales & customer contracts, which needs none.
5. Personal data of prospects (entry, open question 4).
