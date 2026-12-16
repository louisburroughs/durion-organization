---
id: tech:catalog/contract/graduate-intake
status: accepted
steward: tech:role/onboarding-guide
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/graduate-intake
graph_nodes: [tech:capability/graduate-intake]
sources:
  - tech:catalog/capability/graduate-intake
  - tech:catalog/specification/graduate-intake
  - tech:catalog/contract/new-hire-onboarding
  - tech:catalog/contract/capability-assessment
  - mgmt:catalog/contract/technical-team-placement
  - mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 11)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 17)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
---

# Graduate intake: capability contract

Promises a graduate hire whose placement in the Technical Team the role holder decided and whom the team has admitted by consensus, and the Management Team that employs the person, that the graduate hire enters onboarding with an Onboarding guide assigned and an initial assessment scheduled; and that intake hires nobody, places nobody, assesses nobody and changes nothing about the person's employment. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The placed graduate hire | That the person is an employee of Durion, placed in the Technical Team as a new hire. *Proposed:* Open: which further facts cross (placed-people contract, open question 3) | Talent acquisition (Management Team), by the context-map row "new hires placed"; held there | yes | always |
| *Proposed.* That the new hire is a graduate hire | That the person comes from a university or the research community. Open: what makes a hire a graduate hire, and where the fact comes from (entry, open question 4) | Open | yes | always |
| The team's admission | That the Technical Team has admitted the graduate by consensus, after the role holder decided the placement; admission carries no comparison (Talent Development 7; conflict 7). On the context-map row "admission by consensus", recorded in `tech:capability/placed-person-admission` (leftover L1) | Membership & hiring (Technical Team) | yes | always |
| *Proposed.* Facts from a university | Open: the external-party row carries "graduate hires"; what it carries about a person, if anything, is not recorded (entry, open question 2). A university graduates are hired from is a separate kind of party from a research partner, handled in Talent Development (Experimentation & Innovation 11) | External party: universities, through an anti-corruption layer | Open | Open |
| That a Capability assessor can take the initial assessment | That an assessment can be scheduled | Capability assessor (`tech:role/capability-assessor`; graph: "Entry assessment of graduate hires") | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The graduate hire, received into onboarding | That the graduate hire has entered onboarding, and which Onboarding guide is assigned | New-hire onboarding (`tech:capability/new-hire-onboarding`), same subdomain; Onboarding guide (`tech:role/onboarding-guide`). Held in Onboarding & capability assessment | yes |
| The scheduled initial assessment | That an initial assessment is scheduled for the graduate hire; not an assessment | Capability assessment (`tech:capability/capability-assessment`), same subdomain; Capability assessor | yes |
| Feedback on graduates | Given from Talent Development's own facts. To a research partner only once the Management Team has agreed the partnership and a research agreement is in place (Talent Development 11). *Proposed:* Open: what may be shared about a named graduate (entry, open question 5) | A university (external party, handled in Talent Development); a research partner, through Research partnership coordination (Experimentation & Innovation) | Open |

## Preconditions

1. The person is an employee of Durion and has been handed to the Technical Team (`mgmt:catalog/policy/hiring-within-corporate-procedures`; `mgmt:catalog/contract/technical-team-placement`, precondition 1; specification, "Nobody is received who has not been handed to the team as an employee").
2. The person's placement in the Technical Team as a new hire has been decided by the role holder, with no further selection (`mgmt:capability/technical-team-placement`, guarantees 1 and 4; `tech:journey/graduate-intake`, stage 2; specification, first scenario; conflict 7), and the Technical Team has admitted the person by consensus, with no comparison (specification, "A graduate not admitted by the team is not received"; Talent Development 7). Intake takes no part in identifying whom to place.
3. *Proposed.* The new hire is a graduate hire. Open: what makes one (entry, open question 4); until it is defined, a new hire whose kind is in doubt stops on `tech.undecided.graduate-hire-not-defined`.

## Guarantees

