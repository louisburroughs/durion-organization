---
id: mgmt:catalog/capability/own-deadlock-handling
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.1
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries); corrected in approval round 5c (B3)"
graph_nodes: [mgmt:capability/own-deadlock-handling]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/role-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/capability/consensus-decision-making
  - mgmt:catalog/capability/team-decision-recording
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-038)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-060)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-035, bss4-042, C1)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-021, mgmt5-022, mgmt5-038)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03)
  - ontologies/management/domain-models/reviews/approval/round-5c-specifications/ROUND-5C.md (B1, B2, B3)
---

# Own-deadlock handling

Recognizing when the Management Team cannot reach consensus, taking the matter first to Business Support for coaching through it, and, if that does not resolve it, to the CEO or the CTO to decide, by the subject the matter belongs to. There is no weight test: every matter coaching did not resolve may be referred, and weight only decides who answers (third open register P-28; fifth open register mgmt5-079).

What the CEO's or the CTO's answer does depends on the subject (Management domain map, Decisions from review, 7 December 2026, steward survey Team Management 2; founder intention I-11): on **strategy and product direction** the CEO's answer settles the matter; on **technical matters** the CTO's answer settles it; on **people and hiring, finance and sales** the answer is **direction only**, and the team must then reach consensus itself; **reserved matters** (such as debt, equity and a sale of the company) need **both** the CEO and the CTO, with no tie-breaker. Business Support coaches the team first in every case.

It handles the Management Team's **own** deadlocks only. A deadlock another team escalates is resolved in Governance ([Escalated deadlock resolution](escalated-deadlock-resolution.md), a separate capability); this capability follows that journey's capability (typed edge) only when the Management Team itself cannot reach consensus on the matter before it.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Management Team's **Team Management** domain. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains:

- **Consensus facilitation & escalation support** (Business Support Team): "support for the steps taken before escalation". The context maps carry it as "Coaching through the Management Team's own deadlocks" (two-way; Management context map and Business Support context map).
- **Governance** (Strategy & Governance, Management Team): "the operating rules a resolution route would sit in". No context-map row carries it (Open questions, 8).

## Roles

