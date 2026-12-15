---
id: tech:catalog/capability/mentor-capacity-monitoring
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/mentor-capacity-monitoring]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review, 5 December 2026)
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026)
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/contract/common-need-identification
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-81)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-30, P-31, P-32)
---

# Mentor capacity monitoring

Tracks whether the team has enough experienced mentors for the people it is developing and raises shortfalls. In hiring, a mentor shortfall it raises is one of the things the Technical Team's staffing need is worked out from; it states no need, opens no vacancy and decides no hire.

Decided 7 December 2026 (Technical steward survey, Talent Development 6): it also states whether a mentor shortfall persists, against a measure the team sets; [Advancement and transfer reporting](advancement-and-transfer-reporting.md) carries a persistent shortfall to the Management Team, and escalation follows only a failed consensus.

It is the Technical Team's own addition to stage 1 of *Hiring a Technical Team member*, used alongside the slot [Need identification (common)](../../../management/knowledge-catalog/capabilities/common-need-identification.md), which the team fills with Staffing needs planning (`tech:capability/staffing-needs-planning`).

## Where it sits

Subdomain **Mentoring & skill growth**, in the Technical Team's **Talent Development** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Membership & hiring** in the team's Team Management domain ("action on mentor shortfalls"). The Technical Team context map has **no row** between Mentoring & skill growth and Membership & hiring: it records that the five Team Management subdomains have no links inside the team yet. See Open questions 4.

## Roles

- **Accountable:** Talent pathway steward (`tech:role/talent-pathway-steward`).
- **Contributing:** Mentor (`tech:role/mentor`): "notice of mentor load and availability"; Capability assessor (`tech:role/capability-assessor`): evidence that a member proposed for the Mentor role is not in development (R-08).
- **In `tech:journey/member-hiring`, stage 1:** the Membership coordinator (`tech:role/membership-coordinator`), accountable for Staffing needs planning, receives a raised shortfall; the Talent pathway steward contributes to Staffing needs planning (role map: "input on mentor and capability needs to the team's membership and hiring decisions").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Comparing mentor numbers with people in development is a count against a set threshold, with shortfalls raised automatically."

The team sets the measure (Talent Development 6). Its value is set by P-81 (The Board, third open register, 10 December 2026; draft policy content): every developing member has a mentor within 4 weeks; no mentor guides more than 3; a shortfall persists if the measure is missed at two quarterly checks in a row. Who counts as an experienced mentor and as a person in development, and when the 4 weeks start, are set by P-31, P-32 and P-30 (The Board, fourth open register, 11 December 2026; draft; Open questions 1).

## Starts when

- A review of mentor load, or new placements that raise the number of people in development (`tech:journey/mentor-capacity`, trigger).
- In hiring: the team is identifying its staffing need (`tech:journey/member-hiring`, stage 1, "Identification of the staffing need"; `tech:journey/staffing-plan-review`, stage 1).

Whether it also runs on a schedule is not recorded (Open questions 3).

## Ends when

The comparison of mentor capacity with people in development is made, and either it shows enough experienced mentors and nothing is raised, or a mentor shortfall is raised to Membership & hiring (`tech:journey/mentor-capacity`, outcome: "a shortfall has been raised to Membership & hiring and acted on").

Where a shortfall persists against the team's measure, the capability states so and passes the statement to Advancement and transfer reporting, which carries it to the Management Team (Talent Development 6).

Acting on the shortfall is outside this capability: stating the staffing need (Staffing needs planning), the team's own budget check, the consensus to open a vacancy, any other way of closing the shortfall, and reporting it.

## Exceptions

Settled by a recorded decision:

- **A shortfall is raised.** It goes into the working-out of the staffing need and nothing more: the need is not agreed by a consensus of its own, the team's own budget check comes next, and the vacancy cannot be opened until the hire fits the existing budget (Management domain map, Decisions from review, 5 December 2026). A shortfall does not override that order.
- **A shortfall persists.** The capability states it against the measure the team sets, and Advancement and transfer reporting carries it to the Management Team; a persistent shortfall is a fact to report, not a disagreement, so it is not escalated unless the team's consensus fails (Technical steward survey, Talent Development 6).

Not settled; each is an open question:

- Mentor load and availability are not noted, or are out of date.
- The shortfall could be closed without a hire (`tech:journey/mentor-capacity`, stage 3, "Team decision on how to close the shortfall"; `tech:journey/mentor-development`). The choice is the team's, not this capability's.

## Rules it depends on

No rule in any catalog governs this capability directly, and none was written.

- The safeguard it serves, "enough experienced mentors, and clear advancement and transfer criteria, so the Technical Team is neither a second-class team nor a permanent holding area" (Technical domain map, Talent Development), is called a *proposed* safeguard in the operating model (`mgmt:rag/organizational-operating-model`), which is evidence and not policy. It has no catalog entry and no measure (Open questions 1 and 2).
- [Need identification (common)](../../../management/knowledge-catalog/capabilities/common-need-identification.md) and its [contract](../../../management/knowledge-catalog/contracts/common-need-identification.md) govern what happens to a shortfall once it is raised into the staffing need.
- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): the reason a hire that closes a shortfall runs within those procedures; it sets nothing for this capability directly.

