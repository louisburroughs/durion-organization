---
id: bss:domain-model/competency-questions
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Business Support Team: competency questions

Questions the ontology must be able to answer ([guide 6](../../../guidelines/product-ontology/06-quality.md), "Competency questions"; [how-to](../../../guidelines/product-ontology/08-how-to-build.md) step 20). A question it cannot answer is a gap to fill. Test against them before a release, and add a question whenever a person or an agent asks something the ontology could not answer (how-to step 21).

So far this file holds only the questions for the journey *Hiring a team member* (`pt:journey/member-hiring`), proposed by the `bss-people-enablement` domain agent for the People Enablement domain on 4 December 2026 and tested by it against the graphs and catalog as they stood that day. They are **Proposals**: none is agreed. Each answer was read from the graph or the catalog, not from outside knowledge. Where a gap was a plain mismatch between a contract and the graph (a rule a contract enforces with no `governed_by` edge, a stale note), it was fixed the same day; the entries below record what the test found.

Result on 4 December 2026: **1 answered, 6 partly, 1 not** (of 8).

## `bss-hiring-01` What must be true before preliminary candidate screening can start for a team's role, and which of those conditions is produced by another capability?

- **Kind:** dependency
- **Asked by:** bss:role/candidate-screener; an agent building the screening-request intake
- **Answered today:** partly
- **How:** Catalog: ontologies/business-support/knowledge-catalog/contracts/preliminary-candidate-screening.md, sections Preconditions, Inputs and Related capabilities. Graph: inbound and outbound requires/precedes/parallel_with edges of bss:capability/preliminary-candidate-screening (business-support and management graph.yaml).
- **Answer:** Two preconditions: the team has an open role (the vacancy is opened at stage 3) and the team has asked for screening; no request, no screening. Screening guides are an input needed always, from People-practice training & materials. In the graph, mgmt:capability/hiring-procedures precedes bss:capability/preliminary-candidate-screening, and screening is parallel_with bss:capability/recruiting-partner-search. Rules: governed_by bss:policy/screening-is-advisory, pt:policy/team-selects-its-own-members, pt:invariant/consensus-not-voting, mgmt:policy/hiring-within-corporate-procedures.
- **Gap:** (1) The contract makes 'open role' a precondition (error bss.not-ready.role-not-open), but the graph edge from mgmt:capability/hiring-procedures is only precedes, not requires: the two disagree on whether it is a prerequisite. (2) The input 'Screening criteria' is Open in both source and need; bss:capability/screening-criteria-definition is a candidate with no catalog entry, no edge to the screening capability and no uses edge from the journey. (3) No edge shows the screening guides as a dependency on bss:capability/hiring-and-interviewing-training.

## `bss-hiring-02` If the policy 'screening is advisory' changes, which capabilities, subdomains, terms and contract clauses, in any team, have to be looked at again?

- **Kind:** impact
- **Asked by:** an agent building an impact check for rule changes; the steward of bss:policy/screening-is-advisory (not named)
- **Answered today:** yes
- **How:** Graph: start at bss:policy/screening-is-advisory, follow governed_by edges inbound in all four graphs, plus relates_to inbound from Concept nodes; then follow each capability's documented_by edges to its contract and specification. Catalog: each contract's 'Rules enforced' section names the clauses.
- **Answer:** Governed by it: bss:subdomain/candidate-screening-support, bss:capability/preliminary-candidate-screening, bss:capability/hiring-and-interviewing-training, mgmt:capability/hiring-procedures, mgmt:capability/new-hire-intake, pt:capability/member-selection-and-hiring. Term: bss:term/advice-as-opposed-to-approval. In contracts/preliminary-candidate-screening.md it carries precondition 2 and guarantees 1, 3 and 4; the cross-domain contract candidate-screening-support-to-membership-hiring-screened-candidates.md cites it under Permitted interactions.
- **Gap:** Small: contracts and individual scenarios are not governed_by the rule in the graph, so the clause-level impact (which guarantee, which scenario, which error code such as bss.declined.selection-stays-with-team) is found only by reading each contract's 'Rules enforced' section, not by traversal.

## `bss-hiring-03` When the Management Team changes a role or pay framework, which People Enablement capabilities must act, how does People Enablement learn of the change, and what happens to a vacancy that is already open?

