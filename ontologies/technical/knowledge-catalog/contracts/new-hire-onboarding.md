---
id: tech:catalog/contract/new-hire-onboarding
status: accepted
steward: tech:role/onboarding-guide
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/new-hire-onboarding
graph_nodes: [tech:capability/new-hire-onboarding]
sources:
  - tech:catalog/capability/new-hire-onboarding
  - tech:catalog/specification/new-hire-onboarding
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-021)
---

# New-hire onboarding: capability contract

Promises a new hire or developing employee whose placement in the Technical Team the role holder decided and whom the team has admitted by consensus, with no comparison, and the Management Team that employs them, that the person is welcomed, works in an existing tools-development sandbox of the team's non-production lab environment and passes on to capability assessment, and that onboarding changes nothing about the person's employment.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The employee, handed to the team | That the person is employed by Durion and handed to the Technical Team for onboarding. *Proposed:* Open: which further facts are handed over (entry, open question 3) | Talent acquisition (Management Team); held there | yes | always |
| The proposed placement in the Technical Team | That the person's placement in the Technical Team is proposed, and whether as a new hire or as a developing employee; a developing employee is proposed by themselves or their team, with their consent (Talent Development 7) | Talent acquisition (Management Team); held there | yes | for a person placed by the Management Team; a hire the Technical Team selected itself skips placement (Human Resources 8) |
| The team's own selection | That the Technical Team selected the person in its own hiring (`tech:journey/member-hiring`), so the person skips placement (Human Resources 8) | Membership & hiring (Technical Team) | yes | for a hire the team selected itself |
| The team's admission | That the Technical Team has admitted the person by consensus (Talent Development 7). On the context-map row "admission by consensus", recorded in `tech:capability/placed-person-admission` (leftover L1) | Membership & hiring (Technical Team) | yes | for a person placed by the Management Team |
| *Proposed.* That devices and accounts are provided | A fact about the person's equipment and accounts | Workplace technology support (Management Team) | yes | Open (entry, open question 5) |
| Lab access for the person | That access to an existing tools-development sandbox has been granted, on a request made as part of Sandbox provisioning (Talent Development other 14) | Identity & access management (Business Support Team) | yes | always |
| A lab environment for the person | That an existing tools-development sandbox is ready for the person to join; no new sandbox is set up (Talent Development other 14) | Tools-development sandboxes (Technical Team) | no | always |
| *Proposed.* Onboarding materials | Published training and materials for onboarding new members | People-practice training and materials (Business Support Team) | no | Open: the Technical journey map uses them; no rule requires them |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The onboarded person | That the person has been welcomed and works in the lab environment | Onboarding & capability assessment (capability assessment; the Capability assessor role); held in Onboarding & capability assessment. *Proposed:* Open: what is held and where (entry, open question 4) | yes |
| *Proposed.* The end of onboarding, for mentor assignment | That onboarding has ended for the person | Talent pathway steward (graph: "Mentor assignment at the end of onboarding") | yes |
| The onboarded person, for first responsibilities and TMLU | That the person is onboarded; the first TMLU stage is Responsibilities & TMLUs' own, and takes the development plan and the mentor match (Talent Development 9). No context-map row carries it (entry, open question 6) | Responsibilities & TMLUs (Technical Team) | yes |

## Preconditions

