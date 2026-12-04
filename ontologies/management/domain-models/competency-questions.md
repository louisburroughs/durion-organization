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
