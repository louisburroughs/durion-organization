---
id: tech:catalog/capability/graduate-intake
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/graduate-intake]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; Onboarding & capability assessment; Decisions from review, 5 December 2026, "Is placement in the team part of hiring a Technical Team member?")
  - ontologies/technical/domain-models/context-map.md (External parties, "Universities & research community"; Management Team, "new hires placed")
  - ontologies/technical/domain-models/journey-map.md (Bringing graduate hires into the Technical Team; Onboarding and assessing a new hire placed in the Technical Team)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent acquisition)
  - ontologies/management/domain-models/context-map.md (Technical Team and Talent acquisition)
  - ontologies/management/domain-models/journey-map.md (Placing a person in the Technical Team)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/contract/technical-team-placement
  - mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people
  - tech:catalog/capability/new-hire-onboarding
  - tech:catalog/capability/capability-assessment
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 11)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 17)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-068)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-29)
---

# Graduate intake

Receives graduate hires coming from universities and the research community into onboarding. It receives; it hires nobody, places nobody and assesses nobody.

Decided 7 December 2026 (Technical steward survey): graduate intake comes after employment, the proposed placement and the Technical Team's admission by consensus, and takes no part in identifying whom to place (Talent Development 7). A university graduates are hired from is a separate kind of party from a research partner, handled in Talent Development (Experimentation & Innovation 11). Graduate feedback is given from Talent Development's facts; to a research partner only once the Management Team has agreed the partnership and a research agreement is in place (Talent Development 11).

## Where it sits

Subdomain **Onboarding & capability assessment**, in the Technical Team's **Talent Development** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Talent acquisition** (Management Team): "hiring of the graduates". Two context-map rows touch it:

- Technical context map, External parties: "Universities & research community | Onboarding & capability assessment | graduate hires | Into the Technical Team". External parties connect through an anti-corruption layer (context-map design rules).
- Technical context map, Management Team: "Onboarding & capability assessment | new hires placed | Into the Technical Team"; Management context map: "Technical Team | Talent acquisition | New hires and developing employees placed in the Technical Team | Out to the team".

