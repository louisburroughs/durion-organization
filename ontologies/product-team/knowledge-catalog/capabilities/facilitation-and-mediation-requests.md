---
id: pt:catalog/capability/facilitation-and-mediation-requests
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/facilitation-and-mediation-requests]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "Does Business Support act as a neutral go-between (a mediator) inside a team?", "What is shared on escalation?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md (Facilitating a team's consensus decision)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026, where a failed hiring consensus goes)
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - bss:catalog/contract/consensus-facilitation
  - bss:catalog/contract/service-request-intake
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-065)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Facilitation, coaching and advice requests

Asking Business Support for consensus facilitation, coaching or advice when the team cannot reach consensus or settle a disagreement on its own. The team and its members stay the ones who settle it.

The id keeps the word "mediation" from before the Business Support decision that it does not mediate; ids are stable and only the label changed. This capability is the asking. The facilitation, the coaching and the advice are Business Support's capabilities; the decision is the team's (Consensus decision-making); taking an unresolved issue to the Management Team is Deadlock escalation.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two Business Support subdomains: Consensus facilitation & escalation support (consensus facilitation) and Conflict coaching & advice (conflict coaching and advice; graph id `bss:subdomain/mediation-conflict-resolution`).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Consensus facilitator (`pt:role/consensus-facilitator`).
- **Contributing:** Team governance liaison (`pt:role/team-governance-liaison`): submission of a request to Business Support; "the team's agreed request" in the graph states the old position, since any member may ask alone (steward survey, Management 11; open register, pt-065).
- **On the Business Support side, in the journey:** Service request coordinator (`bss:role/service-request-coordinator`) and Business Support's Consensus facilitator (`bss:role/consensus-facilitator`).

## How it is done

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "Deciding to ask for outside help in a disagreement rests on trust between members and is rare, sensitive and confidential."

## Starts when

The team cannot reach consensus on a matter, or members cannot settle a disagreement on their own, and help from Business Support is wanted (graph description; trigger of `bss:journey/consensus-facilitation`: "A team asks for help reaching consensus on a decision"). In `pt:journey/tmlu-review`, stage 3: a disagreement over commitments, "where the members ask for it".

## Ends when

Business Support has been asked for the service the team wants: consensus facilitation, conflict coaching or advice. What Business Support then does is its own capability (`bss:capability/consensus-facilitation` and its coaching capabilities). The matter is not settled by the asking.

## Exceptions

Settled by the sources:

- **Business Support is not asked to settle the matter.** It facilitates, coaches and advises; it "is never a neutral go-between within a team" and does not mediate (Business Support domain map, Decisions from review). A request for Business Support to decide the matter, or to act as a go-between, is not one this capability makes. A team that wants an outside mediator buys one itself, like any outside service within its limits (same table); that is Purchasing & outside services, not this capability.
- **A hiring decision without consensus goes to consensus facilitation first.** A decision to open a vacancy or to select a candidate that the team cannot reach by consensus goes first to Business Support's consensus facilitation, then by escalation to the Management Team (Management domain map, Decisions from review, 5 December 2026; `pt:catalog/contract/consensus-decision-making`, guarantee 8). The request for that facilitation is made here. The same order holds for every matter: direct discussion and consensus facilitation come before escalation (Management decisions steward survey, Strategy & Governance 7).
- **The route.** A request reaches Coaching & Advice through Business Support's Service request intake as a catalog service (Business Support steward survey, Coaching & Advice 4), on the Product Team context-map row "Requests for consensus facilitation on any matter, and for a check of remaining steps; facilitation, and notice that help has ended, back".
- **Asking is not a gate.** Apart from the order set before escalation, the team decides whether to ask; Business Support's services are services the team requests, never routine approval gates (context-map design rules; `bss:catalog/contract/consensus-facilitation`, guarantee 6).
- **What is said stays confidential.** Coaching stays confidential (Product Team context map, design principle 5); on escalation the Management Team learns only which steps were taken ([coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)).

