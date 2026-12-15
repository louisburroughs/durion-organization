---
id: mgmt:catalog/capability/team-decision-recording
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/team-decision-recording]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - "ontologies/management/domain-models/domain-map.md (Team Management; Decisions from review: how the Management Team's own deadlocks are resolved; how the executives fit a team that decides by consensus; how far legal holds and the retention schedule reach; who may request a legal hold)"
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - bss:catalog/capability/team-decision-log
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-064)
---

# Team decision recording

Keeping the Management Team's decision record: the store of its decisions and the reasoning behind them, so members and later work can rely on them. In setting the people strategy and workforce plan, it is where the team's agreement of the strategy and the plan is held for the frameworks, reward, benefits and separation measures to be carried out from.

**Kept and narrowed (conflict 8, A; Board, 9 December 2026).** Recording a team's own consensus outcome is one act: the outcome, made in [Consensus decision-making](consensus-decision-making.md), is itself the entry in the decision record, with a stable id, and no separate recording step follows (steward survey decision, Team Management 1). This capability is not folded or retired. It holds the record: the store, stable ids, entries for binding decisions received from outside the team, correction on the record, and reopening only by consensus. It does not draft or confirm a record of the team's own outcome. The Product Team's Team decision record is unchanged (needs agreement from `pt-management`, which gave it).

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Management Team's **Team Management** domain: "Making the Management Team's own collective decisions by consensus" (domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains:

- **Project management** (Team Management, Management Team): "destination of decisions as work to plan".
- **Records management & retention** (Data Management & Security, Business Support Team): "the retention and legal-hold rules the team carries out for the records it keeps itself".

It is not the corporation's own records. Board minutes and resolutions sit in Governance (Corporate records keeping, `mgmt:capability/corporate-records-keeping`).

## Roles

- **Accountable:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), described there as running the team's consensus process "without authority over members", including "recording the outcome".
- **Contributing:** Management Team work coordinator (`mgmt:role/management-work-coordinator`): "Conversion of recorded decisions into planned work".

The facilitator is accountable for the record being kept, not for the content of any decision. The decisions belong to the members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, decided by The Board on 9 December 2026 (open register mgmt-064): mode **AI-assisted**, with a secondary mode **deterministic** (stable ids, the store and the reopening rules); provider **in-house**. Reason: "AI can help a person enter a binding decision received from outside the team and prepare a correction; a person enters or approves each; the team's own outcome is already the entry (Team Management 1) and is not drafted here." The earlier graph mode, AI-led and human-approved, spoke of drafting and confirming an own outcome, which now belongs to Consensus decision-making. A person still approves each entry and correction. The graph change is listed in the apply notes.

## Starts when

The team's own consensus outcome exists (Consensus decision-making, `mgmt:capability/consensus-decision-making`): it is then the entry. In `mgmt:journey/people-strategy-and-workforce-planning` this is stage 5, "Agreement of the strategy and plan by the Management Team". Or a binding decision has been received from outside the team, or an entry needs correcting, or the team has reached consensus to reopen a decision.

## Ends when

The entry is in the team's record with a stable id, shown as the team's consensus outcome or as received, and members and later work can rely on it. The record is then kept under the retention schedule until it may be disposed of.

## Exceptions

Settled by the sources:

- **No consensus.** A matter the team has not reached consensus on is not shown as a decision the team reached (domain map, Consensus decisions & escalation; common consensus contract, guarantees 1 and 3).
- **Reopening.** A decision is reopened only by the team's consensus (conflict 8, A).
- **Legal hold.** The retention schedule and legal holds reach "the records each team keeps itself", and "whoever holds the record carries them out" (domain map, Decisions from review). The decision record is not disposed of while a hold covers it.

Not settled; each is an open question:

- How the outcome of a deadlock is recorded when the CEO or the CTO decides it, and how a decision on Governance's list of CEO and CTO decisions is recorded.
- Whether a decision that names a person, or that concerns people's employment, is recorded here, and with what.
- How long the decision record is kept.

## Rules it depends on

