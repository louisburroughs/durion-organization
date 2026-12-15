---
id: pt:catalog/capability/sales-channel-selection
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/sales-channel-selection]
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; What the team decides; Decisions from review, sales partners)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md (Choosing and reviewing sales channels)
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/channel-performance-analysis
  - pt:catalog/contract/channel-performance-analysis
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/capability/campaign-management
---

# Sales channel selection

Chooses and reviews the channels through which the product is sold, such as direct sales and self-service sign-up. (Graph description; candidate capability, `props.basis: proposal`.) The capability proposes; the channels are the team's only once the team has agreed them by consensus (`pt:journey/sales-channel-review`, stage 3).

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team: "Winning customers and agreeing terms" (domain map). (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Marketing ("alignment of marketing channels and campaigns with the sales channels") and to Business analytics ("source of channel performance findings"), both in the same domain, which shares one model (context map, section 2, Go-to-Market: shared kernel). The team's agreement sits in Consensus decisions & escalation, in the Management domain (journey, stage 3).

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: Product marketer (`pt:role/product-marketer`), "alignment of marketing channels with the sales channels"; Business analyst (`pt:role/business-analyst`), "channel performance findings".
- At the team's agreement (stage 3), the journey names the Consensus facilitator (`pt:role/consensus-facilitator`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Choosing channels is an infrequent strategic decision for the team; AI supplies channel performance evidence and options."

Deciding the marketing approach and product pricing within limits is delegated to the team (domain map, "What the team decides, and what is reserved"); no source reserves the choice of sales channels outside the team, and the journey has the team agree them by consensus.

*Proposed* (shape only): the draft is called the **channel proposal**; once agreed, the result is called **the team's sales channels**.

## Starts when

One of the journey's triggers (`pt:journey/sales-channel-review`, candidate): a new product, a channel review in the planning cycle, or channel findings that call for a change. Stage 2, "Selection of channels", follows stage 1, "Analysis of channel performance".

## Ends when

The team has reached consensus on a channel proposal and it stands as the team's sales channels, which Marketing can align to (journey outcome and stage 4); or the team has not reached consensus and the proposal stays a proposal.

## Exceptions

Settled by recorded text:

- **No consensus.** The proposal stays a proposal and there are no newly agreed channels; no vote or tie-breaker settles them ([Consensus, never voting](../invariants/consensus-not-voting.md)).
- **Consensus is a precondition.** Sales channels bind the team, so the team's consensus is a precondition of the channels standing (a `requires` edge to Consensus decision-making), not only the stage that follows (steward survey, Management 6).
- **Sales partners.** Resellers, referral partners and marketplaces are out of scope for now (domain map, Decisions from review, "Who owns sales partners ...?"); channel selection is limited to direct and self-service channels until that changes (journey gap, stage 2).
- **Findings taken as the choice.** Channel findings are evidence and choose no channel ([Channel performance analysis contract](../contracts/channel-performance-analysis.md), guarantee 4).
- **A new product.** With no channel history, the proposal rests on the market evidence and baselines recorded at stage 1 (steward survey, Go-to-Market 8).
- **Existing customers on a changed or dropped channel** keep their terms until renewal; they are told and moved at renewal from Customer success & accounts, and the subscription change is made in Pricing & subscriptions (Go-to-Market 14).

Resting on the graph's mode (candidate):

- Options AI supplies are not a proposal until the Account executive has chosen what goes in it, and not the team's channels until the team has agreed them.

Not settled; each is an open question:

- What counts as a sales channel beyond the two examples, and how often the review runs.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- Product Team domain map, Decisions from review, "Who owns sales partners (resellers, referral partners, marketplaces)?": out of scope for now. Recorded; no catalog entry.
- No law is stated (open question 7).

## Used by

- `pt:journey/sales-channel-review` (*Choosing and reviewing sales channels*), stage 2, "Selection of channels".

## Specification

[`../specifications/sales-channel-selection.feature`](../specifications/sales-channel-selection.feature)

## Contract

[`../contracts/sales-channel-selection.md`](../contracts/sales-channel-selection.md) (draft)

## Open questions

1. **What a sales channel is.** The graph names direct sales and self-service sign-up as examples and the journey limits selection to direct and self-service channels; whether any other kind exists, and how a channel is described, is not recorded.
2. **How often channels are reviewed.** The journey says "periodically" and "a channel review in the planning cycle"; no period is recorded.
3. **A new product with no findings.** Settled (Go-to-Market 8): market evidence and baselines from stage 1.
4. **Existing customers on a dropped channel.** Settled (Go-to-Market 14): they keep their terms until renewal. The notice goes to Customer success & accounts on the context-map row "Notice of a channel change for existing customers" (Go-to-Market 14).
5. **How the proposal reaches the team's consensus.** It crosses from Go-to-Market to the Management domain (Consensus decisions & escalation); the consensus contract takes "the matter to decide" from any of the team's domains, but no context-map row carries a Go-to-Market matter there.
6. **Whether the agreed channels must go to Pricing & subscriptions** (self-service sign-up runs on the plans and the billing service there) and whether they are entered in the team decision record. Not recorded.
7. **Law.** Whether any US federal or state rule, or Canadian rule, binds the choice of a channel (for example selling by online self-service sign-up) is not in the RAG; no law is stated.
