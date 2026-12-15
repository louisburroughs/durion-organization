---
id: bss:catalog/capability/external-coach-engagement
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/external-coach-engagement]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, bss:catalog/policy/procurement-advice-is-advisory, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 3)]
---

# External coach engagement

Brings in an outside coaching provider when a need exceeds in-house coaching, translating the provider's terms at the edge.

The capability is a proposal of the domain agent (graph, `basis: proposal`), not taken from the domain map.

## Where it sits

Team & individual coaching, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/self-management-coach`.
- Contributing: none recorded in the graph. In `bss:journey/capacity-shortfall-response`, stage 4, the journey names `bss:role/bss-work-coordinator` for the stage as a whole. The role of the capability that owns the service, here the Self-management coach, starts an outside engagement; the work coordinator only coordinates (steward survey, Service Management 2). Who holds each role is parked in the Management domain map's open questions.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **third-party**. "The outside coach brings expertise Durion lacks; a Durion role holder scopes the need and translates terms, with AI help on paperwork."

The outside party is "Training & coaching providers", linked to Team & individual coaching by "external coaching", two-way (context map, section 3). Every external interface goes through an anti-corruption layer: the provider's terms are translated at the edge and never become Business Support's model (same section).

## Starts when

A coaching need cannot be met in house (graph, `bss:journey/external-coach-engagement`, trigger).

In `bss:journey/capacity-shortfall-response` that is stage 4, "Reallocation or outside help": demand for coaching exceeds Business Support's capacity or its service levels start to slip, and the Business Support Team has chosen its remedy in stage 3 (Consensus decision-making, Team capacity planning). Outside coaching may cover missing capacity as well as missing expertise (steward survey, Service Management 1). Before the engagement, Business Support buys the outside help itself, from its own team budget (Team budget & profit-share allocation) and within its limits, through a purchase stage: sourcing advice, the contract and signature routing (same decision).

## Ends when

An outside coach is working on the need under terms translated at the edge, and the engagement is closed when the need is met (graph, `bss:journey/external-coach-engagement`, outcome; a candidate). Who says the need is met, and what is kept of the engagement, is Open (open question 6).

## Exceptions

- The purchase and the contract are not part of this capability. Sourcing advice, the purchase and the contract with the provider are other capabilities (`bss:journey/external-coach-engagement`, stages 2 to 4: `bss:capability/sourcing-options-advice`, `bss:capability/vendor-selection-guidance`, `mgmt:capability/corporate-purchasing` or `pt:capability/outside-service-contracting`, `bss:capability/contract-drafting`, `bss:capability/signature-routing`). Business Support buys the outside coaching itself, from its own team budget and within its limits, and the provider is under a contract routed through signature routing before the engagement (steward survey, Service Management 1; Coaching & Advice 6 for the Business Support Team's own case).
- Buying from outside is allowed within limits; the Management Team sets the limits and Business Support publishes them in the service catalog (domain map, Scope decisions and Decisions from review). No value is defined yet.
- The contract with the provider is signed under delegated authority within the limits, and by the Management Team above them (`bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`). Engaging a provider signs nothing.
- An outside mediator is asked for: not arranged. Business Support does not arrange outside professional mediators; a team that wants one buys it itself, like any outside service within its limits (domain map, Decisions from review).
- A team buys coaching from outside on its own account: that provider sits outside the Business Support context map and its terms are translated at the team's own boundary (context map, section 4, Product Teams). Not this capability.
- What may be told to the provider, and what the provider may tell Business Support: only the coaching need the coached person has agreed goes to the outside coach, and only process history (sessions held, finished or not) comes back, never coaching content (steward survey, Service Management 3). The confidentiality terms in the provider's contract are not yet written (open question 3).
- The provider does not deliver: the matter returns to the Business Support Team's choice of remedy (`bss:journey/capacity-shortfall-response`, stage 3) (steward survey, Service Management 2).
- The people to be coached do not want an outside coach: Open; no source says whose agreement is needed (open question 5).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (`bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`).
- [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`): sourcing advice on providers decides nothing.
- Domain map, Decisions from review, "Does Business Support arrange outside professional mediators?" (No). No catalog entry of its own.
- Context map, section 3: external parties connect through an anti-corruption layer. No catalog entry of its own.

## Used by

- `bss:journey/capacity-shortfall-response`, stage 4, "Reallocation or outside help"
- `bss:journey/external-coach-engagement`, stages 1 and 5

This entry, its specification and its contract were written for the first of these, and draw on the second for what the capability is.

## Specification

[`../specifications/external-coach-engagement.feature`](../specifications/external-coach-engagement.feature)

## Contract

[`../contracts/external-coach-engagement.md`](../contracts/external-coach-engagement.md) (draft). No cross-domain contract was written: the link to Training & coaching providers is to an external party, not to another domain, and no contract with an external party exists in this catalog (open question 7).

## Open questions

1. Closed (steward survey, Service Management 1): outside coaching may cover missing capacity as well as missing expertise. The graph's mode reason still speaks of expertise only.
2. Closed (steward survey, Service Management 1; Coaching & Advice 6): Business Support buys the outside coaching itself, from its own team budget and within its limits, through sourcing advice, the contract and signature routing. The limit values are not defined.
3. Partly closed (steward survey, Service Management 3): only the need the coached person has agreed goes to the provider, and only process history comes back. The confidentiality terms in the provider's contract are not written. No law on the point is in the RAG (US federal and the states involved, which are not listed; Canada).
4. Whether the service levels published for coaching hold when an outside coach gives it, and whether the teams are told that the coach is from outside. Not recorded; the shortfall journey's stage 2 has a gap on notice to teams.
5. Whether the team or colleague to be coached must agree to an outside coach, and who chooses among providers.
6. When the engagement ends, who says the need is met, and what is kept of it (the retention schedule reaches it; no period is recorded).
7. Whether a contract is to be written for an external-party row of the context map, and by which side.
8. What the choice of remedy in stage 3 hands to this capability: a consensus decision to use outside help, a figure, a period. Not recorded.
9. What AI may be given of the need. The graph has AI helping with paperwork only.