1. A graduate hire who is received has entered onboarding, with an Onboarding guide assigned ("A graduate hire admitted by the Technical Team is received into onboarding").
2. An initial assessment is scheduled for a received graduate hire with the Capability assessor (same scenario). The schedule is no assessment: intake judges nobody's capabilities ("Scheduling an assessment assesses nobody").
3. Nobody is received who has not been handed to the Technical Team as an employee ("Nobody is received who has not been handed to the team as an employee").
4. Intake hires nobody, selects nobody and places nobody, and never makes, changes or ends an employment or a placement ("Intake leaves hiring, placement and employment where they are").
5. Nobody is received whom the Technical Team has not admitted by consensus ("A graduate not admitted by the team is not received"; Talent Development 7).
6. Nothing about a graduate is told to a research partner unless the Management Team has agreed the partnership and a research agreement is in place; what is told comes from Talent Development's own facts ("Nothing goes to a research partner without an agreed partnership and a research agreement"; Talent Development 11). A research partner is involved only where a recorded research partnership exists; a hiring university is not treated as one (conflict 17).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A graduate is put to intake who has not been handed to the Technical Team as an employee | `tech.not-ready.person-not-handed-over` (existing code) | The graduate is not received (guarantee 3) | Waits for the hand-over from Talent acquisition; hiring stays within corporate procedures |
| The graduate's placement has been decided and the Technical Team has not admitted the graduate by consensus | `tech.not-ready.person-not-admitted-by-team` | The graduate is not received (guarantee 5) | Leaves the admission to the team's consensus, recorded in `tech:capability/placed-person-admission` (Membership & hiring; leftover L1); if the team declines, with a team-level reason and no profile of the person (leftover L2), the placement returns to `mgmt:capability/technical-team-placement` as an uncompleted placement (open point P1) and nothing starts here |
| Feedback on a graduate is to go to a research partner and the Management Team has not agreed the partnership, or no research agreement is in place | `tech.not-ready.research-partnership-not-agreed` | Nothing is told (guarantee 6) | Leaves the partnership to Research partnership coordination and the Management Team's agreement |
| *Proposed.* A new hire is put to intake and it is in doubt whether the person is a graduate hire | `tech.undecided.graduate-hire-not-defined` | Nothing is recorded under graduate intake; New-hire onboarding is not affected | Stops and raises the open question (entry, open question 4) |
| Intake is to be recorded as ended and no Onboarding guide is assigned or no initial assessment is scheduled | `tech.not-ready.guide-or-initial-assessment-not-arranged` | The graduate hire is not passed on as received (guarantees 1 and 2) | Assigns a guide, or schedules the assessment with the Capability assessor |
| Intake is asked to hire, select or place a graduate, to assess the graduate, or to change anything of the employment | `tech.declined.outside-graduate-intake` | Nothing changes (guarantee 4) | Goes to hiring within corporate procedures, to Talent acquisition for a placement, or to Capability assessment |
| *Proposed.* A university or research partner offers or asks for facts about a named graduate | `tech.undecided.graduate-source-exchange-not-defined` (meaning narrowed: whether and when feedback is given is settled by Talent Development 11; what may be shared about a named graduate stays open) | Nothing about a named person is taken in from, or told to, an external party | Stops and raises the open question (entry, open questions 2 and 5) |
| Intake is asked to identify whom to place | `tech.declined.outside-graduate-intake` | Nothing changes (guarantee 4) | Goes to Talent acquisition (Talent Development 7) |
| *Proposed.* The graduate leaves, or the placement is withdrawn, before intake ends | `tech.withdrawn.person-left-during-onboarding` (existing code) | Open; guarantee 4 still holds: intake ends no employment | Open (entry, Exceptions) |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 1 and guarantee 3.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.
- "Hiring ends where the common shape ends" (Technical and Management domain maps, Decisions from review, 5 December 2026; no catalog entry): guarantee 4 and the error `tech.declined.outside-graduate-intake`.
- Technical steward survey decisions of 7 December 2026: Talent Development 7 (precondition 2, guarantee 5), Talent Development 11 (guarantee 6), Experimentation & Innovation 11 (a university is a separate kind of party, handled here).

## Related capabilities

Edges to other capabilities of `mgmt:journey/technical-team-placement` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Graduate intake | requires | Technical Team placement (`mgmt:capability/technical-team-placement`) | Precondition 2 holds only because the placement's guarantees 1 and 4 propose the placement and pass the person to the Technical Team. Decided that intake comes after admission and takes no part in stage 1 identification (Talent Development 7) |
| Graduate intake | precedes | New-hire onboarding (`tech:capability/new-hire-onboarding`) | Order only: both in stage 4, intake first; the graph description receives graduate hires "into onboarding". Not `requires`: onboarding also starts for placed people who are not graduates |
| Graduate intake | precedes | Capability assessment (`tech:capability/capability-assessment`) | Order only: intake schedules the initial assessment (guarantee 2) that stage 4 makes. Not `requires`: that contract's precondition is an onboarded person, not a schedule |

No edge to Member selection (Technical Team), Employee record keeping, Employment agreements, Development planning or Mentor matching is reported: no source shows intake giving them anything.

## Links

- Capability entry: [`../capabilities/graduate-intake.md`](../capabilities/graduate-intake.md)
- Specification: [`../specifications/graduate-intake.feature`](../specifications/graduate-intake.feature)
- Rules: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Technical domain map, Decisions from review, 5 December 2026, "Is placement in the team part of hiring a Technical Team member?"; Technical steward survey, 7 December 2026, Talent Development 7 and 11 and Experimentation & Innovation 11
- Cross-domain contracts it relies on: [`talent-acquisition-to-onboarding-capability-assessment-placed-people`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-onboarding-capability-assessment-placed-people.md) (Management Team, draft). None exists for the external-party row "Universities & research community, graduate hires": the Technical Team does not own what an external party exposes, and what the row carries is open.

## Open questions

1. *Closed (Talent Development 7):* intake comes after the role holder decides the placement and the team admits the person by consensus, with no comparison (conflict 7; a declined placement returns to `mgmt:capability/technical-team-placement` as an uncompleted placement and starts nothing here: open point P1, 9 December 2026); it takes no part in stage 1 identification.
2. *Closed (Talent Development 7; leftover L1):* the team admits by consensus, recorded in `tech:capability/placed-person-admission` (Membership & hiring).
3. What a graduate hire is, and where the fact comes from (entry, open question 4): precondition 3 and the second input are open.
4. The external-party row (entry, open questions 2 and 5): partly settled. A university is a separate kind of party handled here (Experimentation & Innovation 11); feedback is given from Talent Development's facts, and to a research partner only after Management agreement and a research agreement (Talent Development 11; needs agreement from `mgmt-strategy-governance`). What may be shared about a named graduate stays open; `tech.undecided.graduate-source-exchange-not-defined` stands in for that only. No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada.
5. Outputs to New-hire onboarding and Capability assessment stay inside one subdomain, which may share a model; no cross-domain contract is needed. Where intake ends and onboarding starts is open (entry, open question 7).
6. `tech.not-ready.person-not-handed-over` and `tech.withdrawn.person-left-during-onboarding` are worded for New-hire onboarding in the error vocabulary; they are reused because the condition is the same. Whether graduate intake should have its own is for the vocabulary's steward.
