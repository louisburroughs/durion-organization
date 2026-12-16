---
id: tech:catalog/contract/mentor-capacity-monitoring
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/mentor-capacity-monitoring
graph_nodes: [tech:capability/mentor-capacity-monitoring]
sources:
  - tech:catalog/capability/mentor-capacity-monitoring
  - tech:catalog/specification/mentor-capacity-monitoring
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/contract/common-need-identification
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-81)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-30, P-31, P-32)
---

# Mentor capacity monitoring: capability contract

Promises the Technical Team that it can tell whether it has enough experienced mentors for the people it is developing, that a shortfall found is raised to where the staffing need is worked out, and that a shortfall by itself states no need, opens no vacancy and decides no hire.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Mentor load and availability | Which members mentor, how much mentoring each carries and whether each is available for more ("notice of mentor load and availability", graph). Only experienced mentors count: a Technical Team member who holds the Mentor role (`tech:role/mentor`) by the team's consensus and is not themselves a person in development (P-31, fourth open register) | Mentor (`tech:role/mentor`); held in Mentoring & skill growth | yes | always |
| The people in development | Who the team is developing, whether each has a mentor, and from which day each needed one. A person in development is anyone with an agreed development plan in Talent Development that is not closed: placed persons and graduates after admission, members working toward advancement or transfer, and directly hired members of other teams for whom a mentor was asked (P-32). The 4 weeks run from the day the person starts needing a mentor: the start of onboarding after admission, the day a mentoring pairing ends with no replacement, or the day a request for a mentor for a directly hired member of another team is received (P-30) | Mentoring & skill growth (Mentor matching), from the development plans that Onboarding & capability assessment sets (context map, "development plans"); held in Talent Development | yes | always |
| What counts as enough experienced mentors, and when a shortfall persists | The measure the comparison is made against (Talent Development 6). Set by P-81 (third open register, 10 December 2026; draft): every developing member has a mentor within 4 weeks; no mentor guides more than 3; a shortfall persists if the measure is missed at two quarterly checks in a row. Its terms are defined by P-30, P-31 and P-32 (fourth open register, 11 December 2026; draft) | The Technical Team (*Proposed:* where the measure is recorded is not stated) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The result of the comparison | Whether the team has enough experienced mentors for the people it is developing (enough / shortfall) | Talent pathway steward (`tech:role/talent-pathway-steward`); Mentoring & skill growth | no |
| A mentor shortfall | That mentor capacity falls short of enough, and by how much against the measure; it names no member | Membership & hiring (Team Management), to the Membership coordinator (`tech:role/membership-coordinator`), for Staffing needs planning. Open: no context-map row carries it (open question 1) | no |
| A persistent mentor shortfall | That a raised shortfall persists against the team's measure; it names no member (Talent Development 6) | Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`), Advancement & transfer pathways, same domain; it reaches the Management Team only in an approved report | no |

## Preconditions

1. The Mentors' load and availability are noted (graph: the Mentor role contributes "notice of mentor load and availability"; specification, first and second scenarios).
2. The people the team is developing are known, and whether each has a mentor (Mentor matching, `tech:capability/mentor-matching`, in the same subdomain; context map, "development plans"; specification, first and second scenarios).
3. What counts as enough experienced mentors, and when a shortfall persists, is set (Talent Development 6; P-81): every developing member has a mentor within 4 weeks of needing one; no mentor guides more than 3 members; a shortfall persists when the measure is missed at two quarterly checks in a row. An experienced mentor holds the Mentor role by the team's consensus and is not in development (P-31); a person in development has an agreed development plan that is not closed (P-32); the 4 weeks run from the day the person starts needing a mentor (P-30) (fourth open register, The Board, 11 December 2026; draft). Specification: "The 4 weeks run from the day a person starts needing a mentor"; "Only experienced mentors are counted"; "People whose development plan is closed are not counted as in development".

## Guarantees

1. The comparison says whether the team has enough experienced mentors for the people it is developing, against the set measure and nothing else ("A mentor shortfall is raised to where the staffing need is worked out"; "Nothing is raised when the team has enough experienced mentors").
2. A shortfall the comparison shows is raised *Proposed:* to the Membership coordinator, in Membership & hiring, in one act with no separate approval or confirmation, *Proposed:* and the Talent pathway steward is told ("A mentor shortfall is raised to where the staffing need is worked out"; "A shortfall is raised without a separate confirmation"; Management steward survey, Team Management 7).
3. *Proposed.* Where the comparison shows enough, no shortfall is raised ("Nothing is raised when the team has enough experienced mentors").
4. A raised shortfall is one of the things the staffing need is worked out from and nothing more: it states no staffing need, opens no vacancy and decides no hire, and it leaves the team's own budget check and its consensus to open a vacancy in place ("A raised shortfall feeds the staffing need and decides nothing"; Management domain map, Decisions from review, 5 December 2026).
5. A shortfall and the result of the comparison name no member ("A mentor shortfall is raised to where the staffing need is worked out"; entry, Personal data).
6. Where a raised shortfall persists against the team's measure, it is stated so and passed to Advancement and transfer reporting; the statement is not an escalation, which follows only a failed consensus ("A persistent shortfall is stated and passed on for reporting"; Talent Development 6).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Mentor load and availability, or the people in development, are not noted; or it is not recorded who holds the Mentor role by the team's consensus, whose development plan is open, or from which day a person has needed a mentor (P-30 to P-32) | `tech.not-ready.mentor-capacity-facts-not-noted` (widened, fourth open register) | No result is given and no shortfall is raised. *Proposed:* Open: when a noted fact counts as out of date | Has the Mentors note their load and availability, or has the missing facts recorded, and compares again |
| *Proposed.* A shortfall is to be raised and the comparison shows enough experienced mentors | `tech.declined.no-mentor-shortfall-found` | Nothing is raised (guarantee 3) | Nothing; a need for a member on other grounds is stated in Staffing needs planning |

