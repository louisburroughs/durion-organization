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
---

# Graduate intake

Receives graduate hires coming from universities and the research community into onboarding. It receives; it hires nobody, places nobody and assesses nobody.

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
- **In `mgmt:journey/technical-team-placement`, stage 1,** "Identification of the person to place": the stage's roles are the People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) and the Talent pathway steward (`tech:role/talent-pathway-steward`). Neither role of this capability is named in that stage (Open questions 1).
- **In `tech:journey/graduate-intake`, stage 3,** "Graduate intake into onboarding": the Onboarding guide and the Capability assessor.

## How it is done

Candidate, from the graph: mode **AI-assisted**, secondary mode deterministic; provider **in-house**. Reason given there: "Relationships with universities and incoming graduates need a person; intake records and scheduling can follow fixed rules."

What an intake record holds, and which steps follow fixed rules, is not recorded (Open questions 6).

## Starts when

- Graduates from universities or the research community are hired for the Technical Team and placed in it (`tech:journey/graduate-intake`, trigger and stage 2, "Placement of the graduates in the Technical Team").
- In `mgmt:journey/technical-team-placement` the capability is used in stage 1, "Identification of the person to place", before the placement is agreed. What it does there is not recorded (Open questions 1).

## Ends when

Each graduate has entered onboarding with an assessment scheduled and an onboarding guide assigned (`tech:journey/graduate-intake`, outcome; a candidate journey). The welcome and the work in the lab environment are [New-hire onboarding](new-hire-onboarding.md); the assessment itself is [Capability assessment](capability-assessment.md).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Intake hires nobody.** The graduate arrives as a person taken on within corporate procedures ([Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), Management Team, draft). Hiring ends where the common shape ends; placement and what follows are separate journeys (Technical domain map, Decisions from review, 5 December 2026).
- **Intake places nobody and changes nothing about the employment.** Placement sits in Talent acquisition (Management domain map); [only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md).
- **Scheduling an assessment is not the assessment.** The assessment is the Capability assessor's judgement ([Capability assessment](capability-assessment.md)).

Not settled; each is an open question:

- The graduate arrives by placement without the Technical Team's own selection, or by the team's selection without a placement (Open questions 3).
- A person is put to intake who is a new hire but not a graduate hire; what makes a hire a graduate hire is not defined (Open questions 4).
- A university or research partner offers, or asks for, facts about a named graduate (Open questions 2 and 5).
- The graduate leaves, or the placement is withdrawn, before intake ends.

## Rules it depends on

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- "Hiring ends where the common shape ends" (Technical and Management domain maps, Decisions from review, 5 December 2026). A recorded decision; no catalog entry.
- "External parties always connect through an anti-corruption layer" (context-map design rules; Technical context map, section 3). Recorded; no catalog entry.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. Which facts about a placed graduate cross to the Technical Team is open on the Management side too (`mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people`, open question 3).

No rule was written for this capability: no domain map, decision or operating-model line states one. The operating model does not mention graduates or universities.

## Used by

- `mgmt:journey/technical-team-placement`, "Placing a person in the Technical Team", stage 1, Identification of the person to place. The specification and contract are written for this journey and for `tech:journey/graduate-intake`, on which its use rests.
- `tech:journey/graduate-intake`, "Bringing graduate hires into the Technical Team", stage 3, Graduate intake into onboarding (not taken through phase 5 yet).

## Specification

[`../specifications/graduate-intake.feature`](../specifications/graduate-intake.feature)

## Contract

[`../contracts/graduate-intake.md`](../contracts/graduate-intake.md) (draft). The hand-over of a placed person from Talent acquisition is the Management Team's cross-domain contract: [`talent-acquisition-to-onboarding-capability-assessment-placed-people`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-onboarding-capability-assessment-placed-people.md) (draft).

## Personal data

That a person is a graduate hire, where the person comes from, the assigned guide and the scheduled assessment are facts about an identifiable person. They are held where the work sits, in Onboarding & capability assessment, and never in this repository. The employment record stays in Employment & separation (Management Team).

No law is stated here. Which rules bear on what an employer and a university or research body may tell each other about a named graduate (US federal law first, then the states involved, which are not listed; Canada differs federally and by province) has no source in the RAG.

## Open questions

1. **What the capability does in stage 1 of `mgmt:journey/technical-team-placement`.** The stage identifies the person to place; the capability's description receives graduate hires into onboarding, which `tech:journey/graduate-intake` puts in stage 3, after the placement. No source says intake takes part in identifying whom to place. The contract is written for receipt after placement.
2. **What crosses from universities and the research community.** The external-party row carries "graduate hires" into this subdomain; the graph gives the hiring of the graduates to Talent acquisition. Whether the row means a source of candidates (which would then reach Talent acquisition or Membership & hiring, not this subdomain), a relationship kept here, or facts about a person, is not recorded. No Management context-map row names universities.
3. **Placement or the team's own selection.** Whether graduate hiring is driven by the Technical Team's own selection or by Management placement is not stated (gap, `tech:journey/graduate-intake`, stage 1; the same gap in `mgmt:journey/technical-team-placement`, stage 2). Needs agreement from `tech-team-management` and `mgmt-human-resources`.
4. **What a graduate hire is,** and how intake differs from the receipt of any other placed new hire. The placement contract passes on only whether the person is a new hire or a developing employee; nothing says a new hire is marked as a graduate.
5. **Feedback to the university or research partner.** No capability covers telling graduate sources how their graduates fared; whether to do so, and what may be shared without personal data, is undecided (gap, `tech:journey/graduate-intake`, stage 4).
6. **What an intake record holds and which steps are deterministic.** The Technical Team keeps no personnel records in this repository, and the employment record stays with the Management Team; what the team itself may record about an incoming graduate is not stated.
7. **Where intake ends and New-hire onboarding starts.** Both are used in stage 3 of `tech:journey/graduate-intake`; the Onboarding guide role's description runs "until a mentor and development plan are in place". When onboarding ends is open in the onboarding entry too (its open question 2).
8. **"Entry assessment" and "initial assessment".** The graph edge of the Capability assessor says "Entry assessment of graduate hires"; the glossary has "Initial assessment" (made after onboarding). Whether they are one thing is not recorded; the specification uses the glossary's term.
9. **Whether a placed graduate counts as a person in development** before a development plan exists (Technical glossary, *Person in development*), which bears on mentor capacity.
10. **Role question, parked:** who holds the Onboarding guide role is a role question for the Management domain map's open questions.
