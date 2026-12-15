---
id: tech:catalog/capability/decision-input-to-standards
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/decision-input-to-standards]
sources:
  - ontologies/technical/domain-models/domain-map.md (purpose "Demonstrate, don't police"; Architecture & Standards, Architecture decision practice (ADRs) and Technical standards; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Architecture decision practice (ADRs) | Technical standards | decisions | Decisions inform standards"; section 2, Architecture & Standards shared kernel "Pattern, decision, standard, component"; Management Team to Product Teams, conformist)
  - ontologies/technical/domain-models/journey-map.md (Proposing a new technical standard, stage 1; Revising an approved technical standard, stage 1; Advising on a request for an exception to a standard, stage 4; Recording an architecture decision, stage 4; Reporting technical risk found in architecture decisions, stage 4)
  - ontologies/management/domain-models/journey-map.md (Approving a technical standard, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, mode reason and roles)
  - tech:catalog/capability/standards-proposal-drafting
  - tech:catalog/contract/standards-proposal-drafting
  - tech:catalog/capability/technical-risk-reporting
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Decision input to standards

Passes recurring or significant recorded decisions on as input to proposed standards (graph description). The input is material for drafting; it proposes no standard and binds no team.

## Where it sits

Subdomain **Architecture decision practice (ADRs)**, in the Technical Team's **Architecture & Standards** domain: "How architecture decisions are recorded and linked to the business decisions they implement" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Technical standards** (same domain), "destination of decisions that inform standards". The Technical context map carries it as "Architecture decision practice (ADRs) | Technical standards | decisions | Decisions inform standards" (section 1). Both subdomains are in Architecture & Standards, whose shared kernel names "Pattern, decision, standard, component" (section 2), so no cross-domain contract is needed. Drafting a standard from the input sits in Standards proposal drafting (`tech:capability/standards-proposal-drafting`), not here.

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`).
- **Contributing:** Standards proposer (`tech:role/standards-proposer`), "Intake of recurring decisions into draft standards".
- In `tech:journey/technical-standard-proposal`, stage 1: Standards proposer and Reference architect.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**; provider **in-house**. Reason given there: "AI can flag recurring or significant decisions as input; nothing binds until drafting and approval, so review afterwards is enough." An AI agent may pass input on with no person present; the Reference architect reviews what was passed on afterwards. What the review does with input it finds wrong is not recorded (Open questions 4).

## Starts when

- Recorded architecture decisions, one significant decision or several that recur, are a candidate for a technical standard (`tech:journey/technical-standard-proposal`, trigger "a pattern or recurring architecture decision shows one is needed"; stage 1, "Intake of the request or candidate pattern"). The stage's gap, how a team's *request* arrives, is not this capability's (Open questions 6).
- Also, in other journeys: an architecture decision has been recorded and linked to its business decision (`tech:journey/architecture-decision-recording`, stage 4); an approved standard is reviewed against current practice (`tech:journey/technical-standard-revision`, stage 1; when a review happens is a recorded gap); a reported technical risk is followed through (`tech:journey/technical-risk-reporting`, stage 4); exception patterns are fed back (`tech:journey/standards-exception-advice`, stage 4, with the gap "No capability records exceptions granted").

What makes a decision "recurring or significant" is not recorded (Open questions 1).

## Ends when

The flagged decisions have been passed to Technical standards as input, where the Standards proposer has them for drafting (graph description; context-map row "Decisions inform standards"). Whether a standard is drafted from them is decided in Standards proposal drafting; whether one binds is decided in Standards (Management Team).

## Exceptions

Settled by a recorded decision, a domain or context map, or the graph:

- **Input is not a proposal and binds no team.** Only standards approved in the Management Team's Standards subdomain bind teams (Technical domain map, Decisions from review "Who approves technical standards?"; context map, section 2, "Proposals that aren't approved stay advice"). Input to standards is one step further back than a proposal.
- **Only recorded decisions are passed on.** The capability passes on "recorded decisions" (graph description); a decision that is not recorded is not passed on as one.
- **No team's decision is changed.** The Technical Team owns practices and tooling; Product Teams carry out the work for their own products (Technical domain map, scope decision "Architecture & platform services"; purpose "Demonstrate, don't police").
- **No person waits before input is passed on.** Review is afterwards (graph mode and mode reason; candidate).
- **A Product Team's records are read only when it shares them.** Sharing is the Product Team's choice; shared records feed this capability over a context-map row from the Product Team (steward survey, Architecture & Standards 2; row "Architecture decision records the team chooses to share"). Records a team has not shared are not read.
- **An unlinked decision may still go.** An architecture decision marked "no business decision" may be passed on, marked as unlinked (steward survey, Architecture & Standards 3).

Not settled; each is an open question:

- What makes a decision recurring or significant (Open questions 1).
- What the input holds (Open questions 3).
- What follows when the review finds input wrong (Open questions 4).

## Rules it depends on

- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). Recorded; no catalog entry.
- No catalog policy or invariant governs this capability, and none was written: no domain map, decision or operating-model line states what must be passed on, when, or in what form.
- No law is stated here.

## Used by

- `tech:journey/technical-standard-proposal`, "Proposing a new technical standard", stage 1, Intake of the request or candidate pattern, with Pattern catalog curation. The specification and contract are written for this journey, and their general part holds for every use.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-standard-revision` (stage 1), `tech:journey/standards-exception-advice` (stage 4), `tech:journey/architecture-decision-recording` (stage 4), `tech:journey/technical-risk-reporting` (stage 4) and `mgmt:journey/technical-standard-approval` (stage 1).

## Specification

[`../specifications/decision-input-to-standards.feature`](../specifications/decision-input-to-standards.feature)

## Contract

[`../contracts/decision-input-to-standards.md`](../contracts/decision-input-to-standards.md) (draft). No cross-domain contract: the row "decisions" is inside Architecture & Standards.

## Personal data

None is needed. Input names recorded decisions and why they are flagged. A decision record may name the people who took the decision; the input does not need to carry them, and whether it may is not recorded. Where it did, that would be personal data held where the record sits (Architecture decision practice (ADRs), or the Product Team that recorded it); never in this repository.

## Open questions

1. **What makes a decision recurring or significant.** The graph names the two kinds and nothing defines either: how many recurrences, or what makes one decision significant. Until set, the capability passes nothing on an assumed criterion (`tech.undecided.decision-input-criteria-not-defined`).
2. **Whose recorded decisions are read.** Decided (steward survey, Architecture & Standards 2): the Technical Team's own, and a Product Team's records that the team chooses to share, over a new context-map row (needs agreement from `pt-product-development`). How a team shares (which records, in what form) is not recorded.
3. **What the input holds.** Proposed shape only: the decisions it rests on and why they were flagged, and, for each decision, whether it is linked to a business decision or marked as unlinked (the mark is decided; steward survey, Architecture & Standards 3). Nothing else recorded sets it.
4. **What follows a review that finds input wrong.** The mode says review afterwards is enough; whether wrong input is withdrawn, and how the Standards proposer is told, is not recorded (`tech.undecided.decision-input-found-wrong-at-review`).
5. **Exception patterns as input.** `tech:journey/standards-exception-advice`, stage 4, uses this capability, but "No capability records exceptions granted so their pattern can inform a revision" (gap), and no context-map row brings Standards' exception decisions back to the Technical Team. Parked with that journey.
6. **Requests from teams.** Decided (steward survey, Experimentation & Innovation 7): teams' requests for a standard enter through one intake in Technical standards. This capability takes in recorded decisions, not requests. `tech.undecided.standards-request-intake-not-defined` is retired (open register 2, confirmations point 16, 10 December 2026); the intake sits in Standards proposal drafting (`record-standard-request`; Q-123).
7. **ADR practice overlap.** Settled: ADR practice sits in Architecture decision practice (ADRs), DDR practice in Specification & contract methods, with an agreed link (Technical steward-survey decisions, Knowledge Engineering 10). It does not change what this capability passes on.
8. **Role question, parked:** who holds the Reference architect role is for the Management domain map's open questions.