- **Every request for help in a disagreement is made here, and any member may ask alone.** The team's agreement is not needed. The capability also asks for a check of the steps that remain before escalation (`bss:capability/escalation-readiness-guidance`), which the Consensus facilitator may offer after a failed facilitation (steward survey, Management 11, 7 December 2026).

Not settled; each is an open question:

- By which route the request reaches Business Support.
- What the request may say about the matter and the members.
- The team withdraws or changes its request.
- For a matter that is not a hiring decision, whether facilitation must be asked for before escalation.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): asking for help settles nothing; the matter stays undecided until the team reaches consensus.
- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- The decisions of 5 December 2026 on where a failed hiring consensus goes (Management domain map, Decisions from review). No policy or invariant in a catalog states them yet.
- "Business Support is never a neutral go-between within a team" (Business Support domain map). No catalog entry states it; it is the Business Support Team's to write.

## Used by

- `bss:journey/consensus-facilitation`, "Facilitating a team's consensus decision", stage 1, Request for facilitation.
- `pt:journey/tmlu-review`, "Reviewing members' TMLUs", stage 3.
- `pt:journey/member-disagreement-resolution`, stage 2.
- Other journeys in the graphs, not taken through phase 5 here: `bss:journey/individual-coaching-engagement` (stage 1), `bss:journey/team-coaching-engagement` (1), `bss:journey/disagreement-mediation` (1), `bss:journey/tmlu-commitment-dispute` (3), `mgmt:journey/escalated-deadlock-resolution` (1).

## Specification

[`../specifications/facilitation-and-mediation-requests.feature`](../specifications/facilitation-and-mediation-requests.feature)

## Contract

[`../contracts/facilitation-and-mediation-requests.md`](../contracts/facilitation-and-mediation-requests.md) (draft)

## Personal data

That a named team, or named members, asked for help with a disagreement is personal data and sensitive. It is held in the team, in Consensus decisions & escalation. What Business Support's intake may record of it is open on the Business Support side (`bss.undecided.confidential-request-record`). None of it is stored in this repository.

## Open questions

1. **Who may ask.** Settled: any member may ask alone (steward survey, Management 11). The graph's "the team's agreed request" (Team governance liaison) states the old position; reworded wording is in the notes file for the graph (open register, pt-065).
2. **The route.** The Product Team context map carries "conflict coaching" between Consensus decisions & escalation and Business Support; no row carries consensus facilitation to a Product Team, though the decisions of 5 December 2026 name it as the Product Team's route (`bss:catalog/contract/consensus-facilitation`, open question 1). Whether a request passes through Business Support's service request intake (the journey's stage 1 lists it; the Business Support context map routes "coaching and conflict coaching services" through the service catalog, not facilitation by name) or goes straight to the providing subdomain is not recorded.
3. **What the request says.** Which facts about the matter and the members a request carries, and what Business Support may record of it.
4. **Coaching for one member, and team coaching.** Business Support's journeys for individual and team coaching use this capability at stage 1, while the context map carries "coaching" to Responsibilities & TMLUs, not to Consensus decisions & escalation. Settled for a disagreement: every request for help in one sits here (steward survey, Management 11). Whether requests for coaching outside a disagreement sit here is not recorded.
5. **Other matters than hiring.** The decisions of 5 December 2026 set the order (facilitation, then escalation) for hiring decisions only. The escalation procedure and the criteria for persistent deadlock are open (domain map, open question 2).
6. **Withdrawing or changing a request,** and what the team is told when the help has ended.
7. **Role question, parked:** who holds the Consensus facilitator and Team governance liaison roles, for the Management domain map's open questions.
8. **Law.** No legal point is stated. Whether what a member says when asking for help in a workplace disagreement is protected or must be acted on by the employer (US federal and the states involved, which are not listed; Canada by province) has no source in the RAG.
