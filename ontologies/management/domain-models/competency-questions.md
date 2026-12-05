---
id: mgmt:domain-model/competency-questions
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Management Team: competency questions

Questions the ontology must be able to answer ([guide 6](../../../guidelines/product-ontology/06-quality.md), "Competency questions"; [how-to](../../../guidelines/product-ontology/08-how-to-build.md) step 20). A question it cannot answer is a gap to fill. Test against them before a release, and add a question whenever a person or an agent asks something the ontology could not answer (how-to step 21).

So far this file holds only the questions for the journey *Hiring a team member* (`pt:journey/member-hiring`), proposed by the `mgmt-human-resources` domain agent for the Human Resources domain on 4 December 2026 and tested by it against the graphs and catalog as they stood that day. They are **Proposals**: none is agreed. Each answer was read from the graph or the catalog, not from outside knowledge. Where a gap was a plain mismatch between a contract and the graph (a rule a contract enforces with no `governed_by` edge, a stale note), it was fixed the same day; the entries below record what the test found.

Result on 4 December 2026: **2 answered, 5 partly, 1 not** (of 8).

## `mgmt-hiring-01` What must be true before an employment agreement is prepared for a person a team has selected?

- **Kind:** dependency
- **Asked by:** mgmt:role/employment-and-separation-officer
- **Answered today:** yes
- **How:** Start at mgmt:capability/employment-agreements in ontologies/management/knowledge-graph/graph.yaml; follow outgoing `requires`, then incoming `precedes`; then the `requires` of mgmt:capability/new-hire-intake. Confirm in ontologies/management/knowledge-catalog/contracts/new-hire-intake.md (Preconditions, Guarantee 4).
- **Answer:** The hire is approved at intake (employment-agreements requires mgmt:capability/new-hire-intake: 'An agreement is prepared only for a hire approved at intake') and the role and rate are published (requires mgmt:capability/role-and-pay-frameworks). Intake in turn requires pt:capability/member-selection-and-hiring and mgmt:capability/conditions-of-employment-publication. mgmt:capability/pre-employment-background-check and mgmt:capability/offer-of-employment both `precedes` the agreement. Eligibility verification is not a precondition: the agreement `precedes` it.
- **Gap:** None for the answer itself. Housekeeping: the `props.basis` / `props.note` of two edges (background-check precedes employment-agreements; employment-agreements precedes employment-eligibility-verification) and the intake triggers edge still cite the journey's stage numbers from before the offer was inserted as stage 2, so they point at the wrong stages.

## `mgmt-hiring-02` What must be true before a new hire is set up on payroll, tax withholding and benefits?

- **Kind:** dependency
- **Asked by:** mgmt:role/payroll-and-benefits-administrator
- **Answered today:** partly
- **How:** mgmt:journey/new-hire-employment props.stages and its `uses` edges by props.stage; then look for `requires` / `precedes` edges on mgmt:capability/payroll-processing, mgmt:capability/payroll-tax-withholding, mgmt:capability/benefits-administration and mgmt:capability/employee-record-keeping; then the catalog.
- **Answer:** Only the stage order answers it: set-up on payroll is stage 7, after the agreement (stage 4), eligibility verification (stage 5) and the opening of the employee record including work location (stage 6, mgmt:capability/employee-record-keeping). Stage 7 carries the gap 'State payroll tax registration where Durion has no employee yet in that state has no capability'.
- **Gap:** No `requires` or `precedes` edge joins the payroll, tax-withholding, benefits or record-keeping capabilities to intake, the agreement or the verification, so stage order cannot be told apart from a real precondition. None of the four has a catalog entry, specification or contract (outside the first slice). The intake contract's input 'That the employment agreement is in force' has no counterpart for payroll. Whether an unverified eligibility blocks payroll set-up is not stated.

## `mgmt-hiring-03` If the policy 'Hire approval on published conditions only' changes, which capabilities, specifications and contracts have to be reviewed?

- **Kind:** impact
- **Asked by:** an agent building the change-impact check for the hiring slice (or mgmt:role/people-and-pay-framework-steward)
- **Answered today:** partly
- **How:** Start at mgmt:policy/hire-approval-on-published-conditions; follow incoming `governed_by` in all four graphs; from each capability follow `documented_by` to its specification and contract Documents; from mgmt:subdomain/talent-acquisition follow `documented_by` to the cross-domain contracts.
- **Answer:** Governed by it: mgmt:capability/new-hire-intake, conditions-of-employment-publication, employment-eligibility-verification, pre-employment-background-check, offer-of-employment, and mgmt:subdomain/talent-acquisition. Each capability is documented_by its mgmt:specification/<slug> and mgmt:contract/<slug>. The glossary term mgmt:term/published-conditions-of-employment relates_to the policy. No node in the Business Support, Technical or Product Team graph is governed_by it.
- **Gap:** mgmt:capability/employment-agreements is not governed_by this policy although its `requires` edge to intake rests on it, so it is reached only by a second hop. The contracts cite policy points ('points 2, 3, 6 and 7') but the graph holds the policy as one Rule node, so a change to one point cannot be scoped. Product Team's member-selection-and-hiring depends on the policy only through the cross-domain contract talent-acquisition-to-membership-hiring-procedures-and-hires; no edge joins a Rule to a contract, so that dependency is found only by reading the contract's 'Rules enforced'.

## `mgmt-hiring-04` If a published base pay rate changes, which steps of the hiring journey carry the rate and so are affected?

