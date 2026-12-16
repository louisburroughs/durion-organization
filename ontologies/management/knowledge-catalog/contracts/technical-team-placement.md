---
id: mgmt:catalog/contract/technical-team-placement
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/technical-team-placement
graph_nodes: [mgmt:capability/technical-team-placement]
sources:
  - mgmt:catalog/capability/technical-team-placement
  - mgmt:catalog/specification/technical-team-placement
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/new-hire-intake
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-062)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-063)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-73, P-74)
---

# Technical Team placement: capability contract

Promises the Technical Team, and the person placed, that a new hire or a developing employee is placed in the Technical Team only by a role holder's decision, stays an employee of Durion, and is passed to the Technical Team for onboarding; and that the placement itself decides no pay and keeps the employment record inside Human Resources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The person to place | The person's identity. Open: who puts a developing employee forward, and with whose consent (entry, open question 2) | New-hire intake (Talent acquisition) for a new hire; Open for a developing employee. Held in Talent acquisition | yes | always |
| The kind of placement | Whether the person is a new hire or a developing employee | Talent acquisition | yes | always |
| That the person is employed by Durion | A fact about the person's employment | New-hire intake (Talent acquisition) for a new hire; the employment record (Employment & separation) for an existing employee | yes | always. Open: whether a placement may be decided earlier (entry, open question 6) |
| An outcome of the Technical Team's assessment that changes the person's role | The role-changing outcome only; assessments, plans and findings stay with the Technical Team (steward survey Human Resources 9) | Onboarding & capability assessment (Technical Team), on the context-map row to Talent retention | yes | when an outcome changes the role |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* Placement options | Options prepared for a role holder; they place nobody | People and pay framework steward | yes |
| The placement | That the person is placed in the Technical Team, and whether as a new hire or a developing employee. Open: which further facts cross (entry, open question 3) | Onboarding & capability assessment (Technical Team); held in Talent acquisition | yes |
| The placement, for the record update | That the person is placed in the Technical Team. Open: what the record update holds (entry, open question 4) | Employment & separation; the employment record stays there | yes |

## Preconditions