## Used by

- `tech:journey/member-hiring`, "Hiring a Technical Team member", stage 1, Identification of the staffing need. A recorded difference from the common shape (`add-capability`, stage `need`): "The team's own capability, used in this stage alongside the shape's." Decision: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026."
- `tech:journey/mentor-capacity`, "Keeping enough experienced mentors", stage 1.
- `tech:journey/staffing-plan-review`, stage 1, Gathering of mentor, capability and cover needs.
- `tech:journey/graduate-and-developing-employee-placement`, stage 2, Check of mentor capacity and staffing fit.
- `tech:journey/mentor-development`, stage 3, Entry into mentor matching.
- `tech:journey/advancement-and-transfer-reporting`, stage 1, Gathering of outcomes.
- `tech:journey/membership-adjustment-after-transfer`, stage 5 (decided 7 December 2026, Technical steward survey, Team Management 6).

Only the first has been taken through phases 5 to 8; the specification and contract are written for it, and for the persistent shortfall of `tech:journey/mentor-capacity` (stages 1 and 5) decided on 7 December 2026.

## Specification

[`../specifications/mentor-capacity-monitoring.feature`](../specifications/mentor-capacity-monitoring.feature)

## Contract

[`../contracts/mentor-capacity-monitoring.md`](../contracts/mentor-capacity-monitoring.md) (draft)

## Personal data

Mentor load and availability, and who is in development and whether they have a mentor, are facts about identifiable members. They are held where the work sits, in Mentoring & skill growth, and never in this repository. A member's commitment to mentor comes from that member's TMLU (`tech:journey/mentor-development`, stage 1); the team keeps its own TMLU records. A raised shortfall states that mentor capacity falls short, and by how much once a measure exists; it names no member.

The retention schedule and legal holds reach the records each team keeps itself (Technical domain map, Decisions from review); what that sets for these records is not recorded. No law is stated here: which rules apply to a team's records about its own members (US federal law first, then the states involved, which are not listed; Canada differs by province) has no source in the RAG.

## Open questions

1. **What counts as enough experienced mentors.** The graph's mode reason rests on "a set threshold"; decided that the team sets the measure, including when a shortfall persists (Talent Development 6), and its value is set by P-81 (a mentor within 4 weeks for every developing member; no mentor guides more than 3; persists if missed at two quarterly checks in a row; third open register, draft). *Closed (P-30, P-31, P-32, The Board, fourth open register, 11 December 2026; draft):* the 4 weeks run from the day the person starts needing a mentor (the start of onboarding after admission, the day a mentoring pairing ends with no replacement, or the day a request for a mentor for a directly hired member of another team is received); an experienced mentor is a Technical Team member who holds the Mentor role (`tech:role/mentor`) by the team's consensus and is not themselves a person in development; a person in development is anyone with an agreed development plan in Talent Development that is not closed (placed persons and graduates after admission, members working toward advancement or transfer, and directly hired members of other teams for whom a mentor was asked). `tech.undecided.mentor-sufficiency-not-defined` is retired here. Who holds the Mentor role is settled by R-08 (Open questions 9).
2. **Whether the safeguard becomes a catalog rule.** The operating model calls it proposed; the domain map repeats it as the purpose of Talent Development. No policy was written.
3. **When the comparison is made:** persistence is judged at quarterly checks (P-81); whether the comparison is also made on each change in mentors or people in development, or only when asked, is not recorded.
4. **No context-map row carries a raised shortfall** from Mentoring & skill growth (Talent Development) to Membership & hiring (Team Management). The graph and the journey maps show it; the link is not on the map, so no cross-domain contract was written.
5. *Closed (Management steward survey, Team Management 7):* a mentor shortfall is raised in one act, without a separate approval, before it reaches Membership & hiring; nobody confirms it first.
6. **What happens to a raised shortfall that is closed** by a hire, a member prepared to mentor, or fewer people in development: whether it is withdrawn, and by which role, is not recorded.
7. **Whether a hire may be made to close a shortfall when the comparison shows enough**, or the other way round. Not this capability's: the staffing need is the team's to state.
8. **Mentor capacity and a placement by the Management Team.** `tech:journey/graduate-and-developing-employee-placement`, stage 2, precedes stage 3, Admission to the team, where the team admits a placed person by consensus (Talent Development 7; leftover L1). What a shortfall means for that admission is open and not specified here.
9. **Who holds the Talent pathway steward and Mentor roles.** *Closed (R-08, The Board, fifth open register, 11 December 2026):* the Talent pathway steward (`tech:role/talent-pathway-steward`) proposes a member to hold the Mentor role when mentor capacity needs one, and checks that the member is not a person in development; the team then reaches consensus on the holding. Contributing: the Capability assessor (evidence that the member is not in development) and the Consensus facilitator (convenes the consensus). *Closed (R-09, The Board, fifth open register, 11 December 2026):* holding the Talent pathway steward role is a responsibility given to a member in their TMLU after the team's consensus; the TMLU steward (`tech:role/tmlu-steward`) is accountable and the Consensus facilitator (`tech:role/consensus-facilitator`) convenes that consensus. Who may hold it (for example, whether the holder must be an experienced mentor) is policy content no source sets.