- **Kind:** impact
- **Asked by:** mgmt:role/reward-and-retention-specialist
- **Answered today:** yes
- **How:** Start at mgmt:capability/role-and-pay-frameworks; follow incoming `requires` (and `precedes`) in all four graphs; map each capability to its stage through the `uses` edges of pt:journey/member-hiring and mgmt:journey/new-hire-employment.
- **Answer:** Requires it: mgmt:capability/offer-of-employment ('The offer carries the published role and its base pay'), mgmt:capability/new-hire-intake, mgmt:capability/employment-agreements, bss:capability/role-and-pay-framework-alignment and bss:capability/hiring-and-interviewing-training; pt:capability/operating-budget-planning `precedes` it. Stages: member-hiring 2, 3, 5 and 6; new-hire-employment 2, 3 and 4. Governing rule: mgmt:policy/published-roles-and-base-pay. Contributing roles on the capability: reward-and-retention-specialist (yearly adjustment), payroll-and-benefits-administrator (loading rates into the HR/payroll system).
- **Gap:** The structure is answered. Not answered: which rate applies to an offer already made or accepted when the rate changes (no specification scenario and no error code covers it); no edge from payroll-processing to role-and-pay-frameworks, although a role edge says the rates are loaded into the HR/payroll system.

## `mgmt-hiring-05` Where does the offer of employment sit, which role is accountable for it, and which role may make an offer that binds the corporation?

