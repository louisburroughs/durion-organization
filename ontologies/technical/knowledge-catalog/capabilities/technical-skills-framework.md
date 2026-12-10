---
id: tech:catalog/capability/technical-skills-framework
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/technical-skills-framework]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (tech:capability/technical-skills-framework; tech:journey/technical-skills-framework-upkeep)
  - ontologies/technical/domain-models/domain-map.md (Talent Development)
  - ontologies/technical/domain-models/context-map.md (Talent Development links; Management Team)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review, "How are roles and base pay set?")
  - ontologies/management/domain-models/journey-map.md (Defining and publishing roles and base pay)
  - mgmt:catalog/capability/role-competency-definition
  - mgmt:catalog/contract/role-competency-definition
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
---

# Technical skills framework

Describes the technical skills and levels that capability assessments, development plans and advancement criteria for people placed in the Technical Team are measured against.

The capability is a proposal in the graph (`basis: proposal`). The Technical domain map names onboarding, capability assessment and "clear criteria and paths to advance"; it does not name a skills framework. The framework describes skills and levels, not people.

## Where it sits

Onboarding & capability assessment subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates the capability to Advancement & transfer pathways in the same domain ("use of the framework in advancement criteria") and to the Management Team's Talent acquisition ("the role frameworks the skills framework must fit"). The roles a person is hired into, their competencies and their base pay do not sit here: they sit with the Management Team in Talent acquisition ([Role competency definition](../../../management/knowledge-catalog/capabilities/role-competency-definition.md); Role and pay frameworks). Assessing a person against the framework sits in Capability assessment (`tech:capability/capability-assessment`), in the same subdomain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Capability assessor (`tech:role/capability-assessor`).
- Contributing: Talent pathway steward (`tech:role/talent-pathway-steward`; alignment of skill levels with the advancement and transfer criteria); Mentor (`tech:role/mentor`; practitioner input on skills and levels).
- In the journey *Defining and publishing roles and base pay* (`mgmt:journey/role-and-pay-framework-publication`, stage 2), the role named for the Technical Team is the Talent pathway steward, beside the Management Team's People and pay framework steward and Reward and retention specialist. The accountable role of this capability is not named in that stage: see Open questions, 8.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft and maintain skill and level descriptions; a role must approve them because assessments and advancement depend on them.

## Starts when

- A change in the Management Team's role frameworks or competencies, or new technical practices from the lab, calls for the skills and levels to be revised (trigger of `tech:journey/technical-skills-framework-upkeep`; a candidate journey).
- In `mgmt:journey/role-and-pay-framework-publication`, stage 2, "Definition of role competencies": the framework is used beside Role competency definition. The Management contract takes it as an input "when the role is a technical one" (`mgmt:catalog/contract/role-competency-definition`, Inputs). Whether the stage only reads the framework as it stands, or also starts a revision of it, is not recorded: see Open questions, 2.
- In the Technical Team's other journeys the framework is read, not started (see Used by).

## Ends when

The skill and level descriptions, approved by the accountable role, are the framework that capability assessments, development plans and advancement criteria are measured against (graph description and mode reason). The outcome of the upkeep journey is "a current technical skills framework, consistent with the published role frameworks, is in use".

Whether the framework stands on the Capability assessor's approval alone, or only after the team's own consensus (upkeep journey, stage 4) or the Management Team's agreement (stage 5, a recorded gap), is open: see Open questions, 1 and 3.

## Exceptions

Settled by the graph's candidate mode (nothing else is settled):

- Drafted or revised skill and level descriptions are not approved: they do not stand as the framework, and what was approved before stays as it was.

Settled by the Management domain map:

- The framework determines no role a person is hired into and no base pay: the Management Team determines both (Decisions from review, "How are roles and base pay set?").

Settled by the Technical steward survey, 7 December 2026:

- The technical skills framework and the Management Team's role and pay framework are drafted in parallel, and neither waits for the other; it is the publication of the advancement criteria, not the framework, that reads the published role and pay framework as a precondition (Talent Development 2). Needs agreement from `mgmt-human-resources`.

Not settled by any recorded decision; each is an open question:

