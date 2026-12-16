---
id: pt:catalog/contract/sales-channel-selection
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/sales-channel-selection
graph_nodes: [pt:capability/sales-channel-selection]
sources:
  - pt:catalog/capability/sales-channel-selection
  - pt:catalog/specification/sales-channel-selection
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/channel-performance-analysis
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/capability/campaign-management
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
---

# Sales channel selection: capability contract

Promises the team, and Marketing, which aligns to the result, that the product's sales channels stand only when the team has agreed them by consensus; that channel findings and options supplied by AI enter a proposal only as the Account executive chooses them; and that no sales-partner channel is selected while sales partners are out of scope. It sits in **Sales & customer contracts** (Product Team, Go-to-Market). Written for `pt:journey/sales-channel-review`, stage 2. The grouping of inputs and outputs, and the terms "channel proposal" and "the team's sales channels", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Channel findings | How each sales and marketing channel performs | Business analytics (`pt:capability/channel-performance-analysis`; same domain; graph edge "source of channel performance findings") | *Proposed:* Open: about channels, not a named person, until decided (Channel performance analysis contract, Outputs) | when recorded; for a new product with no history, the market evidence and baselines recorded at stage 1 (steward survey, Go-to-Market 8) |
| *Proposed.* Channel options | Options for channels, supplied by AI | Open: AI working for the Account executive (graph, mode reason) | no | when used |
| Marketing's view of the channels | How marketing channels and campaigns would align with the proposed sales channels | Product marketer, Marketing (graph; same domain) | no | *Proposed:* Open: whether it is a condition is not recorded |
| The team's consensus decision on the proposal | That the team agreed the proposal, or did not | Consensus decisions & escalation (`pt:capability/consensus-decision-making`; journey, stage 3) | no | before the channels stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The channel proposal | The proposed sales channels, marked as a proposal | The team, through Consensus decisions & escalation (journey, stage 3). *Proposed:* Open: no context-map row carries it (open question 5) | no |
| The team's sales channels | The sales channels the team agreed | Marketing (`pt:capability/campaign-management`, journey stage 4; same domain, which takes them as an input, Go-to-Market 14); held in Sales & customer contracts | no |
| Notice of a channel change for existing customers | Which channel changed, and that existing customers keep their terms until renewal | Customer success & accounts (tells and moves them at renewal) and Pricing & subscriptions (makes the subscription change) (Go-to-Market 14). *Proposed:* Open: no context-map row to Customer success & accounts | no |

## Preconditions

1. Before a proposal is put to the team: a channel proposal has been recorded (scenario "Sales channels are proposed for the team to agree").
2. Before the channels stand as the team's, or Marketing aligns to them: the team has reached consensus on the proposal (scenario "The sales channels become the team's only by consensus"; made true by `pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`).

## Guarantees

1. A recorded proposal states the proposed sales channels and is marked as a proposal the team has not agreed ("Sales channels are proposed for the team to agree"; graph description).
2. Channels stand as the team's sales channels, and Marketing can align to them, only once the team has reached consensus on them ("The sales channels become the team's only by consensus"; journey, stages 3 and 4, and outcome).
3. Without consensus the proposal stays a proposal; no vote or tie-breaker makes it the team's sales channels ("Without consensus there are no newly agreed sales channels").
4. *Proposed.* Channel findings and options supplied by AI enter the proposal only as the Account executive chooses them, and none is a sales channel of the team until the team has agreed it ("Findings and options from AI are not the choice of channels"; graph, mode reason, candidate; Channel performance analysis contract, guarantee 4).
5. *Proposed.* No reseller, referral partner or marketplace is put in a proposal while sales partners are out of scope ("A sales-partner channel is not selected while sales partners are out of scope"; domain map, Decisions from review; journey gap, stage 2).
6. When an agreed channel changes or is dropped, existing customers who bought through it keep their terms until renewal; the change is notified to Customer success & accounts, which tells them and moves them at renewal, and Pricing & subscriptions makes the subscription change ("Existing customers keep their terms until renewal when a channel changes"; Go-to-Market 14).

It promises nothing about what counts as a channel beyond direct and self-service, how often channels are reviewed, or whether the agreed channels are entered in the team decision record (open questions 1, 2 and 6).

## Error behaviour