No new rule is written for this capability.

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team; for the Management Team the rule that its collective decisions are made by consensus rests on the domain map (Consensus decisions & escalation) and on the glossary term *Consensus (Management Team)*.
- Management domain map, Decisions from review, "How far do legal holds and the retention schedule reach?" and "Who may request a legal hold?". No catalog entry states these yet; they belong to Records management & retention (Business Support Team). See the Business Support glossary terms *Retention schedule* and *Legal hold*.
- Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?" and "How do the executives fit a Management Team that decides by consensus?". They say who decides; neither says how the outcome is recorded (open question 1).

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, "Setting the people strategy and workforce plan", stage 5, Agreement of the strategy and plan by the Management Team.
- Also, in the graph, not taken through phase 5: `mgmt:journey/role-and-pay-framework-publication` (stage 5), `mgmt:journey/mgmt-consensus-decision` (stage 4, Recording of the decision and its reasoning), `mgmt:journey/mgmt-own-deadlock` (stage 5, Recording of the outcome), `mgmt:journey/escalated-deadlock-resolution` (stage 7, Recording, return and carrying out of the decision) and `mgmt:journey/mgmt-work-planning-cycle` (stage 1, Collection of the work to plan).

## Specification

[`../specifications/team-decision-recording.feature`](../specifications/team-decision-recording.feature)

## Contract

[`../contracts/team-decision-recording.md`](../contracts/team-decision-recording.md) (draft)

## Personal data

Whether a record holds personal data depends on the decision. The agreement of a people strategy and a workforce plan need name no person, but the journey can lead to collective separation measures, which concern people's employment (open question 2). The record is the team's own, held in Consensus decisions & escalation; nothing from it is stored in this repository. A member's position on a matter is not part of the record: it records what the team decided and why.

## Open questions

1. **A deadlock's outcome, and executive decisions.** Two journeys use this capability to record an outcome the CEO or the CTO decided after a deadlock, and Governance keeps a list of decisions that belong to the CEO or the CTO. No source says whether such an outcome is kept in the same record, how it is marked apart from a decision the team reached by consensus, or who confirms its wording. For a hiring decision the outcome is direction to the team, not the team's decision (decision of 5 December 2026); whether direction is recorded is not stated either.
2. **Decisions that name a person or concern employment.** Human Resources' rule is "personal data stays inside this domain", and a gap in the Management journey map (a stage "Recording of the outcome") notes that "only that a decision was made belongs in corporate records, if at all". Whether and how the team's own record holds a decision that names a person is not recorded.
3. *Overtaken (conflict 8, A):* who confirms a drafted record. The consensus outcome is the entry, so there is no separate confirmation here; what members confirm in the consensus outcome is for Consensus decision-making.
4. **What "reasoning" covers.** The graph asks for "the reasoning behind" a decision. No source says what it must include (for example the options weighed), or how it is kept apart from members' individual positions.
5. **Revisiting.** *Partly settled (conflict 8, A):* a decision is reopened only by the team's consensus. Which statuses a decision has is not stated (Business Support's log names some), and how a replaced decision shows is not recorded.
6. **Retention period.** The retention schedule reaches the team's decision record, but no period for it is recorded, and the schedule's content is not in the repository.
7. **No context-map row carries the retention schedule or a legal hold** from Records management & retention (Business Support Team) to Consensus decisions & escalation. The rows for legal holds run from Disputes & claims and Compliance out to the Business Support Team, as requests.
8. **No context-map row carries the recorded decision** from Consensus decisions & escalation to the domain whose matter was decided. In this journey that is Human Resources (Talent acquisition, where the people strategy and the workforce plan sit).
9. *Settled (steward survey decision, Team Management 1; conflict 8, A):* one act. The consensus outcome is the entry; this capability is kept and narrowed to the record, not folded. The graph has the edge: Consensus decision-making `triggers` this capability.
10. **Decisions as work to plan.** The graph names Project management as "destination of decisions as work to plan", in the same domain. What passes (the whole record or the work it implies) is not recorded; `mgmt:journey/mgmt-work-planning-cycle` only lists both capabilities in its first stage.
11. **Matters left undecided.** Whether the record also shows that a matter is undecided, or has gone to coaching or to the CEO or the CTO, is not recorded.
12. **Three names for one thing.** The Product Team has *Team decision record*, Business Support *Team decision log* and the Management Team *Team decision recording*. For the Management Team the capability stays, narrowed to the record (conflict 8, A); the other teams' capabilities are theirs.
13. *Settled (open register mgmt-064, 9 December 2026):* mode AI-assisted, secondary deterministic, provider in-house, with the reason given under How it is done.
13. **Role question, parked:** who holds the Management Team consensus facilitator role, and whether it rotates (Management domain map, open question 7).
14. **A deadlock's outcome by subject.** The Board decided on 7 December 2026 that on strategy and product direction the CEO's answer settles a Management Team deadlock, on technical matters the CTO's, and on people and hiring, finance and sales the answer is direction only (Management domain map, Decisions from review). Direction is followed by the team's own consensus, which is recorded as any consensus outcome; how a settling answer is recorded stays open (open question 1).