- **Kind:** impact
- **Asked by:** bss:role/people-practice-trainer
- **Answered today:** partly
- **How:** Graph: start at mgmt:capability/role-and-pay-frameworks, follow requires inbound; start at mgmt:policy/published-roles-and-base-pay and bss:policy/people-practice-materials-follow-management-frameworks, follow governed_by inbound. Catalog: contracts/role-and-pay-framework-alignment.md (Inputs, Guarantees, Error behaviour, Open questions).
- **Answer:** bss:capability/role-and-pay-framework-alignment and bss:capability/hiring-and-interviewing-training both require mgmt:capability/role-and-pay-frameworks and are governed_by mgmt:policy/published-roles-and-base-pay; alignment precedes training. Guarantee 2: the change is carried into the affected training and materials and each correction is approved by the candidate role bss:role/people-practice-trainer. A suspected fault in the framework is referred to the Management Team, not corrected (bss.declined.framework-fault-referred).
- **Gap:** (1) The input 'Notice of a framework change' has no agreed message: source is Open (contract open question 1; policy open question 1). (2) A framework change while a vacancy is open returns bss.undecided.framework-change-during-open-vacancy: not decided. (3) Whether the capability is really used at stage 3, where no Business Support role is listed in the journey's stage roles, is open (contract open question 2). (4) Whether the screening guides fall under the same policy is not stated.

## `bss-hiring-04` Where does the disposal of the records of candidates who were not hired sit, which role is accountable, which roles contribute, and which rule governs it?