- **Accountable:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`). The role is accountable for the route being followed, not for the content of the outcome.
- **Contributing:** the graph names none for this capability.
- **In the journeys' stages:** Chief executive officer (`mgmt:role/chief-executive-officer`) and Chief technology officer (`mgmt:role/chief-technology-officer`), who decide a matter coaching has not resolved (`mgmt:journey/mgmt-own-deadlock`, stage 4); Consensus facilitator of the Business Support Team (`bss:role/consensus-facilitator`), who coaches (stage 2, in Business Support's own capability).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "Admitting a deadlock, being coached through it and accepting a CEO or CTO decision rest on trust between people."

## Starts when

The Management Team has tried to reach consensus on one of its own decisions and has not reached it (`mgmt:journey/mgmt-own-deadlock`, stage 1; trigger "The Management Team cannot reach consensus on one of its own decisions"). In `mgmt:journey/corporate-strategy-cycle` that is stage 5, when it cannot on themes and goals.

When a failed consensus counts as a deadlock is not defined (Open questions, 1).

## Ends when

One of two outcomes (`mgmt:journey/mgmt-own-deadlock`, Outcome):

- the team resolves the matter itself, by consensus, after Business Support's coaching; or
- the CEO or the CTO has answered the matter: an answer that settles it (strategy and product direction, the CEO; technical matters, the CTO; a reserved matter, both), or direction returned to the team (people and hiring, finance and sales), after which the team must reach consensus itself.

Recording the outcome is [Team decision recording](team-decision-recording.md) and carrying it out is team work planning, both separate capabilities.

## Exceptions

Settled by a source:

- **Coaching comes first.** The matter goes to Business Support for coaching before it goes to the CEO or the CTO (Management domain map, Consensus decisions & escalation; Decisions from review, "How are the Management Team's own deadlocks resolved?").
- **The subject decides what the answer does.** On strategy and product direction the CEO's answer settles the matter; on technical matters the CTO's answer settles it; on people and hiring, finance and sales the answer is direction only and the team must then reach consensus itself, except on opening a vacancy, where it binds (The Board, L-29a, 11 December 2026); reserved matters need both the CEO and the CTO, with no tie-breaker (Decisions from review, 7 December 2026, "When the Management Team cannot reach consensus on its own matter and coaching has not settled it, does the CEO's or the CTO's answer settle it?"). The Board confirmed this subject rule for the subdomain text as well (B1, The Board, round 5c, 15 December 2026).
- **A hiring decision comes back as direction.** For a hiring decision (the choice of a candidate for a vacancy that already exists), what the CEO or the CTO decides on the deadlock is direction to the team, not the team's decision: the team must then reach consensus itself, and nobody is selected or handed over for employment on that outcome alone (Decisions from review, 5 December 2026, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"; confirmed for people and hiring on 7 December 2026; narrowed by The Board, L-29, 11 December 2026).
- **On opening a vacancy the answer binds** (The Board, L-29a, 11 December 2026; draft): opening a vacancy is a separate decision from the hiring decision. Without the team's consensus no vacancy is opened; when the team cannot agree, the CEO's or the CTO's answer, or the board's where the matter reaches it, binds the team. The decision of 5 December 2026 had treated it as direction; L-29a replaces that for opening a vacancy.
- **A declared emergency follows its own rows.** In an emergency that cannot wait for the team's consensus, the CEO or the CTO, by the emergency's domain, takes the binding decisions for its duration, reviewed afterwards; that is not this route (Decisions from review, 7 December 2026, steward survey Risk & Compliance 1).
- **Steps taken, never coaching content.** The referral to the CEO or the CTO carries the steps taken only (`mgmt:journey/mgmt-own-deadlock`, stage 3; Business Support domain map, Consensus facilitation & escalation support: "the process history, not the content of coaching").
- **Never a vote.** A deadlock is not settled by a majority or a tie-breaker inside the team (`pt:catalog/invariant/consensus-not-voting`, extended to the Management Team by its domain map).
- **Another team's deadlock is not handled here.** It is resolved in Governance by the Management Team's consensus (Management context map, "escalated deadlocks in"). When the Management Team cannot agree on it, the matter goes straight to the board of directors, with no CEO or CTO step: that step belongs only to the Management Team's own matters, and the escalating team is told that the matter has stalled (fifth open register mgmt5-022; K-03, which replaces Strategy & Governance 6 for team decisions; the step-aside case was retired, B2, The Board, round 5c, 15 December 2026).

- **Which matter falls under which subject** (The Board, 9 December 2026, open register mgmt-085): *technical matters* (the CTO settles) are Standards and Shared services management where the matter is technical, plus the Technical Team's standards proposals; *strategy and product direction* (the CEO settles), *people and hiring* (direction only) and the reserved *debt, equity and sale of the company* (both, no tie-breaker) are as the Decisions from review say; *finance and sales* (direction only) include a team's pricing or contract above the limit. A matter that fits no subject, or two (Governance's own operating rules, Risk & Compliance outside an emergency, Workplace technology, Procurement), is direction only and is never a tie-break inside the team. Governance keeps the classification on the executive decision list and the board approves a change to it. The reserved set is a decision list on the executive decision list (`mgmt:capability/executive-decision-list`), not separate policy content (open register mgmt2-060, 10 December 2026); which matters are "weighty enough" was policy content (mgmt2-061) and is now set: all of them (below).

- **No weight test** (The Board, 10 December 2026, third open register P-28, mgmt3-072; draft): every matter coaching did not resolve may be referred. Weight only decides who answers; a reserved matter needs both the CEO and the CTO.
- **Still no consensus after direction** (D-02, C-02, C-32, 10 December 2026): the matter goes to Durion's board of directors (the board), whose answer binds the team, except on a hiring decision, where it is direction and the team must still reach consensus. The referral and the board's answer are recorded on the Management side; the Management Team's Consensus facilitator records the referral (The Board, K-07, 10 December 2026). The Board's escalation answers of the same day (E-1, E-3) keep this path for the Management Team's own disagreements: Business Support coaching, then the CEO or the CTO, then the board.
- **A hiring decision still without consensus after the board's direction** (fifth open register mgmt5-021, option B; The Board, L-29 and L-29a, 11 December 2026; draft): the matter stays with the Management Team until the team agrees; the team may withdraw the need; there is no further step. A hiring decision is the choice of a candidate for a vacancy that already exists; without consensus on it, no candidate is selected or handed over. Opening a vacancy is a separate decision, on which the answer binds (exception above).
- **The steps already taken are asked for from here** (fifth open register mgmt5-038, bss5-021; draft): the Consensus facilitator sends the request to Business Support with `request-steps-already-taken`, after coaching has failed and before the referral to the CEO or the CTO.

Not settled; each is an open question:

- A deadlock in which the CEO or the CTO is one of the members who disagree, or has a personal stake.
- A reserved matter on which the CEO and the CTO do not agree.

## Rules it depends on

No new rule is written. The route itself rests on recorded decisions ("How are the Management Team's own deadlocks resolved?" and its refinement of 7 December 2026) and no policy or invariant in a catalog states it yet (Open questions, 9).

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft; worded for a Product Team, extended to the Management Team by its domain map).
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft): a hiring decision stays the team's own.
- The conflict-of-interest rule set in Governance, applied in [Decision conflict handling](decision-conflict-handling.md); its content is not in a catalog.

## Used by

- `mgmt:journey/mgmt-own-deadlock`, "Resolving a deadlock in the Management Team", stages 1 (recognition of the deadlock), 3 (check of the steps taken and referral to the CEO or the CTO) and 4 (decision by the CEO or the CTO).
- `mgmt:journey/corporate-strategy-cycle`, stage 5, Drafting of themes and goals by consensus.

It is also where a Management Team hiring decision without consensus goes ([Consensus decision-making](consensus-decision-making.md), bindings; [common slot contract](../contracts/common-consensus-decision-making.md), guarantee 8).

## Specification

[`../specifications/own-deadlock-handling.feature`](../specifications/own-deadlock-handling.feature)

## Contract

[`../contracts/own-deadlock-handling.md`](../contracts/own-deadlock-handling.md) (draft)

## Personal data

That named members disagree on a matter, and each member's position, are personal data, held in the team's own records in Consensus decisions & escalation. The content of coaching stays with Business Support and never enters this capability's records or the referral. Whether the matter itself involves personal data depends on the matter (for a selection, the candidates, held in Membership & hiring). Nothing about a person is stored in this repository.

## Open questions

1. *Settled (steward survey, Strategy & Governance 7; Q-045):* no criteria for a persistent deadlock are needed; once coaching has failed, any member may refer the matter (contract guarantee 16).
2. **CEO or CTO.** *Partly settled (Decisions from review, 7 December 2026):* strategy and product direction go to the CEO, technical matters to the CTO, reserved matters to both; on people and hiring, finance and sales the answer is direction. *Settled (open register mgmt-085, 9 December 2026):* which matters fall under which subject (see Exceptions; a matter that fits no subject or two is direction only). *Settled (third open register, P-28, 10 December 2026):* every matter coaching did not resolve may be referred, with no weight test. Not set: who gives the direction on people and hiring, finance and sales (gaps at stages 3 and 4 of `mgmt:journey/mgmt-own-deadlock`; Management domain map, open question 6).
3. **The decider is party to the deadlock.** The CEO and the CTO are in the Management Team. No source says what happens when the one who would decide is among the members who disagree, or has a personal stake in the matter (see [Decision conflict handling](decision-conflict-handling.md), used at the same stage).
4. *Settled (Decisions from review, 7 December 2026; steward survey Team Management 2):* it depends on the subject (see above).
5. *Settled except for hiring (D-02, C-02, C-32, 10 December 2026; kept by E-1):* still no consensus after direction takes the matter to the board of directors, whose answer binds except on a hiring decision. *Settled (fifth open register mgmt5-021):* a hiring decision still without consensus after the board's direction stays with the team; opening a vacancy is a separate decision, on which the answer binds (L-29, L-29a; see Exceptions); common consensus contract, open question 12, is Governance's to align. Open: what follows when the CEO and the CTO do not agree on a reserved matter.
6. **When coaching has "not resolved" the matter.** No source says who judges that, or after how long.
7. *Settled (fifth open register mgmt5-022; K-03):* the Management Team resolves another team's escalated deadlock by its own consensus; if it cannot agree, the matter goes straight to the board of directors with no CEO or CTO step, and the escalating team is told when the matter stalls. Open 3 still stands for the team's own matters.
8. **No context-map row** carries Governance's operating rules for the route to this subdomain, and none carries the referral to the CEO or the CTO if those roles are taken to act in Governance. *Settled (third open register bss3-042; fourth open register bss4-042 and C1):* Business Support's cross-domain contract carries the row "Coaching through the Management Team's own deadlocks"; on it come "help has ended" and, on request, the steps already taken, to the Management Team consensus facilitator for the referral to the CEO or the CTO (not to Governance). Business Support only checks that coaching took place and gives nothing to the board; whether coaching resolved the matter is the team's own statement. *Settled (fourth open register mgmt4-035 A):* every referral to the board of directors on the Management side, for the team's own matter or a team's escalated matter, is recorded here; a team's answer goes back through Escalated deadlock resolution (contract guarantee 18).
9. **No rule in a catalog** states the route. A policy could now be written from the decisions "How are the Management Team's own deadlocks resolved?" and its refinement of 7 December 2026; writing it is a catalog step, not part of carrying the decision through.
10. **How the outcome is recorded** when the CEO or the CTO decides is open in [Team decision recording](team-decision-recording.md) (open question 1; `mgmt.undecided.executive-outcome-recording`).
11. **Law.** Whether Delaware corporate law, or the corporation's own documents, bear on a deadlock among those who run the corporation (United States: Delaware for the entity; Canada would differ) is not in the RAG. No law is stated here.
12. **Role question, parked:** who holds the Management Team consensus facilitator role, and whether it rotates (Management domain map, open question 7).
