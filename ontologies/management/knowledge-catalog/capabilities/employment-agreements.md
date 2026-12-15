---
id: mgmt:catalog/capability/employment-agreements
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/employment-agreements]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
---

# Employment agreements

Prepares, issues and maintains the employment agreements between the corporation and its employees. The agreement is with the corporation, not with a team; the team's own agreement with its member is the Team Member Letter of Understanding (TMLU), which is a different document.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The selected hire reaches it from Talent acquisition.

## Roles

- Accountable: Employment and separation officer (`mgmt:role/employment-and-separation-officer`).
- Contributing: People and pay framework steward (role and base-pay terms from the published frameworks).
- In the hiring journey, the team's Membership coordinator (Product Team) hands over the selected hire.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: agreements can be generated from approved templates; a person approves and signs for the corporation, which may be required by law (jurisdiction to check).

## Starts when

- A team's selected hire is handed over for employment (`pt:journey/member-hiring`, stage 6).
- An employee's role, pay or other agreed terms change and the agreement must be updated (Management journey map: record changes, moves between teams, pay changes).

## Ends when

For a new hire: an employment agreement between the corporation and the person is in force, carrying the published role and its base pay. For an existing employee: the agreement reflects the changed terms. The agreement is maintained for as long as the employment lasts.

## Exceptions

- A team removes the member from the team. The agreement continues: team removal does not terminate employment.
- The selected person does not accept the agreement. The handling is not recorded (open question).
- The employee is outside the US. The same hiring and pay model applies, with base pay from the corporate headquarters' market there; the agreement's legal form in that country is not recorded (open question).

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): the agreement carries the published role and rate.
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team).
- "The TMLU supplements employment agreements and company policies" (operating model, TMLU section). It rests on the operating model only, which is evidence and a working draft; the TMLU procedures sit in Governance, so no entry was written here. See Open questions.

## Used by

- `pt:journey/member-hiring`, stage 6, "Hand-over of the selected hire for employment".
- `mgmt:journey/new-hire-employment`, stage 5, "Preparation and signature of the employment agreement".
- Also, per the journey maps: updates of the agreement after a record change, a move between teams or a pay change (Management); intake of the people chosen when a team is rebuilt (Management); the Management Team's, Business Support's and the Technical Team's own hiring. Business Support's graph also names it as the source of employment agreements carrying intellectual-property terms.

## Specification

[`../specifications/employment-agreements.feature`](../specifications/employment-agreements.feature)

## Contract

[`../contracts/employment-agreements.md`](../contracts/employment-agreements.md) (draft)

## Open questions

1. **Who signs the employment agreement for the corporation.** Not decided; the list of who may sign for or bind the company sits with Governance (gap in `mgmt:journey/new-hire-employment`, stage 4).
2. Who makes the offer and how the offer relates to the agreement. *Decided (4 December 2026):* the Management Team, in Talent acquisition, makes the offer on the team's selection; it carries the published role, its base pay and the published conditions of employment (Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?"). The offer is a capability of its own, [Offer of employment](offer-of-employment.md), made before the agreement and not replacing it; the agreement is still prepared only for an approved hire. The order is decided (open register mgmt-094: conditional offer first). Still open: whether an accepted conditional offer is in law an agreement that might have to be undone (that entry, open questions 1 and 2). The Technical Team journey map still records the gap.
3. Who approves the agreement templates, and where legal judgement on them comes from. The domain map says the Management Team gets legal advice from a third-party expert service; the graph marks this capability in-house.
4. Which terms the agreement carries beyond role and base pay (for example intellectual-property terms, which Business Support's graph expects, and work location, which is recorded in Employment & separation).
5. Whether profit sharing is referred to in the agreement or only in the TMLU and the team's bonus structure.
6. A rule entry for "the TMLU supplements employment agreements": it belongs with the TMLU procedures in Governance (mgmt-strategy-governance) and rests on the operating model only.
7. The lifecycle of an agreement (prepared, issued, signed, amended, ended) is not described in the sources, so no state model was written.
8. Outside evidence is missing for what US federal and state law requires of an employment agreement and its related notices, and where Canada differs: see the phase 5 notes.
