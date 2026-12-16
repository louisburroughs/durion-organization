---
id: tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: mgmt:subdomain/membership-hiring
  carries: for a Technical member the Management Team has selected through its own hiring and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part; or only that the member has declined the move
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, mgmt:subdomain/membership-hiring]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/member-transfer-handover, tech:catalog/contract/member-transfer-handover, tech:catalog/specification/member-transfer-handover, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over, ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-069, tech4-070, tech4-071), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-043, tech5-045), ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md (tech5-045, section 5)]
---

# Advancement & transfer pathways to the Management Team's Membership & hiring, member hand-over: cross-domain contract

Promises the Management Team, once it has selected a Technical Team member through its own hiring and the member consents to the move, a hand-over of what it needs to know about the member's skills and remaining development needs, made with the member taking part. It decides no move and approves nothing: the selection is the Management Team's own, made like any other candidate's (K-26).

## Context-map link realized

- Technical Team context map, Management Team, row "Advancement & transfer pathways" (K-26): "A Technical member who moves into the Management Team, through Management's own hiring like any other candidate". Widened to two-way with the hand-over in the fifth open register (tech5-045, 11 December 2026) (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Technical Team: the mirror row "Membership & hiring", widened the same way (`ontologies/management/domain-models/context-map.md`).

Both maps carry the widened two-way row (tech5-045). The same hand-over to a Product Team is its own contract on its own row: [`advancement-transfer-pathways-to-membership-hiring-member-hand-over.md`](advancement-transfer-pathways-to-membership-hiring-member-hand-over.md). Both carry the same event ids (bss4-044).

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of the hand-over. Membership & hiring (Management Team) is its customer. (A subdomain says where the responsibility lives; the roles are named below.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The hand-over to the receiving team | What the Management Team needs to know about the member's skills and remaining development needs, leaving out any part the member still objects to, with any short statement the member adds (tech4-071). Event `tech:event/member-transfer-handover/hand-over-made-to-receiving-team`, emitted by `tech:operation/member-transfer-handover/hand-over-skills-and-development-needs` (tech4-069) | yes; held in Advancement & transfer pathways, and by the Management Team once handed over | Once the Management Team has selected the member, the member consents, and the hand-over is made with the member taking part |
| That the member has declined the move | Only that the member has declined; no reasons (tech4-071). Event `tech:event/member-transfer-handover/member-declined-move`, emitted by the same operation when it stops on `tech.withdrawn.member-declined-move` (tech5-043) | yes | When the member declines; the selection then ends |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Management Team's selection | That the Management Team has selected the member through its own hiring, like any other candidate (K-26). Selecting a member is a hiring decision. An input fact, not a request to approve | yes | Always; without it nothing is handed over |

No inbound event id is named: the Management side names its own (open question 1).

## Permitted interactions

This is a **service the Management Team uses once it has selected a member**. It is never an approval gate on either side (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Management Team): Management membership steward (`mgmt:role/management-membership-steward`, R-03) | Receive and read the hand-over; decide, by the Management Team's own process, whether to go ahead if a part the member objected to was left out; select someone else after a decline | Be handed anything about a member it has not selected or who has not consented; be told a member's reasons for declining |
| Advancement & transfer pathways: Mentor (`tech:role/mentor`) makes the hand-over; Talent pathway steward (`tech:role/talent-pathway-steward`) coordinates with the Management Team and gives the member's decline; Capability assessor (`tech:role/capability-assessor`) gives the summary | Hand over, with the member taking part, what the Management Team needs to know; leave out what the member still objects to | Decide a move, adjust membership, or change role, pay, employment record or access; hand over a TMLU record; hold a decline against the member |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Transfer hand-over | Technical Team | In the glossary (draft) |
| Selection (of a member) | Management Team | The Management Team's own hiring choice (K-26) |
| *Proposed.* Remaining development needs | Technical Team | In the glossary (draft); what the receiving team needs to know is open (open question 2) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A hand-over is asked for a member the Management Team has not selected | `tech.not-ready.member-not-selected-by-receiving-team` | Selects the member through its own hiring first, or not at all |
| The member declines the move | `tech.withdrawn.member-declined-move` | The selection ends; the Management Team may select someone else |
| A part of the summary the member still objects to is asked for | `tech.not-ready.hand-over-content-not-agreed-by-member` | Takes the rest; decides by its own process whether to go ahead without that part |
| *Proposed.* The member has not taken part | `tech.not-ready.member-not-taking-part-in-hand-over` | Waits for the hand-over to be arranged with the member |
| *Proposed.* More than skills and remaining development needs is asked for | `tech.undecided.hand-over-content-not-defined` | Nothing more is handed over; the open question is raised |

## Links

- Capability contracts on each side: [`member-transfer-handover.md`](member-transfer-handover.md); Management side: `mgmt:catalog/contract/new-member-onboarding` (the hand-over is read by `mgmt:operation/new-member-onboarding/read-onboarding-context`, tech4-069).
- Specification: [`../specifications/member-transfer-handover.feature`](../specifications/member-transfer-handover.feature)
- Rule: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md)
- Decisions: K-26 (The Board, 10 December 2026); C-29 (The Board, 10 December 2026); R-03 (fourth open register); fourth open register tech4-069 (event id), tech4-071 (decline and objection); fifth open register tech5-043 (decline event), tech5-045 (this row and contract).

## Open questions

1. *Closed in part:* the hand-over event is consumed by `mgmt:operation/new-member-onboarding/read-onboarding-context` (`new-member-onboarding.yaml`). Member selection (`mgmt:capability/member-selection`) holds the team's selection. Still open, for the Management Team's agents to add: no Management operation consumes `member-declined-move`, and no event carries the selection.
2. What the Management Team "needs to know", who in it may see it and for how long (`member-transfer-handover` contract, open question 4). No law is stated: the research notes on sharing members' information inside the company (tech5-078, tech5-079) wait for the licence check (E-02); the states involved are parked (E-03). US federal law first, then the states; Canada federal and provincial law differs.
3. The personal-data flags have not been reviewed by Data Management & Security (tech4-035, tech5-026).
