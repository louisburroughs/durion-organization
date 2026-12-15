---
id: mgmt:catalog/capability/role-competency-definition
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/role-competency-definition]
sources:
  - ontologies/management/knowledge-graph/graph.yaml (mgmt:capability/role-competency-definition; mgmt:journey/new-role-request; mgmt:journey/role-and-pay-framework-publication)
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - mgmt:catalog/capability/role-and-pay-frameworks
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
---

# Role competency definition

Defines the competencies each published role requires, as part of the role frameworks teams hire within.

The Management domain map names the roles and their base pay; it does not name competencies. Here "role" means a published role that a person is hired into (Management glossary, "Published role"), not a candidate role in a role map.

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The base pay rate of a role and its publication sit in the same subdomain, in [Role and pay frameworks](role-and-pay-frameworks.md). Assessing a person against the competencies does not sit here: the graph relates the capability to the Technical Team's Onboarding & capability assessment ("assessment of capability against the role competencies") and Advancement & transfer pathways ("definition of advancement criteria against the role competencies"), and to Business Support's Candidate screening support ("use of the competencies in screening criteria").

## Roles

- Accountable: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing: Reward and retention specialist (alignment of competencies with reward and advancement signals).
- In the journey *Defining and publishing roles and base pay* (stage 2), the Technical Team's Talent pathway steward takes part, with that team's Technical skills framework.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft competencies for each published role; a role holder approves them because teams hire against them.

## Starts when

- Workforce planning has identified a role the company needs, or a published role is to be revised (`mgmt:journey/role-and-pay-framework-publication`, stages 1 and 2).
- In `mgmt:journey/new-role-request`: a team has described a need for a role it does not find in the published role framework (stage 1). The need is first matched against the existing roles (stage 2); a new role is defined only where none fits (stage 3). A team may request a role that is not published, and the Management Team decides (steward survey Human Resources 12).
- In the Technical Team's and Business Support's journeys the capability is used, not started: the competencies are read (`tech:journey/technical-skills-framework-upkeep`, stages 1 and 5; `bss:journey/candidate-screening-request`, stage 2).

## Ends when

The role has a competency definition, approved by the accountable role, that is part of the role frameworks teams hire within. In `mgmt:journey/new-role-request` the outcome of the journey is: the role is published with its competencies and base pay, or the team is told which existing role fits. Pricing and publication are done in Role and pay frameworks, not here.

## Exceptions

Settled by the graph's candidate mode:

- Drafted competencies are not approved: they do not stand as the role's competencies.

Settled by recorded decisions (steward survey Human Resources 12):

- Competencies are published with each role, as part of the role and pay frameworks in Talent acquisition.
- A team may request a role that is not published; the Management Team decides. How fast it is answered is not decided.
- The Technical Team's skills framework is read here and must fit the competencies; where they differ, the competencies prevail.
- Announcements follow publication and name nobody.

Not settled by any recorded decision; each is an open question:

- The need a team describes fits an existing published role. The journey's outcome says the team is told which role fits; how "fits" is judged, and what the team may do if it disagrees, is not recorded.
- A role's competencies change while a vacancy for the role is open or screening is under way (see also `mgmt.undecided.vacancy-withdrawn-or-changed`).
- A published role has no competencies defined yet.

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): points 1 and 2, the Management Team determines the roles and the frameworks are kept in Talent acquisition and published on the company intranet. The policy does not mention competencies.
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team): defining what a role requires selects nobody.
- [Screening is advisory](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md) and [People-practice materials follow Management frameworks](../../../business-support/knowledge-catalog/policies/people-practice-materials-follow-management-frameworks.md) (Business Support Team).
- No rule on role competencies is stated in a domain map, a "Decisions from review" row or the operating model, so no policy was written. See Open questions.
- Equal-employment obligations on what may be required of a person in a role: not in the catalog and no source in the RAG. See Open questions.

## Used by

- `mgmt:journey/new-role-request`, "Adding a role a team needs": stage 2, "Matching against existing roles", and stage 3, "Definition and pricing of the new role".
- `mgmt:journey/role-and-pay-framework-publication`, stage 2, "Definition of role competencies".
- `bss:journey/candidate-screening-request`, stage 2, "Agreement of screening criteria with the team".
- `tech:journey/technical-skills-framework-upkeep`, stage 1, "Intake of role frameworks and competencies", and stage 5, "Alignment check with the Management Team".

## Specification

[`../specifications/role-competency-definition.feature`](../specifications/role-competency-definition.feature)

## Contract

[`../contracts/role-competency-definition.md`](../contracts/role-competency-definition.md) (draft)

## Open questions

1. Partly closed (steward survey Human Resources 12): a team may request a role and the Management Team decides. How fast a request is answered is open (gap on `mgmt:journey/new-role-request`, stage 4).
2. How a described need is matched against existing roles: what "fits" means, and whether the team or the Management Team has the last word on it. A match that the team does not accept touches "hiring decisions stay with the teams" (Management domain map, Human Resources).
3. **Closed** (steward survey Human Resources 12): competencies are published with each role. The context-map row to Business Support ("Role and pay frameworks out") carries them, and the cross-domain contract for that row needs the competencies added to its Exposed table; the policy [Published roles and base pay](../policies/published-roles-and-base-pay.md) still names roles and base pay only.
4. **Closed** (steward survey Human Resources 12): a role is published with its competencies.
5. Whether a team's role description and Business Support's screening criteria must stay within the published competencies (Business Support, Screening criteria definition, open question 2, which asks for agreement from this domain). Not decided; nothing here assumes it.
6. **Closed** (steward survey Human Resources 12): the skills framework is read and must fit the competencies.
7. What a competency definition holds (skills, levels, responsibilities, qualifications) is not recorded.
8. Whether the Management Team agrees competencies by consensus, as the publication journey has for the frameworks (stage 5), or the accountable role's approval is enough.
9. No context-map row carries the competencies to the Technical Team's Onboarding & capability assessment or Advancement & transfer pathways, or to Business Support's Candidate screening support, and none carries a team's request for a role to Talent acquisition.
10. Outside evidence is missing on what the law allows an employer to require of a person in a role, and on how role requirements bear on pay classification (US federal and the states involved, which are not listed; then Canada). No legal point is stated in this entry.