## Rules enforced

No policy or invariant in any catalog governs this capability (entry, Rules it depends on). The contract adds none. The measure and its terms are The Board's policy answers P-81 (third open register) and P-30 to P-32 (fourth open register), draft, carried here as content.

- Management steward survey decision of 7 December 2026: Team Management 7 (guarantee 2: raised in one act, without a separate approval). Technical steward survey decisions of 7 December 2026: Talent Development 6 (precondition 3, guarantee 6) and Team Management 6 (use in stage 5 of `tech:journey/membership-adjustment-after-transfer`).

- The decisions of 5 December 2026 (Management domain map, Decisions from review; carried in `mgmt:catalog/contract/common-need-identification`): guarantee 4.
- "The team keeps its own TMLU records" (Technical domain map, Responsibilities & TMLUs) and the common need's wording that a stated need never names a person (`mgmt:catalog/capability/common-need-identification`, Personal data): guarantee 5 and the Personal data column.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Mentor capacity monitoring | triggers | Staffing needs planning (`tech:capability/staffing-needs-planning`) | A raised mentor shortfall is one of the triggers of the staffing need ("a skill gap, a mentor shortfall or a cover gap", `tech:journey/member-hiring`, trigger; `tech:journey/mentor-capacity`, stages 1 and 2; graph relation to Membership & hiring, "action on mentor shortfalls"). Not `requires`: a staffing need can be stated with no shortfall |
| Mentor capacity monitoring | triggers | Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`) | A persistent shortfall stated here is reported there (guarantee 6; Talent Development 6; `tech:journey/mentor-capacity`, stages 1 and 5). Replaces the earlier `precedes` |

No edge to Responsibility cover planning is reported: the two are used in the same stage, and no source shows one depending on or starting the other.

## Links

- Capability entry: [`../capabilities/mentor-capacity-monitoring.md`](../capabilities/mentor-capacity-monitoring.md)
- Specification: [`../specifications/mentor-capacity-monitoring.feature`](../specifications/mentor-capacity-monitoring.feature)
- Rules: none in a catalog
- Decisions: Management domain map, Decisions from review, 5 December 2026 (order of need, budget check and consensus; the Technical Team's additions to the need stage are deliberate differences); Technical domain map, Decisions from review, 5 December 2026
- Cross-domain contracts it relies on: none. The slot's contract, [`common-need-identification`](../../../management/knowledge-catalog/contracts/common-need-identification.md), governs the staffing need the shortfall feeds.

## Open questions

1. No context-map row carries a raised shortfall from Mentoring & skill growth to Membership & hiring, so no cross-domain contract was written and the output is named as a fact only (entry, open question 4).
2. *Closed in part (P-81, third open register, 10 December 2026):* the measure is set (a mentor within 4 weeks for every developing member; no mentor guides more than 3; persists if missed at two quarterly checks in a row). *Closed (P-30, P-31, P-32, fourth open register, 11 December 2026):* when the 4 weeks start, who counts as an experienced mentor and who counts as a person in development (precondition 3); `tech.undecided.mentor-sufficiency-not-defined` is no longer raised here, and a missing fact is `tech.not-ready.mentor-capacity-facts-not-noted`. Who holds the Mentor role stays a role question for the team's consensus. The quarterly check fixes how often persistence is judged; whether the comparison is also made between checks is open (open question 5).
3. *Closed (Management steward survey, Team Management 7):* a mentor shortfall is raised in one act, without a separate approval, before it reaches Membership & hiring; the Talent pathway steward does not confirm it first (guarantee 2).
4. What withdraws or closes a raised shortfall (entry, open question 6); no error or output covers it.
5. When the comparison is made, and when a noted fact is out of date (entry, open question 3).
6. The other journeys that use the capability (a placement, reporting) are not covered by this contract; the persistent shortfall of `tech:journey/mentor-capacity` is (guarantee 6). Decided that stage 5 of `tech:journey/membership-adjustment-after-transfer` also uses the capability, so a transfer out is checked for a mentor shortfall (Team Management 6); the graph has it (stage 5). No edge to that journey's other capabilities is reported: no source shows one depending on or starting the other.