1. The person is an employee of Durion: a new hire taken on and handed back at intake (`mgmt:capability/new-hire-intake`, its contract's guarantee 6), or an existing employee ("A new hire is placed in the Technical Team"; "A developing employee is placed in the Technical Team and stays an employee"). Open: whether a placement may be decided before employment starts (entry, open question 6).
2. The person is to be developed through the Technical Team (trigger of `mgmt:journey/technical-team-placement`; same scenarios). Open: who identifies the person (journey stage 1 gap).
3. For a person the Technical Team has already declined, the new placement into the same team states what has changed against the Technical Team's record of the decline (L2; "The same person is not put to the same team again without a stated change"). It does not apply to a placement into another team.

## Guarantees

1. A new hire who is to be developed through the Technical Team is placed in it as a new hire ("A new hire is placed in the Technical Team").
2. An existing employee who is to be developed through the Technical Team is placed in it as a developing employee and remains an employee of Durion; a placement makes and ends no employment ("A developing employee is placed in the Technical Team and stays an employee").
3. *Proposed.* Nobody is placed until a role holder has decided the placement; prepared options place nobody and nothing is passed to the Technical Team on them ("Prepared options place nobody"; rests on the capability's candidate mode).
4. A placed person is passed to the Technical Team for onboarding, with whether the person is a new hire or a developing employee (first two scenarios; context-map row "New hires and developing employees placed in the Technical Team").
5. A recorded placement is passed to Employment & separation for the employment record, which stays inside the Human Resources domain ("A placement is passed on for the employment record to be updated").
6. The placement decides no pay: the person's base pay is the published rate for the published role the person holds, and any pay and reward decision is made in Talent retention ("A placement decides no pay").
7. A placed person is not put through the Technical Team's own selection: no vacancy, applicant record, screening or comparison. The role holder decides the placement; the Technical Team then admits the person by consensus ("admission to the team"), which is not a selection (conflict 7). A hire the Technical Team selected itself is taken on by the Product Team's route and no placement is made for that person ("A placed person needs no further selection by the Technical Team"; "A hire the Technical Team selected itself skips placement"; steward survey Human Resources 8).
8. Only an outcome that changes the person's role reaches Human Resources by name (the record also holds employment facts; no assessment content is copied, conflict 23); nothing else about the person's assessment is asked of the Technical Team ("Only role-changing outcomes come back by name"; steward survey Human Resources 9).
9. A placement the Technical Team declines returns to this capability as an uncompleted placement, for the role holder to decide again: another placement, or the person stays where they are. A decline changes no employment fact, creates no applicant record, puts the person on no Technical Team journey and passes nothing on to Employment & separation beyond the record. The decline is recorded with a team-level reason and no comparison of people, by the Technical Team's `tech:capability/placed-person-admission`, which gives the decline to this capability (L1); the record is not a profile of the person and the person is not marked unfit. A further placement into the same team is a new admission consensus, not an appeal (point 1; "A declined placement returns for a new decision"; "A further placement into the same team is a new admission").
10. The same person is not put to the same team again after a decline unless the ask states what has changed against the Technical Team's record of whether it would consider another ask and what would have to change. The role holder may still place the person elsewhere or leave the person where they are. The rule limits the asking, not the person; no count of declines is kept, and any limit or waiting period is the Technical Team's policy content and is not set here (L2; "The same person is not put to the same team again without a stated change"; "A further ask that states what has changed goes to a new admission").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A placement is asked for a person who is not an employee of Durion | `mgmt.not-ready.person-to-place-not-employed` | Nobody is placed | For a new hire, waits for the hand-back from new-hire intake. Open: entry, open question 6 |
| *Proposed.* The placed person was to be passed to the Technical Team, or the record updated, and no role holder has decided the placement | `mgmt.not-ready.placement-not-decided` | Nothing is passed on (guarantee 3) | Takes the options to the People and pay framework steward |
| *Proposed.* A placement is asked about and none is recorded for the person | `mgmt.not-found.no-placement-recorded` | Nothing is returned as a placement | Asks whether a placement has been decided |
| *Proposed.* A developing employee is put forward, and who may propose the placement, or whose consent it needs, is not decided | `mgmt.undecided.developing-employee-proposal-and-consent` | Nobody is placed on an assumed consent | Stops and raises the open question (entry, open question 2) |
| *Proposed.* What the placement changes in the employment record, the employment agreement or pay is asked for | `mgmt.undecided.placement-effect-on-record-and-pay` | Guarantee 6 holds: no pay is decided by the placement. The rest is Open | Stops and raises the open question (entry, open questions 4 and 5) |
| A hand-over was made or asked for after the Technical Team declined the placement | `mgmt.not-ready.placement-not-decided` (the placement is uncompleted until a role holder decides again) | Nothing is passed on; employment is unchanged (guarantee 9) | Takes the placement back to the People and pay framework steward |
| A further placement of a declined person into the same team is asked for without stating what has changed against the Technical Team's record | `mgmt.not-ready.repeat-ask-without-stated-change` | The person is not put to the Technical Team; employment is unchanged (guarantee 10) | States what has changed, or places the person elsewhere, or leaves the person where they are |
| *Proposed.* The person leaves, or the placement is withdrawn, before the person is passed to the Technical Team | `mgmt.withdrawn.placement-withdrawn` | Open; guarantee 2 still holds: withdrawing a placement ends no employment | Open (entry, Exceptions) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 2.
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 6.
- "Personal data stays inside this domain" (Management domain map, Human Resources; a recorded statement, not a catalog rule): guarantee 5, and the limit on what the placement output carries.
- The placement of this responsibility in Talent acquisition, and of placement outside the hiring journey (Management domain map; Decisions from review, 5 December 2026): where the contract sits. Recorded decisions, not catalog rules.

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Technical Team placement | requires | New-hire intake (`mgmt:capability/new-hire-intake`) | For a new hire, precondition 1 holds only because intake took the person on and handed the person back as an employee (its guarantee 6). Both are in stage 1 of the journey; the order within the stage is open (entry, open question 6) |
| New-hire onboarding (`tech:capability/new-hire-onboarding`) | requires | Technical Team placement | Its contract's precondition 2 ("The person is placed in the Technical Team") holds only because of guarantees 1, 2 and 4 here |
| Technical Team placement | precedes | Placed person admission (`tech:capability/placed-person-admission`) | The Technical Team's admission, or its decline with a team-level reason, is recorded there and a decline is given back to this capability (L1). The Technical graph keeps `tech:capability/placed-person-admission` `triggers` this capability for the decline; on this side the edge `precedes` replaces `relates_to` (open register mgmt-063). The graph stays linear: the return of a declined placement is stated in the journey's stage text, with no new edge or property type (mgmt-062) |

No edge is reported to Joiner and leaver setup, Device provisioning and lifecycle or Access provisioning (stage 2): no source says the set-up of equipment and access waits for, or starts from, the placement.

## Links

- Capability entry: [`../capabilities/technical-team-placement.md`](../capabilities/technical-team-placement.md)
- Specification: [`../specifications/technical-team-placement.feature`](../specifications/technical-team-placement.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, 5 December 2026 ("Two teams' hiring journeys carried on after the common shape ends ..."): placement is a separate journey
- Cross-domain contracts it relies on: [`talent-acquisition-to-onboarding-capability-assessment-placed-people`](talent-acquisition-to-onboarding-capability-assessment-placed-people.md)

## Open questions

1. Settled (guarantee 7; steward survey Human Resources 8): no further selection by the Technical Team. The Technical Team's code `tech.undecided.placement-or-own-selection` is no longer cited here; whether the Technical Team retires it is for that team.
2. The hand-overs inside Human Resources (to Employment & separation for the record, and any pay change to Talent retention) share a model inside one domain; no context-map row names a placement on either, and none is needed for a contract. What they carry is open (entry, open questions 4 and 5).
3. A developing employee comes from another team. No context-map row carries a person from a Product Team's Membership & hiring, or from any team, to Talent acquisition for placement, so no input names that source.
4. The Technical Team's candidate journey *Taking in a placed graduate or developing employee* gives notice of the placement to the team's Membership coordinator (Membership & hiring); the context-map row names Onboarding & capability assessment. Only the row is realized.
5. The role-changing outcome arrives on the row to Talent retention (Management context map, "... role-changing outcomes of onboarding and capability assessment, by name"); whether Talent retention passes it to this capability is open.
6. *Settled (third open register, P-74, tech3-057, The Board, 10 December 2026):* a record of a declined placement is kept 2 years from the decline, or until 1 year after employment ends if that is later. P-73 (tech3-056): there is no waiting period before asking again; a further ask must state what changed, and a new readiness finding or assessment counts as a change.
