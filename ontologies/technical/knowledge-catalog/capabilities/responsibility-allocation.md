---
id: tech:catalog/capability/responsibility-allocation
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/responsibility-allocation]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/common-consensus-decision-making
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5)
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
---

# Responsibility allocation

Allocating the Technical Team's responsibilities among its members. In *Onboarding and assessing a new hire placed in the Technical Team* it is where the new member's first responsibilities are agreed, before the member's first TMLU is negotiated.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Technical Team's **Team Management** domain ("Allocating responsibilities and negotiating, recording and reviewing each member's TMLU", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Project management, in the same domain: "destination of commitments to plan work against". The Technical Team context map says the five Team Management subdomains have no recorded links inside the team yet; inside one domain the subdomains may share a model (context map, "Team Management: Partnership").

## Roles

- **Accountable:** TMLU steward (`tech:role/tmlu-steward`).
- **Contributing:** Work coordinator (`tech:role/work-coordinator`): "Hand-off of allocated commitments into work planning". Consensus facilitator (`tech:role/consensus-facilitator`): "Facilitation of the team's consensus on the allocation".
- **In `tech:journey/new-hire-onboarding-and-assessment`, stage 7:** the stage's roles are the TMLU steward and Business Support's TMLU facilitator (`bss:role/tmlu-facilitator`); the facilitator's part is in TMLU negotiation, not here.

The member who takes a responsibility is a Technical Team member; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Members agree who takes what; AI can show load, skills and gaps but the allocation is a negotiated team decision."

## Starts when

The team's responsibilities, or the members available to hold them, change or are reviewed. In `tech:journey/new-hire-onboarding-and-assessment` (stage 7, "First responsibilities and TMLU") it starts when a new hire placed in the team has been welcomed, assessed, given a development plan and matched with a mentor (stages 3 to 6), and the team turns to what the person will be responsible for.

## Ends when

Each responsibility considered is held by a member who agreed to take it, and the allocated commitments are available for planning the team's work (graph relation to Project management; Work coordinator's edge). In the journey it ends when the new member's first responsibilities are agreed, so that the member's first TMLU can be negotiated (`tech:journey/first-tmlu-agreement`, stage 1 before stage 2).

## Exceptions

Settled by a source:

- **Who agrees an allocation.** The member and the affected colleagues; an agreed allocation needs no whole-team consensus (Technical decisions from the steward survey, Team Management 1).
- **Members do not agree who takes a responsibility.** The allocation is "a negotiated team decision" (graph mode reason), and the Consensus facilitator facilitates "the team's consensus on the allocation" (graph). A dispute goes to the team's consensus decision ([Consensus decision-making](consensus-decision-making.md)); nothing is allocated until the team has decided (Team Management 1 keeps whole-team consensus for any dispute).
- **What AI shows is not an allocation.** AI "can show load, skills and gaps" (graph mode reason); members agree who takes what. The operating model, as evidence only, proposes "restricted AI access for gap/dependency analysis" and says "AI must not make consequential personnel decisions".
- **A member's long absence or departure.** Reallocation and cover planning sit in the same subdomain (Technical domain map, Decisions from review, rows on resignation and long absence). Cover has its own capability, [Responsibility cover planning](responsibility-cover-planning.md), whose first precondition this capability makes true.
- **A change to a member's commitments.** A member's TMLU is negotiated in TMLU negotiation and reviewed in TMLU review (separate candidate capabilities); this capability does not change a TMLU. Allocation comes first; a TMLU or commitment change is then negotiated with the member and affected colleagues and recorded in Responsibilities & TMLUs (Talent Development other 12).
- **Needs before allocation.** A team's needs are identified with Business Support's TMLU facilitation before responsibilities are allocated, in every journey, including a rebuilt team (Coaching & Advice 5).
- **A placed person.** A person the Management Team places holds responsibilities only once the Technical Team has admitted the person by consensus (Talent Development 7).
- **The development plan.** It bears on the first TMLU, weighed in TMLU negotiation; the allocation comes before it (Talent Development 9).

Not settled; each is an open question:

- No responsibility fits the new member's assessed starting point, or the member takes none.

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- The team allocates its own responsibilities: Technical domain map, Team Management, Responsibilities & TMLUs. It has no catalog rule entry (Open questions 6).
- Consensus, where the allocation needs a collective decision: the slot's files govern, [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md).
- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team catalog; the Technical domain map states the same for this team): the allocation never copies TMLU content.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, "Onboarding and assessing a new hire placed in the Technical Team", stage 7, First responsibilities and TMLU.
- Other journeys in the graph, not taken through phase 5 yet: `tech:journey/first-tmlu-agreement` (stage 1), `tech:journey/graduate-and-developing-employee-placement` (4), `tech:journey/tmlu-review-cycle` (3), `tech:journey/mentor-capacity` (3), `tech:journey/mentor-development` (1), `tech:journey/member-advancement` (5), `tech:journey/member-resignation` (3), `tech:journey/membership-adjustment-after-transfer` (3), `tech:journey/long-absence-cover` (2, 6), `tech:journey/single-holder-cover-review` (2), `tech:journey/team-work-planning-cycle` (3). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)

## Contract

[`../contracts/responsibility-allocation.md`](../contracts/responsibility-allocation.md) (draft)

## Personal data

Which member holds which responsibility, a member's load and skills, and a member's agreement to take a responsibility are facts about members. They are the team's own records, held in Responsibilities & TMLUs; none is stored in this repository.

## Open questions

1. *Closed (Talent Development 7):* a placed new hire is a member only once the Technical Team admits the person by consensus (`tech:journey/graduate-and-developing-employee-placement` has an "Admission to the team" stage before allocation, which uses Placed person admission, leftover L1).
2. *Closed (Talent Development 9 and other 12):* allocation comes first and the plan is weighed in TMLU negotiation. Whether a person in development takes the same kind of responsibilities as other members is not stated.
3. *Closed (Team Management 1, 7 December 2026):* an allocation needs the agreement of those affected (the member and affected colleagues); only a dispute goes to the whole team's consensus.
4. **Which capability sets the team's responsibilities out** before they are allocated is not named. `tech:journey/first-tmlu-agreement` stage 1 uses Business Support's TMLU needs identification, which now comes before this capability (Coaching & Advice 5).
5. **Where the allocation is recorded, and for how long.** The domain map says the team keeps its own TMLU records; it does not say whether the allocation is a separate record. The retention schedule reaches the records each team keeps itself (Technical domain map, Decisions from review).
6. **Whether "the team allocates its own responsibilities" becomes a catalog rule**, and in which team's catalog (the same question is open in the Product Team's entry).
7. **What AI may read to show load, skills and gaps.** TMLUs are confidential to the team; the operating model's "restricted AI access" is a proposal, not policy.
8. **The mentor and the capability assessor** take part in stages 4 to 6 and are not roles of stage 7; whether either contributes to the first allocation is not recorded.
9. **Role question, parked:** who holds the TMLU steward role is a role question for the Management domain map's open questions.