- The framework and the Management Team's role competencies say different things. *Decided (Management steward survey, Human Resources 12):* competencies are published with each role in Talent acquisition, and the skills framework is read against them and must fit them, so a revision that does not fit is not approved and the competencies stand (`mgmt.undecided.competencies-and-technical-skills-framework` is no longer used here and is retired, with no replacement, by Q-043 of the second confirmation cycle, 10 December 2026; the gap in `tech:journey/technical-skills-framework-upkeep`, stage 5, is settled).
- No framework has been approved yet when a person is to be assessed. (When role competencies for a technical role are to be defined, neither framework waits for the other: Talent Development 2.)
- The framework is revised while a person's assessment, development plan or advancement review rests on the earlier version.
- The team does not reach consensus on a revision (upkeep journey, stage 4).

## Rules it depends on

- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): point 1, the Management Team determines the roles and their base pay. The framework sets neither. The policy does not mention competencies or skills.
- "Clear criteria and paths to advance" (Technical domain map, Advancement & transfer pathways) and the safeguard "enough experienced mentors, and clear advancement and transfer criteria" (Technical domain map, Talent Development; operating model, `mgmt:rag/organizational-operating-model`, a working draft). Recorded for the criteria, not for a skills framework; no catalog entry was written.
- "Personal data stays inside this domain" (Management domain map, Human Resources). The framework holds no fact about a person, so it is not touched; the rule bears on the assessments measured against it, which sit in Capability assessment.
- No rule on a technical skills framework is stated in a domain map, a "Decisions from review" row or the operating model, so no policy or invariant was written. See Open questions.

## Used by

- `mgmt:journey/role-and-pay-framework-publication`, stage 2, "Definition of role competencies".
- `tech:journey/technical-skills-framework-upkeep`, stage 3, "Revision of skills and levels".
- `tech:journey/new-hire-onboarding-and-assessment`, stage 4, "Initial capability assessment".
- `tech:journey/developing-employee-placement`, stage 3, "Reassessment of capabilities".
- `tech:journey/advancement-criteria-setting`, stage 1, "Drafting of criteria from the skills framework".
- `tech:journey/candidate-request-from-receiving-team`, stage 2, "Matching of ready members against the need".

## Specification

[`../specifications/technical-skills-framework.feature`](../specifications/technical-skills-framework.feature)

## Contract

[`../contracts/technical-skills-framework.md`](../contracts/technical-skills-framework.md) (draft)

## Open questions

1. Partly settled (Talent Development 2): the two frameworks are drafted in parallel and neither waits; the existing `parallel_with` edge in the graph holds. Which prevails where the framework and the role competencies differ is decided: the framework must fit the published competencies (Human Resources 12). Still open: whether the Management Team must agree the technical skills framework, or only be informed (Role competency definition, open question 6).
2. Partly settled (Talent Development 2): stage 2 of *Defining and publishing roles and base pay* runs in parallel with the framework's own drafting and does not wait for it. Whether that stage may start a revision of the framework is not recorded, and no scenario covers one.
3. Whether the framework stands on the accountable role's approval, or needs the Technical Team's consensus first (upkeep journey, stage 4, a candidate). The graph's mode reason says only "a role must approve them".
4. What the framework holds (which skills, how many levels, how a level is described) is not recorded. Nothing here assumes it.
5. Whether the framework covers only people placed in the Technical Team (graph description), or also technical roles in Product Teams and Business Support, whose competencies the Management Team defines. The transfer journeys use it to match members to another team's need.
6. No context-map row carries the framework to Talent acquisition (Management Team), the role frameworks and competencies from Talent acquisition into Onboarding & capability assessment, or new practices from Packaging & dissemination and Technical standards into it. The only Management row at this subdomain is "new hires placed". No cross-domain contract was written.
7. What happens to assessments, development plans and advancement criteria that rest on an earlier version when the framework is revised, and whether earlier versions are kept.
8. The Management journey names the Talent pathway steward for the Technical Team in stage 2, and the graph makes the Capability assessor accountable for the framework. Which role takes part in the definition of role competencies is a role question; roles are candidates.
9. Where the framework is published and who may read it (members, Product Teams, Business Support) is not recorded. The advancement criteria drafted from it have the same gap (`tech:journey/advancement-criteria-setting`, stage 5).
10. No outside evidence has been gathered. Whether any US federal or state rule, or a Canadian federal or provincial one, bears on skill and level descriptions used to assess and advance employees (for example equal-employment rules on selection and promotion criteria) is not in the RAG, and the US states involved are not listed. No legal point is stated in this entry (see the run notes, `evidence_needed`).
