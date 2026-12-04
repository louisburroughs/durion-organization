---
id: tech:domain-model/competency-questions
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Technical Team: competency questions

Questions the ontology must be able to answer ([guide 6](../../../guidelines/product-ontology/06-quality.md), "Competency questions"; [how-to](../../../guidelines/product-ontology/08-how-to-build.md) step 20). A question it cannot answer is a gap to fill. Test against them before a release, and add a question whenever a person or an agent asks something the ontology could not answer (how-to step 21).

The questions below are for the journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`), for the Technical Team's part of it (stage 1, `tech:capability/hiring-within-corporate-procedures`; stage 9, `tech:capability/new-hire-onboarding`), proposed and tested by the `tech-team-management` domain agent on 4 December 2026 against the graphs, the catalog and the tool designs as they stood that day. They are **Proposals**: none is agreed. Each answer was read from the graph, the catalog or the tools files, not from outside knowledge. Nothing was fixed during the test; the entries below record what it found.

Result on 4 December 2026: **2 answered, 3 partly, 1 not** (of 6).

## `tech-employment-01` What must be true before the Technical Team hands a person it has selected over to the Management Team for employment?

- **Kind:** dependency
- **Asked by:** tech:role/membership-coordinator
- **Answered today:** yes
- **How:** Start at tech:capability/hiring-within-corporate-procedures in ontologies/technical/knowledge-graph/graph.yaml; follow outgoing `requires` and incoming `precedes`. Confirm in ontologies/technical/knowledge-catalog/contracts/hiring-within-corporate-procedures.md (Preconditions, Guarantees 2 to 4, Error behaviour) and in ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml (operation hand-over-selected-hire: preconditions, errors, approval).
- **Answer:** The team has selected the person by consensus (`requires` tech:capability/member-selection); the team has an operating budget (`requires` tech:capability/operating-budget-planning) and the budget for the hire is confirmed; the hiring procedures are published (`requires` mgmt:capability/hiring-procedures); the person was selected for a published role; a staffing need was identified (tech:capability/staffing-needs-planning `precedes` it); and the Membership coordinator has approved the prepared hand-over. Each missing condition has its own code (tech.not-ready.member-not-selected, .operating-budget-missing, .hire-budget-not-confirmed, .staffing-need-not-identified, .hand-over-not-approved; mgmt.not-found.role-not-published), after which no hire is handed over.
- **Gap:** None for the list itself. Three points weaken it: (1) the published role (precondition 4, made true by mgmt:capability/role-and-pay-frameworks) has no `requires` edge in the graph and no row in the contract's Related capabilities; (2) that the budget confirmation is a condition is *Proposed* (guarantee 2), and the Membership coordinator's approval is a guarantee and an error row, not a numbered precondition; (3) precondition 5 cannot hold today: the hiring procedures are not defined, so the hand-over stops on mgmt.undecided.hiring-procedures-not-defined.

## `tech-employment-02` Which roles are accountable for the Technical Team's two steps of this journey, which roles contribute, and what may an AI agent do in each?

- **Kind:** placement
- **Asked by:** an agent building the permissions for the Technical Team's hiring and onboarding tools
- **Answered today:** yes
- **How:** tech:capability/hiring-within-corporate-procedures and tech:capability/new-hire-onboarding: `part_of`, `owned_by`, incoming role `relates_to`; mgmt:journey/new-hire-employment props.stages (stages 1 and 9, roles); `mode`, `callers` and `approval` in ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml and new-hire-onboarding.yaml.
- **Answer:** Stage 1: the capability sits in tech:subdomain/membership-hiring and is `owned_by` tech:role/membership-coordinator; tech:role/team-budget-steward contributes and approves the budget confirmation. Mode AI-led and human-approved: an AI agent may check readiness and prepare the hand-over unattended, may record the budget confirmation and hand over only with a person, and may never call approve-hire-hand-over (`ai_agent: none`). Stage 9: the capability sits in tech:subdomain/onboarding-capability-assessment and is `owned_by` tech:role/onboarding-guide; tech:role/capability-assessor and tech:role/talent-pathway-steward contribute. Mode AI-assisted: every operation is `with_person`, and none carries an approval. No operation in either file chooses a person, makes an offer or changes an employment.
- **Gap:** All five roles are candidates, none agreed, and who holds them is a role question. The journey names tech:role/membership-coordinator at stage 1 and only tech:role/onboarding-guide at stage 9, so the role that handed the hire over has no part in receiving the employee. The operations and permissions are not nodes in the graph, so the answer needs the tools files.

## `tech-employment-03` If the policy 'Hiring within corporate procedures' changes, which Technical Team capabilities, specifications, contracts, error codes and tool operations have to be reviewed?

- **Kind:** impact
- **Asked by:** an agent building the change-impact check for this journey (or tech:role/membership-coordinator)
- **Answered today:** partly
- **How:** Start at mgmt:policy/hiring-within-corporate-procedures; follow incoming `governed_by` in ontologies/technical/knowledge-graph/graph.yaml; from each capability follow `documented_by`; then read each contract's 'Rules enforced', the 'Rule or decision behind it' column of ontologies/technical/knowledge-catalog/contracts/errors.md, and the `capability` field of each file in ontologies/technical/tools/operations/.
- **Answer:** Governed by it: tech:capability/hiring-within-corporate-procedures and tech:capability/new-hire-onboarding. Each is `documented_by` tech:specification/<slug> and tech:contract/<slug>. In the contracts the policy stands behind preconditions 3 and 5, guarantee 4 and the last two error rows of the hiring contract, and precondition 1 of the onboarding contract. One error code cites it by point (tech.not-ready.member-not-selected, point 5). The two tool designs (nine operations) are reached through their `capability` field.
- **Gap:** No graph node holds an operation, a permission or an error code, so the last two hops are read from files, not followed. The graph holds the policy as one Rule node while the contract and errors.md cite its points, so a change to one point cannot be scoped. The graph and the contract disagree on the rules: the graph has tech:capability/hiring-within-corporate-procedures `governed_by` pt:policy/team-selects-its-own-members and pt:invariant/consensus-not-voting, and the contract's 'Rules enforced' lists neither.

## `tech-employment-04` What crosses between the Technical Team and Talent acquisition in this journey, in each direction, and which Technical Team subdomain is at each end?

- **Kind:** hand-over
- **Asked by:** an agent building the hand-over of a selected hire and the hand-back of the employee (tech:role/membership-coordinator, tech:role/onboarding-guide)
- **Answered today:** partly
- **How:** Inputs and Outputs of ontologies/technical/knowledge-catalog/contracts/hiring-within-corporate-procedures.md and contracts/new-hire-onboarding.md; `relates_to` edges of both capabilities to mgmt:subdomain/talent-acquisition; `events` and `open_questions` of both tools files; ontologies/management/tools/operations/new-hire-intake.yaml (open_questions).
- **Answer:** Out, at stage 1, from tech:subdomain/membership-hiring: the selected person's identity and the published role the person was selected for (personal data). In, to Membership & hiring: the hiring procedures and the published role; after hand-over the codes mgmt.declined.published-condition-not-met and mgmt.withdrawn.selected-person-withdrew may be passed back. In, at stage 9, to tech:subdomain/onboarding-capability-assessment: the employee handed to the team and the placement in the Technical Team (personal data). Never crossing from the team: the choice of person as a judgment to be reviewed, an offer, or the findings of a check.
- **Gap:** No context-map row and no cross-domain contract carries any of these for the Technical Team's own hire, so neither tools file defines an event; the Management Team's cross-domain contract and its hand-over-employee operation address Product Teams only. The hire leaves from Membership & hiring (Team Management) and the employee returns to Onboarding & capability assessment (Talent Development): nothing joins the two ends. What is handed over beyond identity and published role, and what the team is told of the offer and its answer, is open in both contracts.

## `tech-employment-05` What happens on the Technical Team's side when the Management Team declines the hire at intake, or the selected person withdraws, after the hand-over?

- **Kind:** exception
- **Asked by:** tech:role/membership-coordinator
- **Answered today:** no
- **How:** ontologies/technical/knowledge-catalog/contracts/hiring-within-corporate-procedures.md (Outputs, Error behaviour, Open question 5); ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml (inputs and errors of every operation, open_questions); ontologies/technical/knowledge-catalog/contracts/errors.md.
- **Answer:** The ontology says only that it is open. The contract has an output 'That the hire has not proceeded' to the team and names the two Management codes as passed back, then states 'What this capability does when either comes back is Open'. In the tool design the two codes appear only as errors of hand-over-selected-hire.
- **Gap:** A recorded decision on what the team does with its vacancy and its selection. No operation takes the hire approval or the decline as an input, although the tool design's open questions call them input facts, so a decline that arrives after the hand-over call has nowhere to be recorded. The two codes are defined in the Management vocabulary only, and no Technical Team code says the hire ended. No state model for the hire holds 'handed over', 'declined' or 'withdrawn'.

## `tech-employment-06` What must be true before a person the Technical Team selected and hired is onboarded at stage 9, and what stops onboarding from starting?

- **Kind:** dependency
- **Asked by:** tech:role/onboarding-guide
- **Answered today:** partly
- **How:** tech:capability/new-hire-onboarding: outgoing `requires`, incoming `precedes` in the Technical, Management and Business Support graphs; `uses` edges of mgmt:journey/new-hire-employment (stage 9) and tech:journey/member-hiring (stage 8); ontologies/technical/knowledge-catalog/contracts/new-hire-onboarding.md (Preconditions, Error behaviour); operations record-handover-received and check-readiness in ontologies/technical/tools/operations/new-hire-onboarding.yaml.
- **Answer:** The person is an employee handed to the team (`requires` mgmt:capability/new-hire-intake; else tech.not-ready.person-not-handed-over), is placed in the Technical Team (precondition 2) and has a lab environment ready (precondition 3; else tech.not-ready.lab-environment-not-available, retry). Devices and accounts come before it in order only (mgmt:capability/joiner-and-leaver-setup, mgmt:capability/device-provisioning-and-lifecycle and bss:capability/access-provisioning `precedes` it); whether onboarding waits for them is undecided (tech.undecided.devices-or-access-not-provided). A person who arrives by the team's selection without a placement, or by placement without selection, stops onboarding on tech.undecided.placement-or-own-selection.
- **Gap:** For the team's own hire the main case is therefore the undecided one: mgmt:journey/new-hire-employment has no placement step, while tech:journey/member-hiring uses mgmt:capability/technical-team-placement at its stage 8 and does not use tech:capability/new-hire-onboarding at all. No edge joins onboarding to tech:capability/hiring-within-corporate-procedures (only a `relates_to` to tech:subdomain/membership-hiring), to mgmt:capability/technical-team-placement or to tech:capability/sandbox-provisioning, so preconditions 2 and 3 are in the contract only. The other three teams have a new-member-onboarding capability at stage 9 in their own Team Management or Management domain; the Technical Team has none there.