How the two rows meet is not recorded: a graduate is hired and placed in Talent acquisition, and no source says what, if anything, comes straight from a university into this subdomain (Open questions 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Onboarding guide (`tech:role/onboarding-guide`).
- **Contributing:** Capability assessor (`tech:role/capability-assessor`): "Entry assessment of graduate hires".
- **In `mgmt:journey/technical-team-placement`, stage 1,** "Identification of the person to place": the stage's roles are the People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) and the Talent pathway steward (`tech:role/talent-pathway-steward`). Decided that intake takes no part in that stage (Talent Development 7).
- **In `tech:journey/graduate-intake`, stage 3,** "Graduate intake into onboarding": the Onboarding guide and the Capability assessor.

## How it is done

Candidate, from the graph: mode **AI-assisted**, secondary mode deterministic; provider **in-house**. Reason given there: "Relationships with universities and incoming graduates need a person; intake records and scheduling can follow fixed rules."

What an intake record holds, and which steps follow fixed rules, is not recorded (Open questions 6).

## Starts when

- Graduates from universities or the research community are hired for the Technical Team, their placement is decided by the role holder (no further selection), and the Technical Team admits them by consensus, with no comparison (conflict 7; `tech:journey/graduate-intake`, trigger and stage 2, "Placement of the graduates in the Technical Team"; Talent Development 7).
- The Management graph still uses the capability in stage 1 of `mgmt:journey/technical-team-placement`, "Identification of the person to place"; decided that it takes no part there (Talent Development 7), so the graph is to change.

## Ends when

Each graduate has entered onboarding with an assessment scheduled and an onboarding guide assigned (`tech:journey/graduate-intake`, outcome; a candidate journey). The welcome and the work in the lab environment are [New-hire onboarding](new-hire-onboarding.md); the assessment itself is [Capability assessment](capability-assessment.md).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Intake hires nobody.** The graduate arrives as a person taken on within corporate procedures ([Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), Management Team, draft). Hiring ends where the common shape ends; placement and what follows are separate journeys (Technical domain map, Decisions from review, 5 December 2026).
- **Intake places nobody and changes nothing about the employment.** Placement sits in Talent acquisition (Management domain map); [only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md).
- **Scheduling an assessment is not the assessment.** The assessment is the Capability assessor's judgement ([Capability assessment](capability-assessment.md)).

Settled by the Technical steward survey, 7 December 2026:

- **A graduate the team has not admitted is not received.** The role holder decides the placement and needs no further selection; the team then admits the person by consensus, "admission to the team", with no vacancy, applicant record, screening or comparison (Talent Development 7; conflict 7). - **A declined placement starts nothing here.** Decided 9 December 2026 (open point P1): a declined placement returns to `mgmt:capability/technical-team-placement` (Talent acquisition) as an uncompleted placement; the role holder decides again, another placement or the person stays where they are. The person's employment is unchanged and Employment & separation holds the record only. No applicant record is created, and the person is not put on a Technical journey, so graduate intake and onboarding do not start. The Technical Team records the decline with a team-level reason and no comparison of people. A further placement into the same team is a new admission consensus, not an appeal; the Technical Team decides whether and when one may be asked.
- **The admission and the decline are recorded in `tech:capability/placed-person-admission`** (Membership & hiring), decided 9 December 2026 (leftover L1). It reaches the decision through `tech:capability/consensus-decision-making` and gives a decline to `mgmt:capability/technical-team-placement`; after an admission, the person goes on to graduate intake or onboarding as before. A decline never starts onboarding or a development plan, and graduate intake does not start.
- **A decline limits the asking, not the person** (leftover L2). The decline record states whether the team would consider another ask and what would have to change. Talent acquisition does not put the same person to the same team again unless the ask states what has changed against that record; the role holder may still place the person elsewhere or leave them where they are. The record is the team-level reason only, not a profile of the person; the person is not marked unfit, and no count of declines is kept. There is no waiting period: only that rule applies, and a new readiness finding or assessment counts as a change (P-73, The Board, third open register, 10 December 2026; draft policy content). A decline record is kept 2 years from the decline, or until 1 year after the person's employment ends if that is later (P-74, same register; draft). US federal law keeps such a record at least 1 year from the decline, so 2 years meets it (`mgmt:rag/research-note-record-retention-legal-hold-sanctions`, finding 1; `tech:rag/research-note-sharing-employee-and-graduate-information`, finding 1); the figure stays marked as needing evidence for state law and Canada, which no note covers. The record itself sits in Placed person admission. A legal hold overrides disposal: the record is kept, unchanged, until the hold is lifted, then disposed of at the later of the hold's end and the P-74 date (P-29, The Board, fourth open register, 11 December 2026; draft). US federal law keeps every record relevant to a discrimination charge or lawsuit until it is finally settled, which supports the override for those holds (`mgmt:rag/research-note-record-retention-legal-hold-sanctions`, finding 2); the flag "needs evidence" stays for holds with any other cause, for state law and for Canada. For a person declined at placement, a readiness finding cannot exist, because a readiness review is made only on a Technical Team member (readiness review, precondition 3). The change a further ask states is a new assessment of the person made outside the Technical Team, or any other change measured against what the decline record says would have to change (fourth open register, tech4-068; P-73 unchanged; if The Board treats this as policy content, it stands as input).
- **Nothing goes to a research partner without an agreed partnership and a research agreement;** feedback comes from Talent Development's facts (Talent Development 11). Needs agreement from `mgmt-strategy-governance`.
- **Research partnership coordination is used in stage 4 of `tech:journey/graduate-intake` only where a recorded research partnership exists;** feedback to that partner needs Management agreement and a research agreement. A university graduates are hired from is not treated as a research partner (conflict 17; Experimentation & Innovation 11, Talent Development 11).

Not settled; each is an open question:

- A person is put to intake who is a new hire but not a graduate hire; what makes a hire a graduate hire is not defined (Open questions 4).
- A university or research partner offers, or asks for, facts about a named graduate: what may be shared stays open (Open questions 2 and 5).
- The graduate leaves, or the placement is withdrawn, before intake ends.

## Rules it depends on

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- "Hiring ends where the common shape ends" (Technical and Management domain maps, Decisions from review, 5 December 2026). A recorded decision; no catalog entry.
- "External parties always connect through an anti-corruption layer" (context-map design rules; Technical context map, section 3). Recorded; no catalog entry.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. Which facts about a placed graduate cross to the Technical Team is open on the Management side too (`mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people`, open question 3).

- The order of employment, placement, admission and intake (Talent Development 7), the research-partner condition on feedback (Talent Development 11) and the university as a separate kind of party (Experimentation & Innovation 11) are recorded decisions (Technical steward survey, 7 December 2026); no catalog entry.

No policy or invariant was written for this capability. The operating model does not mention graduates or universities.

## Used by

- `mgmt:journey/technical-team-placement`, "Placing a person in the Technical Team", stage 1, Identification of the person to place. Decided that intake takes no part in this stage (Talent Development 7); the Management graph is still to change.
- `tech:journey/graduate-intake`, "Bringing graduate hires into the Technical Team", stage 3, Graduate intake into onboarding (not taken through phase 5 yet).

## Specification

[`../specifications/graduate-intake.feature`](../specifications/graduate-intake.feature)

## Contract

[`../contracts/graduate-intake.md`](../contracts/graduate-intake.md) (draft). The hand-over of a placed person from Talent acquisition is the Management Team's cross-domain contract: [`talent-acquisition-to-onboarding-capability-assessment-placed-people`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-onboarding-capability-assessment-placed-people.md) (draft).

## Personal data

That a person is a graduate hire, where the person comes from, the assigned guide and the scheduled assessment are facts about an identifiable person. They are held where the work sits, in Onboarding & capability assessment, and never in this repository. The employment record stays in Employment & separation (Management Team).

No law is stated here. Which rules bear on what an employer and a university or research body may tell each other about a named graduate (US federal law first, then the states involved, which are not listed; Canada differs federally and by province) has no source in the RAG.

## Open questions

1. *Closed (Talent Development 7):* intake takes no part in stage 1 of `mgmt:journey/technical-team-placement`; it receives after the role holder decides the placement and the team admits the person by consensus, with no comparison (conflict 7).
2. **What crosses from universities.** Partly settled: a university graduates are hired from is a separate kind of party, and the relationship is handled in Talent Development (Experimentation & Innovation 11). Whether the row means a source of candidates (which would then reach Talent acquisition or Membership & hiring) or facts about a person is not recorded. No Management context-map row names universities.
3. *Closed (Talent Development 7):* the role holder decides the placement and the Technical Team admits by consensus, with no comparison (conflict 7). *Closed (open point P1, 9 December 2026):* a declined placement returns to `mgmt:capability/technical-team-placement` as an uncompleted placement (see Exceptions). *Closed (leftover L1, 9 December 2026):* `tech:capability/placed-person-admission` in Membership & hiring records the admission and the decline. *Closed (P-73, P-74, third open register):* no waiting period before a further ask that states what changed; a decline record is kept 2 years from the decline, or until 1 year after employment ends if later. *Closed (P-29, fourth open register, 11 December 2026):* a legal hold overrides the disposal (see Exceptions). *Closed (tech4-068):* a readiness finding cannot exist for a person declined at placement.
4. **What a graduate hire is,** and how intake differs from the receipt of any other placed new hire. The placement contract passes on only whether the person is a new hire or a developing employee; nothing says a new hire is marked as a graduate.
5. **Feedback on graduates.** Partly settled (Talent Development 11): feedback is given from Talent Development's facts, and to a research partner only after Management agreement and a research agreement; Research partnership coordination leaves stage 4 of `tech:journey/graduate-intake` unless a recorded research partnership exists (Experimentation & Innovation 11). What may be shared about a named graduate stays open.
6. **What an intake record holds and which steps are deterministic.** The Technical Team keeps no personnel records in this repository, and the employment record stays with the Management Team; what the team itself may record about an incoming graduate is not stated.
7. **Where intake ends and New-hire onboarding starts.** Both are used in stage 3 of `tech:journey/graduate-intake`; the Onboarding guide role's description runs "until a mentor and development plan are in place". When onboarding ends is open in the onboarding entry too (its open question 2).
8. **"Entry assessment" and "initial assessment".** The graph edge of the Capability assessor says "Entry assessment of graduate hires"; the glossary has "Initial assessment" (made after onboarding). Whether they are one thing is not recorded; the specification uses the glossary's term.
9. **Whether a placed graduate counts as a person in development** before a development plan exists (Technical glossary, *Person in development*), which bears on mentor capacity.
10. **Role question, parked:** who holds the Onboarding guide role is a role question for the Management domain map's open questions.