1. The person is an employee of Durion and has been handed to the team (`mgmt:capability/new-hire-intake`, its contract's guarantee 6; `mgmt:journey/new-hire-employment`, stage 9). A developing employee is already employed.
2. The person's placement in the Technical Team has been proposed (`mgmt:capability/technical-team-placement`; context-map row "new hires placed"), and the Technical Team has admitted the person by consensus (specification, "A person placed but not admitted is not onboarded"; Talent Development 7). Placement alone does not make the person a member. A hire the Technical Team selected itself in its own hiring skips placement: the team's own selection holds in place of a proposed placement and admission (specification, "A hire the Technical Team selected itself is onboarded without a placement"; Human Resources 8).
3. A lab environment is ready for the person: an existing tools-development sandbox, with access granted in Identity & access management on a request made as part of Sandbox provisioning (`tech:capability/sandbox-provisioning`; specification, "Lab access is granted outside onboarding"; Talent Development other 14).

## Guarantees

1. A new hire handed to the team is welcomed into the Technical Team ("A new hire admitted by the Technical Team is welcomed and works in its lab environment").
2. The person works in the Technical Team's lab environment (same scenario).
3. A developing employee placed in the Technical Team is welcomed and set to work in the same way ("A developing employee admitted by the Technical Team is welcomed in the same way").
4. The lab environment is the team's own non-production tools-development sandboxes, and onboarding never gives the person work in production ("Onboarding gives no work in production").
5. When the welcome and the introduction to the lab environment are complete, the person passes on to capability assessment ("An onboarded person passes on to capability assessment").
6. Onboarding never makes, changes or ends the person's employment or placement; both remain as the Management Team set them ("Onboarding leaves the person's employment with the Management Team").
7. No person is onboarded whom the Technical Team has not admitted by consensus or selected itself in its own hiring ("A person placed but not admitted is not onboarded"; "A hire the Technical Team selected itself is onboarded without a placement"; Talent Development 7; Human Resources 8).
8. Onboarding grants no access and sets up no sandbox: the person joins an existing tools-development sandbox, and access is granted in Identity & access management ("Lab access is granted outside onboarding"; Talent Development other 14).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Onboarding is asked for a person who has not been handed to the team as an employee | `tech.not-ready.person-not-handed-over` | Onboarding does not start | Waits for the hand-over from Talent acquisition (`mgmt:catalog/contract/new-hire-intake`, guarantee 6) |
| The person's placement has been decided and the Technical Team has not admitted the person by consensus | `tech.not-ready.person-not-admitted-by-team` | Onboarding does not start (guarantee 7) | Leaves the admission to the team's consensus in Membership & hiring |
| *Proposed.* No lab environment is ready for the person, or access has not been granted | `tech.not-ready.lab-environment-not-available` | The person is not recorded as working in the lab environment | Asks, as part of Sandbox provisioning (`tech:capability/sandbox-provisioning`), for the person to join an existing sandbox; access is granted in Identity & access management; tries again |
| *Proposed.* The person is handed over before devices and accounts are provided | `tech.undecided.devices-or-access-not-provided` | Open: whether onboarding waits | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The person leaves, or the placement ends, before onboarding ends | `tech.withdrawn.person-left-during-onboarding` | Open; guarantee 6 still holds: onboarding does not end the employment | Open (entry, Exceptions) |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 1 (the person arrives as an employee taken on under it).
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6.
- "The Technical Team runs nothing in production" (Technical domain map; no catalog entry yet): guarantee 4.
- Technical steward survey decisions of 7 December 2026: Talent Development 7 (precondition 2, guarantee 7), Talent Development other 14 (precondition 3, guarantee 8).
- Management steward survey decision of 7 December 2026: Human Resources 8 (a hire the Technical Team selected itself skips placement; precondition 2, guarantee 7).

## Related capabilities

Edges to other capabilities of `mgmt:journey/new-hire-employment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire onboarding | requires | New-hire intake (`mgmt:capability/new-hire-intake`) | Precondition 1 holds only because intake hands the person back to the team as an employee (its guarantee 6; journey stage 9) |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | precedes | New-hire onboarding | Order only: provision of devices and accounts is stage 8, the hand-over for onboarding stage 9; the Technical journey has the same order (stages 2 and 3) |
| Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`) | precedes | New-hire onboarding | As above |
| Access provisioning (`bss:capability/access-provisioning`) | precedes | New-hire onboarding | As above |

Outside this journey, and so not reported as edges: Technical Team placement (`mgmt:capability/technical-team-placement`, precondition 2), the Technical Team's admission by consensus (precondition 2; `tech:capability/placed-person-admission`, Membership & hiring, on the context-map row "admission by consensus"), Sandbox provisioning (`tech:capability/sandbox-provisioning`, precondition 3) and Capability assessment (`tech:capability/capability-assessment`, guarantee 5).

## Links

- Capability entry: [`../capabilities/new-hire-onboarding.md`](../capabilities/new-hire-onboarding.md)
- Specification: [`../specifications/new-hire-onboarding.feature`](../specifications/new-hire-onboarding.feature)
- Rules: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Technical domain map, scope decision "Production operations" and Decisions from review, "Lab environments"; Technical steward survey, 7 December 2026, Talent Development 7 and other 14
- Cross-domain contracts it relies on: none exists. The context-map row "new hires placed" (Talent acquisition, Management Team, into Onboarding & capability assessment) has no cross-domain contract; Talent acquisition owns what is exposed, so it is the Management Team's to write. The capability contract on the other side is [`new-hire-intake`](../../../management/knowledge-catalog/contracts/new-hire-intake.md).

## Open questions

1. *Closed (Talent Development 7):* employment, then placement proposed, then the Technical Team admits by consensus, then graduate intake and onboarding. The code for an undecided choice between placement and own selection is retired (tech-021). The admission is recorded in `tech:capability/placed-person-admission` (Membership & hiring; leftover L1) and comes here on the context-map row "admission by consensus". A hire the Technical Team selected itself skips placement (Human Resources 8). Human Resources 8 also says that a placed person needs no further team selection; whether the Technical Team's admission by consensus (Talent Development 7) is such a selection is not settled and is left to the steward.
2. When onboarding ends (entry, open question 2): guarantee 5 follows the capability's description and the Technical journey's stages; the Onboarding guide role's description reaches further.
3. What is handed over about the person, and what the Technical Team may hold (entry, open questions 3 and 4). `mgmt:catalog/contract/new-hire-intake` names its output "The employee, handed back to the team" for Membership & hiring (Product Team) only; nothing names the Technical Team's receiving subdomain there.
4. Hand-overs with no context-map row (entry, open question 6): the lab environment, the onboarding materials, and the onboarded person itself to Responsibilities & TMLUs. The admission ("admission by consensus") and lab access ("Lab access granted to an existing sandbox", Business Support table) now have rows.
5. The mode is AI-assisted with a deterministic secondary mode; which steps are scripted is not recorded, so the contract promises none.
