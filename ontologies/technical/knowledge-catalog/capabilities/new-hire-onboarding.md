---
id: tech:catalog/capability/new-hire-onboarding
status: accepted
steward: tech:role/onboarding-guide
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/new-hire-onboarding]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; scope decision "Production operations"; Decisions from review, lab environments)
  - ontologies/technical/domain-models/context-map.md (Management Team, "new hires placed"; Onboarding & capability assessment to Mentoring & skill growth)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition)
  - ontologies/management/domain-models/context-map.md (Technical Team and Talent acquisition)
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
---

# New-hire onboarding

Welcomes new hires and developing employees placed in the Technical Team and gets them working in its lab environment.

Decided 7 December 2026 (Technical steward survey): the order is employment, then placement proposed, then the Technical Team admits the person by consensus, then graduate intake and onboarding; a developing employee is proposed by themselves or their team, with their consent (Talent Development 7). Granting a newly placed person access to the lab sits in Identity & access management; the person joins an existing tools-development sandbox, and the request is part of Sandbox provisioning (Talent Development other 14).

## Where it sits

Onboarding & capability assessment subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The employment of the person, and the placement in the Technical Team, sit with the Management Team in Talent acquisition (Management domain map, Human Resources).

## Roles

- Accountable: Onboarding guide (`tech:role/onboarding-guide`).
- Contributing: Capability assessor (`tech:role/capability-assessor`; initial capability assessment during onboarding); Talent pathway steward (`tech:role/talent-pathway-steward`; mentor assignment at the end of onboarding).
- In the journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`, stage 9), the Management Team's People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) hands the employee to the team and the Onboarding guide receives them.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: welcoming someone and building trust needs a person; lab access and setup steps can be scripted.

## Starts when

The Management Team hands a new hire to the Technical Team as an employee for onboarding (`mgmt:journey/new-hire-employment`, stage 9; `mgmt:catalog/contract/new-hire-intake`, guarantee 6), or a developing employee is proposed for the Technical Team by themselves or their team, with their consent (both context maps: "new hires placed"; "New hires and developing employees placed in the Technical Team"); in either case only once the Technical Team has admitted the person by consensus (Talent Development 7). In the graph, admission is stage 1 of `tech:journey/new-hire-onboarding-and-assessment` (`tech:capability/placed-person-admission`).

## Ends when

The person works in an existing sandbox of the Technical Team's lab environment (graph description; `tech:journey/new-hire-onboarding-and-assessment`, stage 3; Talent Development other 14) and passes on to capability assessment in the same subdomain (stage 4). The lab environment is the Technical Team's own non-production tools-development sandboxes (Technical domain map, scope decision "Production operations").

Whether onboarding ends there or only when a development plan and a mentor are in place is open: see Open questions, 2.

## Exceptions

Settled by a recorded decision (Technical steward survey, 7 December 2026):

- A person whose placement the role holder has decided (no further selection) but whom the Technical Team has not admitted by consensus, with no comparison, is not onboarded and is not a member (Talent Development 7; conflict 7). Decided 9 December 2026 (open point P1): a declined placement returns to `mgmt:capability/technical-team-placement` (Talent acquisition) as an uncompleted placement; the role holder decides again, and the person's employment is unchanged. No applicant record is created and the person is not put on a Technical journey. For a developing employee proposed by themselves or their team, the person is told of the decline and their own team's route continues as before. The admission and the decline are recorded in `tech:capability/placed-person-admission` (leftover L1, 9 December 2026); a decline never starts onboarding or a development plan, and Capability assessment and Development planning begin only after an admission. A declined person is not marked unfit, and the decline record is the team-level reason only, not a profile of the person (leftover L2).
- A hire the Technical Team selected itself in its own hiring skips placement and is onboarded on the team's own selection (Management steward survey, Human Resources 8). The same decision says a placed person needs no further team selection; whether admission by consensus is such a selection is left to the steward.
- Lab access is not granted here: it is granted in Identity & access management on a request made as part of Sandbox provisioning, and the person joins an existing sandbox (Talent Development other 14). Needs agreement from `bss-data-management-security`.

Not settled; each is an open question:

- The person is handed over before devices and accounts are provided (`mgmt:journey/new-hire-employment`, stage 8 comes before stage 9; nothing says whether onboarding waits).
- No lab environment is ready for the person.
- The person leaves, or the placement ends, before onboarding ends.

Settled by the domain map:

- Onboarding gives the person no work in production: the Technical Team runs nothing in production (Technical domain map, purpose and scope decision "Production operations").

## Rules it depends on

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): the person arrives as an employee taken on under it.
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): onboarding changes nothing about the person's employment.
- "Practices and tooling, not execution. The Technical Team runs nothing in production." (Technical domain map, purpose). Recorded, but no catalog entry was written: the rule belongs to the whole team, not to Talent Development. See Open questions, 6.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry; its reach over what the Technical Team may be told about a placed person is unclear. See Open questions, 4.

## Used by

- `mgmt:journey/new-hire-employment`, stage 9, "Handover to the team for onboarding".
- `mgmt:journey/technical-team-placement`, stage 4, "Onboarding and capability assessment in the Technical Team".
- `tech:journey/new-hire-onboarding-and-assessment`, stage 3, "Welcome and introduction to the lab environment".
- `tech:journey/graduate-intake`, stage 3, "Graduate intake into onboarding".
- Also, per the graphs: `bss:journey/person-access-lifecycle` (stage 2), `bss:journey/new-member-method-introduction` (stage 1), `bss:journey/onboarding-feedback-training` (stage 2) and `pt:journey/new-member-integration` (stage 2).

## Specification

[`../specifications/new-hire-onboarding.feature`](../specifications/new-hire-onboarding.feature)

## Contract

[`../contracts/new-hire-onboarding.md`](../contracts/new-hire-onboarding.md) (draft)

## Open questions

1. *Closed (Talent Development 7):* placement alone does not make a member; the team admits by consensus, with no comparison, after the role holder decides the placement (conflict 7), and onboarding follows. *Closed (leftover L1, 9 December 2026):* `tech:capability/placed-person-admission` in Membership & hiring records the admission and the decline. Still open: the context-map row, for the cartographer.
2. When onboarding ends. The capability's description ends it when the person works in the lab environment; the Onboarding guide role's description runs "until a mentor and development plan are in place"; the graduate-intake journey's outcome has "an assessment scheduled and an onboarding guide assigned". No source settles it, so no state model was written.
3. What the Management Team hands over at stage 9 (which facts about the person, in what form). `mgmt:catalog/contract/new-hire-intake` leaves the same point open on its side, and its cross-domain contract covers Product Teams only; no cross-domain contract carries the context-map row "new hires placed" to the Technical Team.
4. How far "Personal data stays inside this domain" (Human Resources) reaches: which facts about a placed person the Technical Team may hold during onboarding, and where it holds them.
5. Whether onboarding waits for devices and accounts (stage 8), and what the Onboarding guide does when they are missing on the first day.
6. Hand-overs with no context-map row: the admission from Membership & hiring (Team Management); the lab environment from Tools-development sandboxes (Experimentation & Innovation); lab access from Identity & access management (Business Support; Talent Development other 14); onboarding materials from Business Support's people-practice training and materials; the onboarded person passing to Responsibilities & TMLUs (Team Management) for first responsibilities and a first TMLU. The Technical journey map shows each; no context map carries them.
7. No time limit, checklist or content for onboarding is recorded anywhere. Lab access is granted in Identity & access management (Talent Development other 14); its rules are Business Support's.
8. Whether anything is reported back to the Management Team when onboarding ends. Nothing is recorded.
9. No outside evidence has been gathered. Whether any US federal or state rule, or a Canadian federal or provincial one, bears on what must happen on or before an employee's first day beyond what the Management Team's capabilities cover is not in the RAG (see the run notes, `evidence_needed`).