- **Kind:** placement
- **Asked by:** pt:role/membership-coordinator; an agent building the stage-7 work queue
- **Answered today:** partly
- **How:** Graph: bss:capability/non-hire-record-disposal, follow part_of, owned_by, relates_to and governed_by; pt:journey/member-hiring props.stages[6].roles. Catalog: capabilities/non-hire-record-disposal.md (Where it sits, Roles, Rules it depends on).
- **Answer:** It sits in bss:subdomain/candidate-screening-support (People Enablement). Accountable (candidate, not agreed): bss:role/candidate-screener. It relates_to bss:subdomain/records-management-retention (retention schedule, disposal method, legal holds) and bss:subdomain/privacy-data-protection (retention rules for candidates' personal data). Stage 7 of the journey lists bss:role/candidate-screener and pt:role/membership-coordinator. Only what Candidate screening support holds is disposed of here; the team disposes of what it keeps itself.
- **Gap:** (1) No governed_by edge leaves the capability: the retention and legal-hold rules are in the domain map only, with no Rule node and no catalog entry (they belong to Data Management & Security; needs agreement from bss-data-management-security). (2) No contributing role relates_to the capability; bss:role/records-manager appears only in a Business Support journey's stage roles. (3) The capability is basis: proposal and is not named in the domain map. (4) No role is agreed, so the accountable role is a candidate only.

## `bss-hiring-05` What happens when a legal hold covers non-hire records at the moment the retention period ends, and how does the hold reach Candidate screening support?

- **Kind:** exception
- **Asked by:** bss:role/candidate-screener; an agent building the disposal job
- **Answered today:** partly
- **How:** Catalog: contracts/non-hire-record-disposal.md (Guarantees 3, Error behaviour, Open questions 1) and specifications/non-hire-record-disposal.feature (scenario 'A legal hold suspends disposal'). Graph: edges of bss:capability/non-hire-record-disposal toward bss:capability/legal-hold-handling.
- **Answer:** The records are not disposed of while the hold applies and return to the retention schedule when it is lifted; the caller gets bss.declined.records-under-legal-hold and waits for Records management & retention to lift the hold. Legal, Disputes & claims and Compliance may each request a hold from Records management & retention (capability entry, Exceptions).
- **Gap:** The behaviour is answered; the hand-over is not. No context-map row and no cross-domain contract carries a legal hold or the retention schedule from Records management & retention to Candidate screening support, and there is no typed edge between bss:capability/non-hire-record-disposal and bss:capability/legal-hold-handling or bss:capability/retention-schedule-management. No state model names the states of an applicant record (held, retained, disposed).

## `bss-hiring-06` What happens when the recruiting partner a team chose withdraws before terms are agreed, or Contract support's outside provider cannot deliver the contract draft?

- **Kind:** exception
- **Asked by:** bss:role/recruiting-partner-liaison
- **Answered today:** no
- **How:** Catalog: contracts/recruiting-partner-engagement-support.md, Error behaviour and Open questions 5. Graph: outbound edges of bss:capability/recruiting-partner-engagement-support (part_of, relates_to, owned_by, documented_by only).
- **Answer:** The ontology does not say. Both rows of the Error behaviour table are 'Open: no source covers it', with no code, no guarantee and no next step.
- **Gap:** A decision on both cases, then two error codes in contracts/errors.md (the second for Legal to define; needs agreement from bss-legal), a scenario each in the specification, and, if a withdrawal sends the team back to the search, a typed edge from engagement support to bss:capability/recruiting-partner-search. The capability has no governed_by edge at all: the rules it leans on (contract signature, who buys) are not catalog entries.

## `bss-hiring-07` What crosses between Candidate screening support and a Product Team's Membership & hiring, in each direction, and which of it is personal data?

- **Kind:** hand-over
- **Asked by:** an agent building the interface between screening and the team's selection; pt:role/membership-coordinator
- **Answered today:** partly
- **How:** Graph: bss:subdomain/candidate-screening-support, follow documented_by to bss:contract/candidate-screening-support-to-membership-hiring-screened-candidates, then relates_to (role: shared-meaning) to the terms. Catalog: that contract's Exposed, Required, Permitted interactions and Shared meaning sections.
- **Answer:** Exposed to the team: screened candidates (personal data; held in Candidate screening support and by the team once handed back). Required from the team: the screening request (no personal data), screening criteria (Open) and the end of the hiring (Proposed). Shared terms: bss:term/screened-candidates, bss:term/preliminary-screening, bss:term/candidate-shortlist, bss:term/non-hire-record, pt:term/candidate-person, pt:term/selection-of-a-member. The team may ask or not and decides by consensus; Candidate screening support may not select, reject, gate or run a background check.
- **Gap:** (1) Neither context map says what each direction of 'Two-way' carries; the contract's reading is Proposed. (2) How Candidate screening support learns that a hiring has ended is not stated, yet bss:capability/non-hire-record-disposal starts from it. (3) Privacy requirements for candidate data crossing the link are not written (Privacy & data protection). (4) No capability and no context-map row hands the selected person's applicant record to Human Resources (non-hire-record-disposal contract, open question 2; needs agreement from mgmt-human-resources). (5) One term is still to be chosen between 'non-hire record' and 'unsuccessful candidates' records'.

## `bss-hiring-08` What crosses between Recruiting partner sourcing and a Product Team when the team asks for a partner search or for help engaging a partner, and which Product Team subdomain is on the other side?

- **Kind:** hand-over
- **Asked by:** bss:role/recruiting-partner-liaison; an agent building the stage-4 request forms
- **Answered today:** partly
- **How:** Graph: bss:subdomain/recruiting-partner-sourcing, look for documented_by to a cross-domain contract (none); bss:capability/recruiting-partner-search and bss:capability/recruiting-partner-engagement-support, follow relates_to and precedes. Catalog: contracts/recruiting-partner-search.md and contracts/recruiting-partner-engagement-support.md, Inputs, Outputs and Open questions 1.
- **Answer:** From the capability contracts only. Search: in, the request and the hiring need; out, the fitting partners (each recommendation approved by the candidate role bss:role/recruiting-partner-liaison) or a notice that none fits; partner requirements go to Sourcing & purchasing advice. Engagement: in, the request and the chosen partner; out, agreed terms and a signed contract, or a contract routed to the Management Team for signature above the delegated limits. No personal data in either. Search precedes engagement (not requires). The engagement capability relates_to pt:subdomain/purchasing-outside-services.
- **Gap:** No context-map row links Recruiting partner sourcing to the Product Teams in either team's map, so no cross-domain contract exists and the subdomain has no documented_by edge. The Product Team side (Membership & hiring) is marked Proposed in both contracts; bss:capability/recruiting-partner-search has no relates_to edge to any Product Team subdomain. Adding the row touches both teams' context maps (needs agreement from pt-management). There is also no edge from a partner's shortlist into screening (bss:capability/application-intake is a candidate outside the journey).