Every code is defined in the team's `contracts/errors.md`; those marked *new* were added with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The proposal is to be put to the team and none has been recorded | `pt.not-ready.sales-channels-not-proposed` (*new*) | Nothing is put to the team | Propose the channels (precondition 1) |
| The channels are to be relied on as the team's, or Marketing is to align to them, and the team has not agreed them | `pt.not-ready.sales-channels-not-agreed` (*new*) | Nothing is given as the team's sales channels (guarantee 2) | Take the proposal to the team's consensus decision |
| The team did not reach consensus on the proposal | `pt.declined.consensus-not-reached` | The proposal stays a proposal (guarantee 3) | Keep working on it, ask Business Support for coaching and advice, or escalate as the consensus contract sets out |
| A vote or tie-breaker is proposed to settle the channels | `pt.declined.vote-or-tie-breaker` | Nothing is agreed (guarantee 3) | Return to seeking consensus |
| *Proposed.* Channel findings or options supplied by AI are to be taken as the team's channels | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is chosen (guarantee 4) | The Account executive chooses what goes in the proposal, and the team agrees it |
| *Proposed.* Sales channels are looked for and none are recorded | `pt.not-found.sales-channels-not-found` (*new*) | Nothing is returned | Propose the channels |
| *Proposed.* A reseller, referral partner or marketplace is put forward as a sales channel | `pt.undecided.sales-partner-channel-selection` (*new*) | No partner channel is put in a proposal (guarantee 5) | Stop and raise the open question (domain map: out of scope for now) |
| *Proposed.* A channel that is neither direct sales nor self-service sign-up is put forward | `pt.undecided.sales-channel-kinds-undefined` (*new*) | No such channel is put in a proposal on an assumed definition | Stop and raise the open question (open question 1) |
| An existing customer's terms are to be changed because a channel changed, before the customer's renewal | `pt.not-ready.change-before-renewal` (new with the steward-survey decisions) | The customer keeps the current terms until renewal (guarantee 6) | Leave the change to renewal, through Customer success & accounts |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantees 2 and 3, and the consensus and vote rows.
- Product Team domain map, Decisions from review, sales partners out of scope: guarantee 5 and the partner-channel row.
- Guarantee 4 rests on the graph's mode and mode reason (candidate) and on the Channel performance analysis contract, guarantee 4; not on a catalog rule of its own.

## Related capabilities

Edges within `pt:journey/sales-channel-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/channel-performance-analysis` | precedes | `pt:capability/sales-channel-selection` | Stage 1 before stage 2. Not `requires`: for a new product the proposal rests on market evidence and baselines instead (Go-to-Market 8) |
| `pt:capability/sales-channel-selection` | requires | `pt:capability/consensus-decision-making` | Precondition 2: the sales channels bind the team, so consensus is a precondition, not only the next stage (steward survey, Management 6). Replaces the `precedes` edge read from stage order; now in the graph |
| `pt:capability/sales-channel-selection` | precedes | `pt:capability/campaign-management` | Stage 2 before stage 4: marketing is aligned to the channels the team agreed. Not `requires`: campaign management starts on other occasions without a channel decision (Campaign management entry, Starts when) |

Not reported: `pt:capability/analytics-data-preparation` (it comes before channel performance analysis, which that contract already records as `requires`).

## Links

- Capability entry: [`../capabilities/sales-channel-selection.md`](../capabilities/sales-channel-selection.md)
- Specification: [`../specifications/sales-channel-selection.feature`](../specifications/sales-channel-selection.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Decisions from review, "Who owns sales partners (resellers, referral partners, marketplaces)?"; Product Team `decisions-steward-survey.md` (Go-to-Market 8 and 14; Management 6)
- Cross-domain contracts it relies on: none written. No context-map row carries the channel proposal from Go-to-Market to Consensus decisions & escalation (reported in the notes). The findings and the alignment of marketing stay inside the Go-to-Market domain.

## Open questions

1. What counts as a sales channel beyond direct sales and self-service sign-up, and how one is described.
2. How often channels are reviewed.
3. Settled (Go-to-Market 8): for a new product, the proposal rests on the market evidence and baselines recorded at stage 1.
4. Settled (Go-to-Market 14): existing customers keep their terms until renewal; Customer success & accounts tells and moves them. Still open: no context-map row carries the notice to Customer success & accounts. Needs agreement from `pt-customer-experience`.
5. How the proposal reaches Consensus decisions & escalation: no context-map row from Go-to-Market. Needs agreement from `pt-management`.
6. Whether the agreed channels go to Pricing & subscriptions (same domain) and are entered in the team decision record.
7. Whether any US federal or state rule, or Canadian rule, binds the choice of a channel; none is in the RAG.