- **Kind:** placement
- **Asked by:** pt:role/membership-coordinator
- **Answered today:** partly
- **How:** mgmt:capability/offer-of-employment: `part_of`, `owned_by`, incoming role `relates_to`; ontologies/management/knowledge-catalog/contracts/offer-of-employment.md (Inputs, Open question 3); mgmt:journey/new-hire-employment stage 2 gap.
- **Answer:** It sits in mgmt:subdomain/talent-acquisition (part_of), by the decision of 4 December 2026; the team does not make the offer. Accountable candidate role: mgmt:role/people-and-pay-framework-steward (owned_by); mgmt:role/employment-and-separation-officer contributes ('The offer's terms are the ones the employment agreement will carry'). Which role may bind the corporation with an offer is not decided: the signing-authority list sits with Governance (error code mgmt.undecided.offer-authority-not-named).
- **Gap:** A decision on who may make a binding offer (role question, Management domain map open question 7); no edge from the capability to Governance or to a signing-authority capability. The catalog disagrees with the graph: capabilities/index.md, capabilities/offer-of-employment.md and contracts/offer-of-employment.md say the capability is 'not in the graph yet' and that four error codes are 'not yet in errors.md', but the node, its edges and the codes are there. All roles are candidates, none agreed.

## `mgmt-hiring-06` What happens when a published condition of employment is found not met after the selected person has accepted the offer?

- **Kind:** exception
- **Asked by:** mgmt:role/people-and-pay-framework-steward
- **Answered today:** partly
- **How:** ontologies/management/knowledge-catalog/contracts/new-hire-intake.md (Guarantee 2, Error behaviour), contracts/offer-of-employment.md (Guarantee 6, Error behaviour), contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md (Error behaviour, Permitted interactions); error code in contracts/errors.md.
- **Answer:** The check reports only 'met / not met' to intake; intake declines the hire on that condition (mgmt.declined.published-condition-not-met) and no employment agreement is prepared. Only the decline and the condition it rests on cross to the team, never the findings; the team decides what to do with its vacancy. The accepted offer does not replace the approval or the agreement (proposed order only).
- **Gap:** Open in the contracts: what happens to the vacancy and the selection; what the team is told beyond the condition; what the law requires before and after the decline (US federal evidence only in mgmt:rag/research-note-background-checks, no state or Canadian provincial law); whether an accepted conditional offer is in law an agreement that must be undone. The offer's place in the order of checks and approval is undecided, so no edge joins offer-of-employment to pre-employment-background-check. No state model for the hire holds a 'declined' state.

## `mgmt-hiring-07` What happens to the agreement and the hire when employment eligibility cannot be verified before or at the start of work, after the agreement is signed?

- **Kind:** exception
- **Asked by:** mgmt:role/employment-and-separation-officer
- **Answered today:** no
- **How:** mgmt:journey/new-hire-employment props.stages[5].gap; ontologies/management/knowledge-catalog/contracts/employment-eligibility-verification.md (Error behaviour, Open question 1); contracts/errors.md, code mgmt.undecided.eligibility-unverified-after-agreement.
- **Answer:** The ontology says only that it is undecided: the condition on the approval is not met, the caller 'stops and raises the open question', and the journey records the gap 'What happens to the agreement and the hire when eligibility cannot be verified is not decided'.
- **Gap:** A recorded decision on the outcome. Until then it is unknown whether this falls under mgmt:invariant/only-management-ends-employment (a termination decision) or is a decline at intake, so no edge to mgmt:capability/termination-decision can be drawn. The legal evidence is US federal and Canadian federal only; the US states where people work are not listed.

## `mgmt-hiring-08` What crosses between Talent acquisition and a Product Team's Membership & hiring during a hire, in each direction, and what may never cross?

- **Kind:** hand-over
- **Asked by:** an agent building the hand-over of a selected hire (pt:role/membership-coordinator to mgmt:role/people-and-pay-framework-steward)
- **Answered today:** partly
- **How:** mgmt:subdomain/talent-acquisition `documented_by` mgmt:contract/talent-acquisition-to-membership-hiring-procedures-and-hires; read ontologies/management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md (Exposed, Required, Permitted interactions, Open questions).
- **Answer:** To the team: the hiring procedures, the published conditions of employment, the published roles and base pay rates, the hire approval or the decline with the condition it rests on, and the employee handed back. From the team: the selected hire (identity) and the published role the person was selected for, after selection by consensus (member-hiring stage 6). Never: the findings of a check (proposed, from 'personal data stays inside this domain'); the offer goes to the selected person, not across this link.
- **Gap:** Which further facts about the selected person are handed over is open. No context-map row or contract carries Business Support's applicant record of the selected person to Human Resources. What the team is told about the offer and its answer has no row. The two context maps word the link differently, and the Product Team entry still lists 'who makes the offer' as open after the decision.

The questions below are for the journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`), stages 6 to 8 (Human Resources and Shared Operations), proposed by the `mgmt-human-resources` domain agent on 4 December 2026 and tested by it against the graph, the catalog and the tool designs as they stood that day. They are **Proposals**: none is agreed. Result: **1 answered, 4 partly, 1 not** (of 6).

## `mgmt-employment-01` What must be true before a new employee is set up on payroll, tax withholding and benefits?

- **Kind:** dependency
- **Asked by:** mgmt:role/payroll-and-benefits-administrator
- **Answered today:** partly
- **How:** In ontologies/management/knowledge-graph/graph.yaml, follow outgoing `requires` from mgmt:capability/payroll-processing, mgmt:capability/payroll-tax-withholding and mgmt:capability/benefits-administration, then the `requires` and incoming `precedes` of mgmt:capability/employee-record-keeping. Confirm in the Preconditions of the three contracts in ontologies/management/knowledge-catalog/contracts/.
- **Answer:** All three require mgmt:capability/employee-record-keeping: the employment record is open and states where the person works. The record requires mgmt:capability/new-hire-intake (the hire is approved at intake). Payroll processing also requires mgmt:capability/role-and-pay-frameworks (a published role and rate). The contracts add two preconditions the graph does not hold: Compliance has published the payroll tax and employment rules for the place where the person works (withholding, precondition 2), and benefit plans are on offer (benefits, precondition 2). The three set-ups are `parallel_with` each other. The employment agreement and the eligibility verification only `precede` the record ('no source says the record needs' either).
- **Gap:** No edge joins payroll-tax-withholding to mgmt:capability/obligations-register-publication or benefits-administration to mgmt:capability/benefits-programme-design, so two contract preconditions cannot be reached from the graph. Whether an agreement in force and a verified eligibility are conditions of the record and of payroll is undecided (review notes, for the steward). The employer-level conditions the new rule mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee names (an Employer Identification Number; in Canada a payroll account) appear in no precondition. Stage 7 still carries the gap on state payroll tax registration.

## `mgmt-employment-02` Where do the opening of the employee record, the set-up on payroll, tax withholding and benefits, and the provision of devices and accounts sit, and which role is accountable for each?

- **Kind:** placement
- **Asked by:** mgmt:role/people-and-pay-framework-steward
- **Answered today:** yes
- **How:** mgmt:journey/new-hire-employment `uses` edges for stages 6 to 8; for each capability its `part_of` and `owned_by` edges and the incoming role `relates_to` edges; the 'Where it sits' and 'Roles' sections of the capability entries; `callers` in ontologies/management/tools/operations/<slug>.yaml.
- **Answer:** Stage 6: mgmt:capability/employee-record-keeping is part_of mgmt:subdomain/employment-separation, owned_by mgmt:role/employment-and-separation-officer; mgmt:role/payroll-and-benefits-administrator contributes. Stage 7: payroll-processing, payroll-tax-withholding and benefits-administration are part_of mgmt:subdomain/payroll-benefits, each owned_by mgmt:role/payroll-and-benefits-administrator; contributing are mgmt:role/reward-and-retention-specialist (payroll) and mgmt:role/well-being-and-safety-coordinator (benefits). Stage 8: joiner-and-leaver-setup and device-provisioning-and-lifecycle are part_of mgmt:subdomain/workplace-technology-support, each owned_by mgmt:role/workplace-technology-administrator; bss:capability/access-provisioning is Business Support's.
- **Gap:** None for the answer as the graph holds it. Every role and capability is a candidate, none agreed. The domain map places only the work-location record in Employment & separation; the wider record there is the graph's proposal (entry, open question 3; already with the steward). Payroll tax withholding has no contributing role, though its rules come from Compliance.

## `mgmt-employment-03` If the federal rule on withholding for a new employee changes, which capabilities, contracts, specifications and tool designs have to be reviewed?

- **Kind:** impact
- **Asked by:** an agent building the change-impact check (or mgmt:role/payroll-and-benefits-administrator)
- **Answered today:** partly
- **How:** Front matter of ontologies/management/knowledge-catalog/policies/payroll-tax-withholding-for-a-new-employee.md (`graph_nodes`, `sources`); search the contracts' 'Rules enforced' and the entries' 'Rules it depends on' for `mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee`; from each capability follow `documented_by` in the graph; then the `contract` key of tools/operations/*.yaml.
- **Answer:** The rule's `graph_nodes` name mgmt:capability/payroll-tax-withholding and mgmt:capability/payroll-processing. Both contracts cite it under 'Rules enforced'; each capability is documented_by its mgmt:specification/<slug> and mgmt:contract/<slug>, and each has a tool design written from the contract. The rule rests on mgmt:rag/research-note-payroll-setup-and-withholding and the manifest sources it lists.
- **Gap:** The graph has no Rule node for this rule and no `governed_by` edge to it, so the answer comes from catalog text, not from the graph. The rule is cited against no numbered precondition or guarantee, and no specification scenario states it, so a change cannot be scoped to a scenario or an operation. No `stale_after` date or verification record says when the yearly figures behind it were last checked. The same holds for the three other external-constraint rules added on 4 December 2026. State and provincial law is not covered.

## `mgmt-employment-04` What crosses from Human Resources to Shared Operations, and on to Business Support, so that a new employee is equipped, and which of it is personal data?

- **Kind:** hand-over
- **Asked by:** mgmt:role/workplace-technology-administrator
- **Answered today:** partly
- **How:** Incoming and outgoing `triggers` edges of mgmt:capability/joiner-and-leaver-setup; ontologies/management/knowledge-catalog/contracts/joiner-and-leaver-setup.md (Inputs, Outputs, Links); ontologies/management/tools/operations/joiner-and-leaver-setup.yaml (inputs, outputs, `events`).
- **Answer:** mgmt:capability/new-hire-intake `triggers` the joiner setup: Talent acquisition gives the joiner signal, that a selected person has been taken on (personal data; the record stays in Human Resources). The setup `triggers` mgmt:capability/device-provisioning-and-lifecycle (a request for a device, personal data) and, by its contract, asks Identity & access management for access (a request for access, personal data); it takes back that the device is issued and the access granted. The device contract names the new employee's work location, held in Employment & separation, as an input for delivery. Business Support's security and access policies come in (not personal data). 'That the new employee is equipped' goes out to a receiver that is open. Employee record keeping only `precedes` the setup.
- **Gap:** No context-map row carries the joiner signal, the access request and its outcome, or the policies, so no cross-domain contract exists and the tool design has `events: []`. What the signal carries and when it is given are open (mgmt.undecided.joiner-signal-not-defined). The graphs disagree with the joiner contract on access: the contract reports that the setup triggers bss:capability/access-provisioning, while the Business Support graph holds the two as `parallel_with`. The work location for delivery has no agreed message (mgmt.undecided.device-delivery-location). How 'personal data stays inside this domain' fits a signal that names a person is parked (Management domain map, open question 8).

## `mgmt-employment-05` What happens when a new employee does not supply the facts tax withholding needs before the first pay?

- **Kind:** exception
- **Asked by:** mgmt:role/payroll-and-benefits-administrator
- **Answered today:** partly
- **How:** ontologies/management/knowledge-catalog/contracts/payroll-tax-withholding.md (Inputs, Error behaviour); contracts/errors.md, code mgmt.undecided.withholding-facts-not-given; tools/operations/payroll-tax-withholding.yaml (record-withholding-set-up); ontologies/management/knowledge-catalog/policies/payroll-tax-withholding-for-a-new-employee.md.
- **Answer:** The catalog gives two answers. The contract and the tool design say it is undecided: the caller 'stops and raises the open question', because 'what applies then is set by law that is not in the RAG'. The external-constraint rule added the same day states a federal default: in the US the employer withholds as the rule's point 3 sets out when no properly completed certificate is given, and in Canada (federal) it deducts using the basic personal amount only.
- **Gap:** The contract, the specification and the operation have not been brought into line with the rule (a specification outcome; put to the steward). The default is federal only: what a US state or a Canadian province requires when its own certificate is missing is not covered, and the states where people work are not listed. Which facts the employee supplies is still 'Open' in the contract's Inputs.

## `mgmt-employment-06` What happens to the employee record, the payroll and withholding set-up, the benefits enrolment, the device and the accounts when the hire does not go ahead after they are in place?

- **Kind:** exception
- **Asked by:** mgmt:role/employment-and-separation-officer
- **Answered today:** no
- **How:** The Error behaviour rows for mgmt.withdrawn.selected-person-withdrew and mgmt.undecided.eligibility-unverified-after-agreement in the six contracts (employee-record-keeping, payroll-processing, payroll-tax-withholding, benefits-administration, joiner-and-leaver-setup, device-provisioning-and-lifecycle); the Exceptions sections of the entries; outgoing typed edges of the six capabilities.
- **Answer:** The ontology says only that it is open. Each contract names the case and gives 'Open' for what is guaranteed afterwards and for what the caller does next; the joiner contract adds that recovering the device and closing the accounts 'is the leaver side, not covered by this draft'.
- **Gap:** A recorded decision on each outcome. No edge joins any of the six capabilities to a capability that would undo the set-up, and no state model holds a state for a hire that did not go ahead. The benefits contract does not say whether the provider is told. The new rule mgmt:catalog/policy/employment-and-payroll-records-kept sets minimum periods for records once they exist, but no entry says whether a record opened for a person who never started falls under it.

The questions below are for the journey *Hiring a team member (common shape)* (`mgmt:journey/common-member-hiring`), an abstract journey: the shape, its six slots and how the four teams' hiring journeys conform to it. They were proposed by the `pt-management` domain agent on 5 December 2026 and tested by it against the four graphs, the Management catalog and the tools files as they stood that day. They are **Proposals**: none is agreed. Result: **2 answered, 5 partly, 1 not** (of 8).

## `common-hiring-01` Which capability fills each slot of the hiring shape in each team, and which slots does a team not fill?

- **Kind:** placement
- **Asked by:** an agent building one hiring application for all four teams (or mgmt:role/management-membership-steward)
- **Answered today:** yes
- **How:** In each team's graph, follow incoming `is_a` edges to the six `mgmt:capability/common-<slug>` nodes; for the slots with no filler read `props.deviations` (kind `slot-unfilled`) of pt:journey/member-hiring, bss:journey/member-hiring, tech:journey/member-hiring and mgmt:journey/mgmt-member-hiring. The same is rendered in ontologies/management/domain-models/journey-map.md, "How each team's journey conforms".
- **Answer:** Need identification (common): bss:capability/staffing-needs-identification, tech:capability/staffing-needs-planning, mgmt:capability/membership-needs-assessment; unfilled in the Product Team. Operating budget planning (common): pt:, tech: and mgmt:capability/operating-budget-planning, bss:capability/operating-budget-management. Consensus decision-making (common): each team's `<prefix>:capability/consensus-decision-making`. Vacancy definition (common): bss:capability/vacancy-definition only; unfilled in the Product, Technical and Management Teams. Member selection (common): pt:capability/member-selection-and-hiring, and bss:, tech: and mgmt:capability/member-selection. Hiring within corporate procedures (common): pt:capability/member-selection-and-hiring, bss:capability/hiring-under-corporate-procedures, tech:capability/hiring-within-corporate-procedures, mgmt:capability/team-hiring-within-procedures. Four unfilled slots in all; only Business Support fills all six.
- **Gap:** None for the answer itself. The Product Team's one capability fills two slots (selection and hand-over); whether it is split is not recorded as a question in its graph. The slots and every filler are candidates, none agreed.

## `common-hiring-02` Which differences between a team's hiring journey and the shape are decided, and which are only proposed?

- **Kind:** conformance
- **Asked by:** mgmt:role/management-membership-steward (or an agent checking a team's journey before it is automated)
- **Answered today:** yes
- **How:** `props.deviations` of the four journeys that `is_a` mgmt:journey/common-member-hiring: each item's `kind`, `stage`, `reason` and `decision` (empty means proposed). The counts are in the last row of the conformance table in ontologies/management/domain-models/journey-map.md.
- **Answer:** None is decided. Proposed, 12: Business Support 3 (adds Team capacity planning and Demand and capacity planning at `need`, Team decision log at `open`); Management 4 (adds Responsibility coverage review at `need`, Decision conflict handling at `selection`, and two stages after `close`: onboarding into the team's work, allocation of responsibilities); Product Team 1 (adds Responsibility allocation at `need`); Technical 4 (adds Mentor capacity monitoring and Responsibility cover planning at `need`, Conduct and conflict-of-interest application at `selection`, and the stage Placement in the team and workplace set-up after `close`). The 4 unfilled slots are recorded as gaps, not as differences awaiting a decision.
- **Gap:** Every proposed difference carries the same reason, 'In the journey as first proposed; not yet confirmed as a deliberate difference', so the graph cannot say why a team differs. A `slot-unfilled` item has no `decision` field, so 'the team will get a filler' cannot be told apart from 'the team does not need one'. Differences that the slots' entries record between the teams' versions of one slot (budget confirmation, approval of a drafted need) are in catalog text only, not in `props.deviations`.

## `common-hiring-03` What must be true, in every team, before the selected hire is handed over for employment at stage 7?

- **Kind:** dependency
- **Asked by:** pt:role/membership-coordinator, bss:role/bss-membership-coordinator, tech:role/membership-coordinator or mgmt:role/management-membership-steward
- **Answered today:** partly
- **How:** Outgoing `requires` edges of mgmt:capability/common-hiring-within-corporate-procedures in ontologies/management/knowledge-graph/graph.yaml; then ontologies/management/knowledge-catalog/contracts/common-hiring-within-corporate-procedures.md (Preconditions, Error behaviour, Open questions 1 and 7).
- **Answer:** The team has selected the candidate by consensus (precondition 1; `requires` mgmt:capability/common-member-selection, which `requires` mgmt:capability/common-consensus-decision-making), and the person was selected for a vacancy opened within corporate hiring procedures for a published role (precondition 2; `requires` mgmt:capability/common-vacancy-definition, mgmt:capability/hiring-procedures and mgmt:capability/role-and-pay-frameworks). Otherwise nobody is handed over (mgmt.not-ready.member-not-selected, mgmt.not-ready.vacancy-not-opened, mgmt.not-found.role-not-published). No budget confirmation is a precondition (decision of 5 December 2026).
- **Gap:** It was decided on 5 December 2026 that there is no budget confirmation; three teams' own versions still carry one and are to be brought into line. The graph's `requires` edge to Vacancy definition (common) is not in the contract's 'Related capabilities' table, and that slot has no filler in three teams, so for them a required capability cannot be reached. No hiring procedures are published yet (mgmt.undecided.hiring-procedures-not-defined). Whether the published conditions and checks apply to the non-Product teams' own hires is open.

## `common-hiring-04` If the rule 'consensus, not voting' changes, which slots, specifications, contracts and team capabilities have to be reviewed?

- **Kind:** impact
- **Asked by:** an agent building the change-impact check (or mgmt:role/management-consensus-facilitator)
- **Answered today:** partly
- **How:** Start at pt:invariant/consensus-not-voting; follow incoming `governed_by` in the Management graph to the slots; from each slot follow `documented_by` to its specification and contract, and incoming `is_a` in all four graphs to the fillers; read each slot contract's 'Rules enforced' for the preconditions and guarantees that rest on it.
- **Answer:** All six slots are governed_by it. Each is documented_by mgmt:specification/common-<slug> and mgmt:contract/common-<slug>. The fillers are the 20 `is_a` edges of `common-hiring-01` (19 capabilities, the Product Team's member-selection-and-hiring counted once). The contracts scope it: in Consensus decision-making (common), guarantees 1 to 3, precondition 1 and the first three error rows; in Hiring within corporate procedures (common), precondition 1 and guarantee 2; in Operating budget planning (common), precondition 1 and guarantee 5.
- **Gap:** The rule is a Product Team catalog entry worded for a Product Team; every slot cites it 'as far as the sources extend it to every team', and no common wording or Management-catalog rule exists (parked). The graph holds the rule as one node, so a change to one of its points cannot be scoped from the graph. The Technical and Management fillers of several slots have no catalog entry, so what would change in them cannot be read. No edge joins a Rule to a contract.

## `common-hiring-05` What crosses between a team and Talent acquisition at the hand-over for employment, in each direction, and does the same hold for all four teams?

- **Kind:** hand-over
- **Asked by:** an agent building the hand-over of a selected hire (or mgmt:role/people-and-pay-framework-steward)
- **Answered today:** partly
- **How:** ontologies/management/knowledge-catalog/contracts/common-hiring-within-corporate-procedures.md (Inputs, Outputs, Guarantees 3 to 5, Error behaviour, Links, Open questions 2 and 5); incoming `requires` from mgmt:capability/new-hire-intake.
- **Answer:** From the team: the selected person's identity and the published role the person was selected for (personal data; held in Membership & hiring until hand-over, then in Human Resources). To the team: the hiring procedures, and after the hand-over the hire approval or the decline with the condition it rests on, never the findings of a check. The hand-over never offers and never employs. mgmt:capability/new-hire-intake `requires` the slot ('all four fillers' contracts'). The promise is worded once for 'the team'.
- **Gap:** The message is agreed for Product Teams only: the cross-domain contract talent-acquisition-to-membership-hiring-procedures-and-hires covers them, and no context-map row carries the hand-over for the Business Support, Technical and Management Teams' own hires (mgmt.undecided.hire-handover-message-not-agreed). What is handed over beyond identity and role is open. For the Management Team the two sides of the hand-over are in one team, and the contract does not say how the separation holds there.

## `common-hiring-06` What happens when a team cannot reach consensus on opening a vacancy or on a candidate?

- **Kind:** exception
- **Asked by:** pt:role/consensus-facilitator, bss:role/bss-consensus-steward, tech:role/consensus-facilitator or mgmt:role/management-consensus-facilitator
- **Answered today:** partly
- **How:** ontologies/management/knowledge-catalog/contracts/common-consensus-decision-making.md (Guarantees 2 to 5, Error behaviour, Open questions); the code mgmt.declined.consensus-not-reached in contracts/errors.md; the `precedes` edge to mgmt:capability/common-vacancy-definition and the `requires` edge from mgmt:capability/common-member-selection.
- **Answer:** The matter stays undecided: no vacancy is defined or opened and nobody is selected (guarantees 4 and 5; mgmt.declined.consensus-not-reached). No vote or tie-breaker settles it (mgmt.declined.vote-or-tie-breaker). The team keeps working on it, can ask Business Support to coach and advise it, and an unresolved matter goes to the Management Team, through separate capabilities in each team (guarantee 3).
- **Gap:** Guarantee 3 keeps the Product Team's wording. Whether Business Support can be coached on its own decisions, and where an unresolved matter of the Management Team itself goes, are with the steward. What counts as consensus, who must take part, and the criteria for a persistent deadlock are not defined (mgmt.undecided.persistent-deadlock-criteria). The coaching and escalation capabilities are not slots or shared capabilities of the shape, so no edge leads from the failed decision to them.

## `common-hiring-07` Which role is accountable for a slot in a given team?

- **Kind:** accountability
- **Asked by:** mgmt:role/management-membership-steward (or an agent assigning permissions per team)
- **Answered today:** partly
- **How:** A slot has no `owned_by` edge. Follow incoming `is_a` to the team's filler, then the filler's `owned_by`; the roles per stage are also in `props.stages[].roles` of each team's journey.
- **Answer:** Need identification: bss:role/bss-membership-coordinator, tech:role/membership-coordinator, mgmt:role/management-membership-steward. Budget: pt:role/team-finance-steward, bss:role/bss-budget-steward, tech:role/team-budget-steward, mgmt:role/management-budget-steward. Consensus: pt:role/consensus-facilitator, bss:role/bss-consensus-steward, tech:role/consensus-facilitator, mgmt:role/management-consensus-facilitator. Vacancy definition: bss:role/bss-membership-coordinator. Selection and hand-over: pt:role/membership-coordinator, bss:role/bss-membership-coordinator, tech:role/membership-coordinator, mgmt:role/management-membership-steward.
- **Gap:** For the four unfilled slots no role can be reached: need identification in the Product Team and vacancy definition in the Product, Technical and Management Teams (the journeys' stage roles name candidates, but no capability is owned). The slots' contracts are written for 'the team' and bind no role. Every role is a candidate, none agreed; role questions are parked in the Management domain map.

## `common-hiring-08` Which operations and permissions does a tool offer for a slot, once for every team?

- **Kind:** tooling
- **Asked by:** an agent building the hiring application from the tool designs (Technical Team, Component sourcing)
- **Answered today:** no
- **How:** Look for ontologies/management/tools/operations/common-<slug>.yaml and for the six slots in ontologies/management/tools/permissions.yaml and access-capabilities.yaml; then the fillers' operations files in each team's tools/operations/.
- **Answer:** The ontology does not say. No operations file exists for any of the six slots. Tool designs exist only per team, for the fillers that already had one (for example the Product Team's and Business Support's hiring capabilities), each written from the filler's own contract, not from the slot's.
- **Gap:** Whether a slot gets one tool design that every team's filler binds, or the fillers keep their own, is not decided; the method (ontologies/_schemas/README.md, 'Abstract and concrete journeys') says nothing about tools. Until then the equivalent error codes of the teams (parked in the review notes) and the fillers' separate operations stay unreconciled, and the Technical and Management fillers with no contract have no tool design at all.

The questions below are for the journey *Hiring a Management Team member* (`mgmt:journey/mgmt-member-hiring`), the Management Team's own part of it (stages 1 to 3, 6 and the hand-over at stage 7; Team Management domain). They were proposed by the `mgmt-team-management` domain agent on 5 December 2026 and tested by it against the Management graph, the Management catalog and the tools files as they stood that day. They are **Proposals**: none is agreed. Result: **1 answered, 5 partly, 0 not** (of 6).

## `mgmt-ownhiring-01` What must be true before a vacancy in the Management Team's own membership is opened?

- **Kind:** dependency
- **Asked by:** mgmt:role/management-membership-steward
- **Answered today:** partly
- **How:** In ontologies/management/knowledge-graph/graph.yaml, follow `is_a` from mgmt:capability/vacancy-definition to mgmt:capability/common-vacancy-definition; follow the slot's outgoing `requires` and incoming `precedes`; map each slot reached to the Management Team's filler by its incoming `is_a`. Confirm in ontologies/management/knowledge-catalog/contracts/common-vacancy-definition.md (Preconditions 1 to 5) and in the binding entry capabilities/vacancy-definition.md ("This team's bindings").
- **Answer:** Five things. A membership need has been identified (slot `requires` mgmt:capability/common-need-identification, filled by mgmt:capability/membership-needs-assessment). The team's own check of the planned hire against its existing operating budget gives "fits" (slot `requires` mgmt:capability/common-operating-budget-planning, filled by mgmt:capability/operating-budget-planning; a result, not a confirmation; otherwise mgmt.declined.hire-does-not-fit-budget). The team has agreed by consensus to open the vacancy (mgmt:capability/common-consensus-decision-making `precedes` the slot; filled by mgmt:capability/consensus-decision-making; otherwise mgmt.not-ready.vacancy-opening-not-agreed). The hiring procedures are published (`requires` mgmt:capability/hiring-procedures) and the role is a published one (`requires` mgmt:capability/role-and-pay-frameworks). The contract adds an approved role description (guarantee 3). Responsibility coverage review only `precedes` the needs assessment; it is no precondition.
- **Gap:** The filler has no typed edge of its own, so the answer is reached only through `is_a` and a second hop to each filler. The slot's contract lists `requires` Consensus decision-making (common) in its "Related capabilities" table; the graph holds only `precedes` in the other direction, so the consensus cannot be told from mere order in the graph. No error code is defined for a vacancy asked to be opened with no budget result known. No hiring procedures are published (mgmt.undecided.hiring-procedures-not-defined), of whom the opening is asked is open (mgmt.undecided.vacancy-opening-step), and whether any of this holds for a C-level role is not recorded (stage 3 gap).

## `mgmt-ownhiring-02` Which operations does a tool offer for the Management Team's own hiring, which role may call each, who approves, and which are closed to AI agents?

- **Kind:** tooling
- **Asked by:** an agent building the team register and the hiring application from the tool designs (Technical Team, Component sourcing)
- **Answered today:** partly
- **How:** For each of the eight capabilities the journey `uses` in the Team Management domain, look for ontologies/management/tools/operations/<slug>.yaml; read each operation's `kind`, `callers`, `approval` and `open`; then the access capabilities that hold its permission in ontologies/management/tools/access-capabilities.yaml.
- **Answer:** Three of the eight have a tool design, eight operations in all, every one a draft and seven marked open. Responsibility coverage review (mode AI-led and human-approved): propose-coverage-findings (responsibilities steward, work coordinator; AI agent unattended), approve-coverage-findings (responsibilities steward only; no AI agent), read-coverage-findings (responsibilities steward, membership steward, work coordinator); the approver of the findings is mgmt:role/management-responsibilities-steward. Decision conflict handling (mode human-only): record-personal-stake (consensus facilitator, membership steward), list-personal-stakes and record-stake-handling (consensus facilitator only); no AI agent may call any of the three. Team hiring within procedures (mode AI-assisted): check-hire-readiness and hand-over-selected-member (membership steward; AI agent only with a person). No operation carries an event.
- **Gap:** Membership needs assessment, Operating budget planning, Consensus decision-making, Vacancy definition and Member selection have no operations file: they are binding entries, and their slots have no tool design either (`common-hiring-08`). So stating the need, recording the result of the budget check, recording the consensus to open, opening the vacancy and recording the selection have no operation, and the hand-over reads the selection "as an input fact". Who confirms a coverage finding is with the steward, so the approver named is the candidate owner only. No graph role stands for "a member of the Management Team", so a member's own declaration of a stake has no caller. The graph holds no nodes for operations or permissions.

## `mgmt-ownhiring-03` If the decision that a vacancy cannot be opened until the hire fits the existing budget changes, which entries, specifications, contracts, edges and error codes have to be reviewed for the Management Team's own hiring?

- **Kind:** impact
- **Asked by:** an agent building the change-impact check (or mgmt:role/management-budget-steward)
- **Answered today:** partly
- **How:** Look for a `Rule` node for the decision in the graph and for incoming `governed_by` (none); then search the catalog for the decision's title ("When a team's own check says a planned hire does not fit its operating budget, what can the team do?") and for the code mgmt.declined.hire-does-not-fit-budget in contracts/ and contracts/errors.md; from each slot found follow `documented_by`, and incoming `is_a` to the Management Team's filler and its binding entry.
- **Answer:** Three slot contracts rest on it and say so under "Rules enforced": common-operating-budget-planning (guarantee 7), common-vacancy-definition (precondition 5, guarantee 5) and common-consensus-decision-making (precondition 5, guarantee 7), each with its specification scenarios (for example "A planned hire that does not fit the budget stops the vacancy", "No vacancy is opened for a hire that does not fit the team's budget", "The team cannot agree to open a vacancy for a hire that does not fit its budget"). One typed edge carries it: mgmt:capability/common-vacancy-definition `requires` mgmt:capability/common-operating-budget-planning. One error code: mgmt.declined.hire-does-not-fit-budget. For the Management Team the fillers are mgmt:capability/operating-budget-planning, mgmt:capability/vacancy-definition and mgmt:capability/consensus-decision-making; the first two binding entries restate the rule. The hand-over (contracts/team-hiring-within-procedures.md) has no budget condition and is not affected.
- **Gap:** The decision is no `Rule` node and no policy or invariant in a catalog (the three contracts each say "no policy or invariant in a catalog states it yet"), so nothing is `governed_by` it and the answer comes from a text search, not from the graph. The binding entries are found only by reading them. No tool design exists for the three fillers, so no operation can be scoped. The same holds for the other decisions of 5 December 2026 this journey rests on (no budget confirmation; one consensus before selection; an escalation's outcome is direction only).

## `mgmt-ownhiring-04` What passes from Responsibility coverage review to Membership needs assessment in stage 1, which of it is personal data, and does the need depend on it?

- **Kind:** hand-over
- **Asked by:** mgmt:role/management-responsibilities-steward (or an agent automating stage 1)
- **Answered today:** partly
- **How:** The typed edge between mgmt:capability/responsibility-coverage-review and mgmt:capability/membership-needs-assessment; ontologies/management/knowledge-catalog/contracts/responsibility-coverage-review.md (Outputs, Guarantees 1 to 4, Related capabilities); ontologies/management/tools/operations/responsibility-coverage-review.yaml (read-coverage-findings); the journey's `props.deviations` (stage `need`).
- **Answer:** A confirmed gap passes: which responsibility is not covered. It names no person and is not personal data; the allocation it was read from (which member is responsible for what) is personal data and stays in Responsibilities & TMLUs. An unconfirmed finding is not passed on (mgmt.not-ready.coverage-finding-not-confirmed). The review states no membership need, reallocates nothing and opens no vacancy: the need is stated in Membership needs assessment and is not a consensus decision. The edge is `precedes`, mere order: the need does not depend on the review. The membership steward may read the confirmed findings. Both capabilities sit in one domain, so no cross-domain contract or event applies. The review in this stage is a recorded, deliberate difference from the shape.
- **Gap:** Whether every confirmed gap goes to Membership & hiring or only one that reallocation has not closed, and who confirms a finding, are with the steward (review notes). The slot's contract (common-need-identification) names the team's views as an input but the binding entry says the graph binds a view of responsibilities, not of work against commitments. A finding that a member is overcommitted is an output of the contract but of no operation (mgmt.undecided.overcommitment-measure), and members' commitments have no source while a TMLU for Management Team members is not ratified.

## `mgmt-ownhiring-05` What happens when a Management Team member has a personal stake in a candidate at selection?

- **Kind:** exception
- **Asked by:** mgmt:role/management-consensus-facilitator
- **Answered today:** partly
- **How:** mgmt:journey/mgmt-member-hiring `uses` edges at stage 6 and `props.deviations` (stage `selection`); the typed edges of mgmt:capability/decision-conflict-handling; ontologies/management/knowledge-catalog/contracts/decision-conflict-handling.md (Guarantees, Error behaviour); specifications/decision-conflict-handling.feature; tools/operations/decision-conflict-handling.yaml.
- **Answer:** The stake is handled in mgmt:capability/decision-conflict-handling (Consensus decisions & escalation; owned_by mgmt:role/management-consensus-facilitator), which the journey adds at stage 6 as a deliberate difference; it is `parallel_with` Member selection and `precedes` Consensus decision-making. Promised: the member's part is handled under the conflict-of-interest rule Governance sets and no rule of the team's own; the handling never selects a candidate, and the selection stays the team's consensus decision; a person judges the stake, no AI agent; the record is confidential personal data held in Consensus decisions & escalation. Not promised: whether the member takes part in the discussion or in the consensus. The rule's content is in no catalog, so the caller stops with mgmt.undecided.personal-stake-in-decision and raises it with Governance.
- **Gap:** The rule itself (with the steward). No context-map row carries it from Governance to the Management Team's own Consensus decisions & escalation, so no edge joins the capability to a Rule node for it. Three cases only stop with an `undecided` code: a disputed stake, a stake of the consensus facilitator role holder, and a stake found after the decision or after the hand-over; a stake every member shares has no code at all. The order of the three stage 6 capabilities is not recorded for the hiring journey (the `precedes` edge rests on another journey). Whether any law bears on it is not in the RAG (United States: Delaware, federal and the states involved, not listed; Canada).

## `mgmt-ownhiring-06` Can a person be handed over for employment on what the CEO or the CTO decides after the Management Team has failed to reach consensus on its selection?

- **Kind:** exception
- **Asked by:** mgmt:role/management-membership-steward (or an agent automating the hand-over)
- **Answered today:** yes
- **How:** ontologies/management/knowledge-catalog/contracts/team-hiring-within-procedures.md (Precondition 1, Guarantee 2, first error row); contracts/common-consensus-decision-making.md (Guarantee 8, first error row); the binding entries capabilities/consensus-decision-making.md and capabilities/member-selection.md ("Where a selection without consensus goes"); tools/operations/team-hiring-within-procedures.yaml (hand-over-selected-member).
- **Answer:** No. A selection the team cannot reach by consensus goes to Business Support's coaching and then to the CEO or the CTO (mgmt:capability/own-deadlock-handling, same subdomain). What the CEO or the CTO decides is direction to the team, not its selection: the matter returns to the team, which must reach consensus on a person itself. Until it does, the hand-over is refused with mgmt.not-ready.own-member-not-selected and nobody is handed over (scenario "Nobody is handed over on the outcome of an escalation alone"). The same holds at stage 3: no vacancy is opened on an escalation's outcome alone.
- **Gap:** None for the answer itself. The graph does not carry it: no typed edge joins mgmt:capability/consensus-decision-making or mgmt:capability/member-selection to mgmt:capability/own-deadlock-handling (the slot's `precedes` edge leads to bss:capability/consensus-facilitation, the other teams' route), and Own-deadlock handling has no catalog entry, specification or contract. Not recorded: what happens if the team still cannot reach consensus after the matter returns to it; whether the CEO or the CTO gives the direction for a hire; the criteria for a persistent deadlock (mgmt.undecided.persistent-deadlock-criteria).
