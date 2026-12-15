---
id: tech:catalog/capability/team-decision-record-keeping
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/team-decision-record-keeping]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/consensus-decision-making
  - tech:catalog/capability/research-agenda-setting
  - mgmt:catalog/contract/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
---

# Team decision record keeping

Recording the Technical Team's collective decisions so members can find and revisit them, and carrying out the retention schedule and any legal hold on those records.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Technical Team's **Team Management** domain: "Making the team's own collective decisions by consensus. A matter the team cannot settle by consensus goes to Business Support's consensus facilitation ..., then to the Management Team for a decision" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Records management & retention** (Business Support Team, Data Management & Security): "the retention and legal-hold rules the team carries out on the records it keeps".

It is the team's own record of its decisions. It is not the agreed research agenda itself, which is held in Technology research & experiments (Research agenda setting contract, outputs), and not an architecture decision record (Architecture decision practice (ADRs)).

## Roles

- **Accountable:** Consensus facilitator (`tech:role/consensus-facilitator`): "convening and facilitating the Technical Team's own consensus decisions, without authority over members".
- **Contributing:** TMLU steward (`tech:role/tmlu-steward`): "Alignment of decision records with the team's TMLU record-keeping and retention practice".
- **In `tech:journey/research-agenda-cycle`, stage 4:** Consensus facilitator.

The facilitator is accountable for the record being kept, not for the content of any decision. The decisions belong to the members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI can capture and index decisions as they are made; retention and legal hold follow set rules, with a role reviewing afterwards." The review is after the effect; it is not a step an entry waits on. This differs from the Product Team's and the Management Team's decision records, where members confirm the wording before an entry stands (open question 1).

## Starts when

The Technical Team has reached a decision by consensus (Consensus decision-making, `tech:capability/consensus-decision-making`; the slot's contract, guarantee 1). In `tech:journey/research-agenda-cycle` this is stage 4, "Agreement of the agenda by consensus": the team's agreement of the agenda draft as the agreed research agenda is recorded.

The capability also starts when Records management & retention issues or lifts a legal hold, or a record reaches the end of its retention period (`tech:journey/team-records-retention-and-hold`, trigger).

## Ends when

The decision is in the team's decision record and members can find it; the entry is reviewed afterwards by the Consensus facilitator (candidate). The record is then kept under the retention schedule until it may be disposed of, and not disposed of while a legal hold covers it.

## Exceptions

Settled by the sources:

- **No consensus.** A matter the team has not reached consensus on is not recorded as a decision of the team (`pt:catalog/invariant/consensus-not-voting`, points 1 and 3; common consensus contract, guarantees 1 and 3).
- **Outcome of an escalation on a hiring decision.** It is input to the team (K-03) and only returns the matter to it (Management domain map, Decisions from review, 5 December 2026; common consensus contract, guarantee 8). It is therefore not recorded as a decision of the team.
- **Legal hold.** The retention schedule and legal holds reach "the records each team keeps itself"; "Records management & retention sets the rules and whoever holds the record carries them out" (Technical domain map, Decisions from review; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, point 2). The decision record is not disposed of while a hold covers it.

Not settled; each is an open question below: how a recorded decision is revisited or replaced; what the review afterwards does with a wrong entry; how long the record is kept; whether outcomes the team did not reach itself (an escalation's outcome on other matters, a binding emergency decision) are kept here and how they are marked; whether a declared interest or a standing-aside is recorded; who may read the record.

## Rules it depends on

No new rule is written for this capability.

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`, Product Team, draft; it applies to the Technical Team through the domain map's Consensus decisions & escalation): only a decision reached by consensus is a decision of the team, so only that is recorded as one.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, Business Support, draft): the team carries out the schedule and any hold on its decision record; it sets neither.
- [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md) contract, guarantee 8 (decision of 5 December 2026): an escalation's outcome on a hiring decision is input, not the team's decision.

## Used by

- `tech:journey/research-agenda-cycle`, "Setting the research agenda", stage 4, Agreement of the agenda by consensus (with Consensus decision-making). This is the use taken through these phases.
- Also in the graph, not taken through phase 5 for this capability: `tech:journey/team-consensus-decision` (stage 4, Recording of the decision), `tech:journey/unresolved-issue-escalation` (stage 4), `tech:journey/conflict-of-interest-declaration` (stage 2, Standing aside and recording), `tech:journey/emergency-referral-and-response` (stage 4), `tech:journey/team-process-improvement` (stage 3), `tech:journey/technical-skills-framework-upkeep` (stage 4), `tech:journey/advancement-criteria-setting` (stage 4) and `tech:journey/team-records-retention-and-hold` (stages 2 and 3).

## Specification

[`../specifications/team-decision-record-keeping.feature`](../specifications/team-decision-record-keeping.feature)

## Contract

[`../contracts/team-decision-record-keeping.md`](../contracts/team-decision-record-keeping.md) (draft)

## Personal data

Whether an entry holds personal data depends on the decision. The agreement of a research agenda names no person. Other journeys that use the capability can (a declaration of interest, a decision on a member's TMLU or an allocation). The record is the team's own, held in Consensus decisions & escalation; nothing from it is stored in this repository. A member's position on a matter is not part of an entry: the record holds what the team decided.

## Open questions

1. **Review after the effect, or confirmation before.** The graph's mode for this capability lets an AI agent capture an entry with a role reviewing afterwards; the Product Team's Team decision record and the Management Team's Team decision recording require members to confirm the wording before an entry stands. Which holds for the Technical Team changes the specification's outcome (whether an unreviewed entry is the team's record).
2. **What the review does.** No source says what follows when the review afterwards finds an entry that does not state what the team decided.
3. **One recording or two.** Whether the outcome of Consensus decision-making and the entry here are one act or two is not settled (the same question is open in the Product, Business Support and Management Teams).
4. **Revisiting and status.** The graph says members can "find and revisit" decisions; no source says how a decision is changed or replaced, whether that needs a new consensus decision, or whether an entry carries a status.
5. **Outcomes the team did not reach itself.** `tech:journey/emergency-referral-and-response` stage 4 and `tech:journey/unresolved-issue-escalation` stage 4 use this capability to record a binding emergency decision or an escalation's resolution. No source says whether they are kept in the same record or how they are marked apart from the team's own decisions. *Narrowed (The Board's escalation answers E-2 and E-3, 10 December 2026):* the Management Team's decision on an escalated matter is recorded by the Consensus facilitator as the Management Team's decision, in Escalation to Management (`record-escalation-outcome`), apart from the team's own consensus; it binds the team except on a hiring decision. Whether it is also kept in this record stays open.
6. **Declared interests.** `tech:journey/conflict-of-interest-declaration` stage 2 records a standing-aside here; whether the decision record shows a declared interest is not recorded, and the conflict-of-interest rule's content is not in a catalog.
7. **Retention period.** No period is set for the decision record (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, open question 1).
8. **No context-map row** carries the retention schedule or a legal hold from Records management & retention to Consensus decisions & escalation, or the confirmation back (`tech:journey/team-records-retention-and-hold`, stage 4 gap).
9. **No context-map row** links Consensus decisions & escalation with Technology research & experiments, where the agreed research agenda is held (Technical context map, section 1: "the five Team Management subdomains have no recorded links inside the team yet").
10. **Who may read the record**, inside the team and outside it, is not recorded.
11. **Role question, parked:** who holds the Consensus facilitator role, and whether it rotates, is for the Management domain map's open questions.
