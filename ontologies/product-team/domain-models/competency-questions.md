---
id: pt:domain-model/competency-questions
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Product Team: competency questions

Questions the ontology must be able to answer ([guide 6](../../../guidelines/product-ontology/06-quality.md), "Competency questions"; [how-to](../../../guidelines/product-ontology/08-how-to-build.md) step 20). A question it cannot answer is a gap to fill. Test against them before a release, and add a question whenever a person or an agent asks something the ontology could not answer (how-to step 21).

So far this file holds only the questions for the journey *Hiring a team member* (`pt:journey/member-hiring`), proposed by the `pt-management` domain agent for the Management domain on 4 December 2026 and tested by it against the graphs and catalog as they stood that day. They are **Proposals**: none is agreed. Each answer was read from the graph or the catalog, not from outside knowledge. Where a gap was a plain mismatch between a contract and the graph (a rule a contract enforces with no `governed_by` edge, a stale note), it was fixed the same day; the entries below record what the test found.

Result on 4 December 2026: **2 answered, 5 partly, 1 not** (of 8).

## `pt-hiring-01` What must be true before the team can select a candidate (stage 5), and which capability makes each of those things true?

- **Kind:** dependency
- **Asked by:** pt:role/membership-coordinator
- **Answered today:** yes
- **How:** Start at pt:capability/member-selection-and-hiring; follow outgoing `requires` edges in ontologies/product-team/knowledge-graph/graph.yaml and incoming `precedes` edges in the Business Support graph; confirm in ontologies/product-team/knowledge-catalog/contracts/member-selection-and-hiring.md, section Preconditions.
- **Answer:** Two things are required: the need for a new member agreed by consensus (requires pt:capability/consensus-decision-making) and a vacancy opened within corporate hiring procedures (requires mgmt:capability/hiring-procedures). The team must also have interviewed the candidates (contract precondition 3). Preliminary screening and hiring training only precede it (bss:capability/preliminary-candidate-screening, bss:capability/hiring-and-interviewing-training, both `precedes`); screening is not a precondition (bss:policy/screening-is-advisory).
- **Gap:** None for the question. Precondition 3 (candidates interviewed) is in the contract only: no capability or edge produces it, and who interviews is an open question (contract, open question 5).

## `pt-hiring-02` What brings a membership gap to the team's decision at stage 1, and does the consensus decision depend on the allocation that surfaced the gap?

- **Kind:** dependency
- **Asked by:** pt:role/tmlu-steward
- **Answered today:** partly
- **How:** Start at pt:capability/responsibility-allocation; follow `triggers`; then look for a `requires` edge from pt:capability/consensus-decision-making back to it. Compare with the Related capabilities tables in contracts/responsibility-allocation.md and contracts/consensus-decision-making.md.
- **Answer:** Graph: pt:capability/responsibility-allocation `triggers` pt:capability/consensus-decision-making (a surfaced gap goes to the team with no separate request). Allocation never decides the need itself (responsibility-allocation contract, guarantee 3). The consensus contract also states that consensus-decision-making `requires` responsibility-allocation at stage 1, for this journey only (precondition 3).
- **Gap:** An edge: the `requires` edge from pt:capability/consensus-decision-making to pt:capability/responsibility-allocation is in the contract but not in the graph, so a graph traversal gives a different answer from the catalog. Also no criterion says what makes a gap a membership need (responsibility-allocation contract, open question 2); that is left to the decision, not a missing value.

## `pt-hiring-03` If the invariant 'consensus, not voting' changed, which capabilities used by the hiring journey would have to be reviewed, in every team?

- **Kind:** impact
- **Asked by:** pt:role/consensus-facilitator
- **Answered today:** yes
- **How:** Start at pt:invariant/consensus-not-voting; follow incoming `governed_by` edges in all three graphs; intersect with the targets of `uses` edges from pt:journey/member-hiring. For the guarantees touched, read 'Rules enforced' in each capability's contract.
- **Answer:** Product Team: pt:capability/consensus-decision-making, pt:capability/member-selection-and-hiring, pt:capability/operating-budget-planning, pt:capability/responsibility-allocation (and pt:subdomain/consensus-decisions-escalation). Business Support: bss:capability/budget-planning-advice, bss:capability/hiring-and-interviewing-training, bss:capability/preliminary-candidate-screening. Management: mgmt:capability/hiring-procedures. The contracts name the guarantees: for example consensus contract guarantees 1 to 3, selection contract guarantee 3, budget contract precondition 1 and guarantee 4.
- **Gap:** None for the list. The link from a rule to the individual scenarios and guarantees it shows in is in the contracts' text only, not in the graph, so that part is a catalog lookup, not a traversal.

## `pt-hiring-04` If the Management Team's policy 'hire approval on published conditions only' changed, what on the team's side of the journey would change?

- **Kind:** impact
- **Asked by:** an agent building the impact check for a change to a rule
- **Answered today:** partly
- **How:** Start at mgmt:policy/hire-approval-on-published-conditions; follow incoming `governed_by` edges in all graphs; then read 'Rules enforced' in contracts/member-selection-and-hiring.md and the statement of policies/team-selects-its-own-members.md.
- **Answer:** Graph: only Management Team nodes are governed by it (mgmt:capability/new-hire-intake, offer-of-employment, conditions-of-employment-publication, employment-eligibility-verification, pre-employment-background-check, mgmt:subdomain/talent-acquisition). Catalog: the team's selection contract lists the policy under Rules enforced for guarantee 5 (after hand-over the hire is approved against published conditions only), and pt:policy/team-selects-its-own-members point 4 restates it and names it under 'Depends on rules held elsewhere'.
- **Gap:** An edge: no `governed_by` edge from pt:capability/member-selection-and-hiring to mgmt:policy/hire-approval-on-published-conditions, although its contract lists the rule; and the graph has no edge between the two rule nodes for 'depends on rules held elsewhere'. A traversal therefore misses the Product Team side. The Product Team context-map row also does not say the hire is approved against the conditions only (cross-domain contract, open question 1).

## `pt-hiring-05` Where does the check of a planned hire against the team's budget sit, which role is accountable for it, and where does the cost of the planned hire come from?

- **Kind:** placement
- **Asked by:** pt:role/team-finance-steward
- **Answered today:** partly
- **How:** Stage 2 of pt:journey/member-hiring (`uses`, props.stage 2) to pt:capability/operating-budget-planning; follow `part_of` and `owned_by`; read props.stages[1].roles on the journey node; then contracts/operating-budget-planning.md, Inputs.
- **Answer:** It sits in Team budget & P&L (pt:subdomain/team-budget-pl, Finance domain), in pt:capability/operating-budget-planning, `owned_by` pt:role/team-finance-steward (candidate). Stage 2 lists pt:role/team-finance-steward and bss:role/pricing-and-budget-advisor. The contract says the cost of the planned hire comes from Membership & hiring, from the Membership coordinator, and is a cost for a position, not a person.
- **Gap:** A context-map row and a stage role: no row carries the cost of a planned hire from Membership & hiring to Team budget & P&L, and stage 2 does not list pt:role/membership-coordinator although the specification names that role as the source (budget contract, open question 4). All roles are candidates; who holds them is parked in the Management domain map's open questions.

## `pt-hiring-06` What happens when the team does not reach consensus on any candidate?

- **Kind:** exception
- **Asked by:** pt:role/consensus-facilitator
- **Answered today:** partly
- **How:** specifications/member-selection-and-hiring.feature, scenario 'Nobody is selected without consensus'; contracts/member-selection-and-hiring.md, Guarantees and Error behaviour; contracts/consensus-decision-making.md, Error behaviour; contracts/errors.md for the code.
- **Answer:** No candidate is selected and no hire is handed over to the Management Team (selection contract, guarantee 3; code pt.declined.consensus-not-reached; pt:invariant/consensus-not-voting). No vote or tie-breaker may settle it (pt.declined.vote-or-tie-breaker). In general the team may keep working, ask Business Support for coaching and advice, or escalate an unresolved issue to the Management Team (consensus contract, guarantee 3).
- **Gap:** A decision and a journey link: what the team does next is 'open for hiring specifically' (selection contract, third error row; capability entry, Exceptions). The journey node has no branch or `hands_to` to a disagreement or escalation journey, the error codes are not graph nodes, and the criteria for persistent deadlock are undefined (domain map, open question 2).

## `pt-hiring-07` What does the team do when a hire it selected is declined at intake on a published condition, or when the selected person withdraws before employment starts?

- **Kind:** exception
- **Asked by:** pt:role/membership-coordinator
- **Answered today:** no
- **How:** contracts/member-selection-and-hiring.md, Error behaviour (closing note) and open question 3; ontologies/management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md and contracts/new-hire-intake.md, Error behaviour; props.stages and hands_to of pt:journey/member-hiring.
- **Answer:** The ontology names the two events but not the team's response. The Management contracts define mgmt.declined.published-condition-not-met (the hire is declined on that condition, no employment agreement is prepared, 'the team decides what to do with its vacancy; what happens to the vacancy and the selection is Open') and mgmt.withdrawn.selected-person-withdrew (Open). The team's own contract says what it does when the hire comes back is Open.
- **Gap:** A decision, then a stage or branch: whether the vacancy stays open, whether the team returns to stage 4 or 5, and what the team is told about a decline (cross-domain contract, open question 3). The journey has seven linear stages with no return path, and no Product Team specification scenario or error code covers either case. Needs agreement from mgmt-human-resources.

## `pt-hiring-08` What crosses between Membership & hiring and Talent acquisition when the selected hire is handed over (stage 6), in each direction, and what may not cross?

- **Kind:** hand-over
- **Asked by:** an agent building the hand-over message from the team to new-hire intake
- **Answered today:** partly
- **How:** Start at pt:subdomain/membership-hiring; follow `documented_by` to mgmt:contract/talent-acquisition-to-membership-hiring-procedures-and-hires; read Exposed, Required and Permitted interactions; cross-check Outputs in contracts/member-selection-and-hiring.md; in the graph, mgmt:capability/new-hire-intake `requires` pt:capability/member-selection-and-hiring and pt:role/membership-coordinator `relates_to` mgmt:capability/offer-of-employment.
- **Answer:** From the team: the selected person's identity and the published role (vacancy) the person was selected for; personal data, held in Membership & hiring until hand-over, then in Human Resources. To the team: the hire approval, or the decline and the condition it rests on, and the employee handed back when intake is complete. Not to cross: the findings of a check (Proposed in the contract). The team does not make the offer; the Membership coordinator hands over the selection the offer is made on.
- **Gap:** An agreed message: which further facts about the selected person are handed over is Open (selection contract, open question 1; cross-domain contract, open question 5), and no context-map row carries Business Support's applicant record to Human Resources. The two context maps word the row differently, and what the team is told about the offer and its answer is open. Needs agreement from mgmt-human-resources.

The questions below are for the journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`): the Product Team's part of it, New member onboarding and the hand-over from and back to the Management Team. They were proposed by the `pt-management` domain agent for the Management domain on 4 December 2026 and tested by it against the graphs, the catalog and the tool designs as they stood that day. They are **Proposals**: none is agreed. Each answer was read from the graph, the catalog or the tool designs, not from outside knowledge. Nothing was fixed during this test; the entries record what it found.

Result on 4 December 2026: **2 answered, 3 partly, 1 not** (of 6).

## `pt-employment-01` What must be true before the team receives a hired person as a new member and starts onboarding, and which capability makes each of those things true?

- **Kind:** dependency
- **Asked by:** pt:role/membership-coordinator
- **Answered today:** yes
- **How:** Start at pt:capability/new-member-onboarding in ontologies/product-team/knowledge-graph/graph.yaml; follow outgoing `requires`; in the Management graph follow incoming `precedes` and the `requires` of mgmt:capability/new-hire-intake. Confirm in ontologies/product-team/knowledge-catalog/contracts/new-member-onboarding.md (Preconditions) and in the preconditions of pt:operation/new-member-onboarding/record-member-arrival (tools/operations/new-member-onboarding.yaml).
- **Answer:** Two things. New-hire intake has handed the person back to the team as an employee (requires mgmt:capability/new-hire-intake: 'Onboarding of a hired person starts only because intake handed the employee back to the team'; contract precondition 1; code pt.not-ready.employee-not-handed-back otherwise). And the person is the one the team selected (precondition 2, made true by pt:capability/member-selection-and-hiring, which intake itself `requires`). Set-up of devices and accounts only comes before it: mgmt:capability/joiner-and-leaver-setup `precedes` onboarding, 'order only, no source makes it a condition'.
- **Gap:** None for the answer itself. Precondition 2 is reached only by a second hop through intake (no edge from onboarding to member-selection-and-hiring, by the contract's own choice). Both preconditions hold only 'for a member who was hired': what stands in their place for a member arriving by transfer, exchange or team rebuild is not recorded, although pt:journey/member-exchange, pt:journey/team-rebuild and mgmt:journey/product-team-rebuild also use the capability.

## `pt-employment-02` Where does the onboarding of a new member sit, which role is accountable for it, which roles contribute, and which of them may record each step?

- **Kind:** placement
- **Asked by:** an agent building the access set-up for a Product Team's onboarding tool
- **Answered today:** yes
- **How:** pt:capability/new-member-onboarding: `part_of`, `owned_by`, incoming role `relates_to`; props.stages[8].roles of mgmt:journey/new-hire-employment in the Management graph; then `callers` of each operation in ontologies/product-team/tools/operations/new-member-onboarding.yaml and the bundles in tools/access-capabilities.yaml.
- **Answer:** It sits in Membership & hiring (pt:subdomain/membership-hiring, Management domain). Accountable candidate role: pt:role/membership-coordinator (owned_by). Contributing: pt:role/tmlu-steward ('Scheduling of the new member's first TMLU negotiation') and pt:role/continuity-steward ('Bringing of successor members up to speed on single-holder responsibilities'). Stage 9 lists mgmt:role/people-and-pay-framework-steward and pt:role/membership-coordinator for the hand-over. Callers: record-member-arrival, membership coordinator only; record-member-introduction, membership coordinator and continuity steward; hand-over-new-member, membership coordinator and TMLU steward; read-onboarding-progress, all three. Every operation is `ai_agent: with_person`, no approval; all four permissions touch personal data. Three bundles carry this: pt:access/new-member-onboarding-coordination and one each for the TMLU steward and the continuity steward.
- **Gap:** The structure is answered. Not answered: the graph gives the capability a secondary mode ai-autonomous, but no operation may be called unattended (contract open question 8, undecided). The graph has no role for a team member as such, so the new member and the members who introduce them are not callers. All roles are candidates; who holds them is parked in the Management domain map's open questions.

## `pt-employment-03` If the policy 'the team keeps its own TMLU records' changed, which capabilities, contracts, operations and error codes would have to be reviewed, in every team?

- **Kind:** impact
- **Asked by:** pt:role/tmlu-steward (or an agent building the impact check for a change to a rule)
- **Answered today:** partly
- **How:** Start at pt:policy/team-keeps-its-own-tmlu-records; follow incoming `governed_by` in all four graphs; from each capability follow `documented_by`; then read 'Rules enforced' in contracts/new-member-onboarding.md, the 'Rule' column of contracts/errors.md and the header of tools/operations/new-member-onboarding.yaml; compare with 'Governs' and `graph_nodes` in policies/team-keeps-its-own-tmlu-records.md.
- **Answer:** Graph: pt:subdomain/responsibilities-tmlus, pt:capability/tmlu-record-keeping, pt:capability/new-member-onboarding and, in the Business Support graph, bss:capability/new-member-onboarding are governed by it. No Management or Technical Team node is. Documents: pt:specification/new-member-onboarding and pt:contract/new-member-onboarding (guarantee 3, the second Outputs row, the third error row). Error code: pt.not-permitted.tmlu-content-not-held-here names the policy as its rule. Tool design: all four onboarding operations carry the rule ('no operation here takes, sets, holds or returns a commitment of the member or the content of a TMLU'); guarantee 3 is listed by three of them.
- **Gap:** Operations, permissions and error codes are not graph nodes, so that part is a file lookup, not a traversal. The policy's 'Governs' section lists only the Product Team's onboarding entry: it misses bss:capability/new-member-onboarding, and pt:capability/tmlu-record-keeping has no catalog entry, specification or contract to review. The policy has four points (point 3 is the Management Team's side, point 4 is Proposed) but is one Rule node, so a change to one point cannot be scoped. The Governance rule it depends on (the TMLU procedures) has no catalog entry and no edge.

## `pt-employment-04` What crosses to Membership & hiring when the Management Team hands the employee back (stage 9), what does onboarding pass on inside the team, and what may never be passed on?

- **Kind:** hand-over
- **Asked by:** an agent building the receipt of intake's hand-back in a Product Team
- **Answered today:** partly
- **How:** `events` of ontologies/management/tools/operations/new-hire-intake.yaml (mgmt:event/new-hire-intake/employee-handed-back) and its cross-domain contract mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires (Exposed, Open question 2); then Inputs and Outputs of contracts/new-member-onboarding.md and the inputs, outputs and `events` of tools/operations/new-member-onboarding.yaml.
- **Answer:** In: one fact, 'The employee, handed back to the team' (that the person is employed by Durion and is a member of the team), emitted by mgmt:operation/new-hire-intake/hand-over-employee to pt:subdomain/membership-hiring; personal data, held in Human Resources and, as the team's own record that the member has joined, in Membership & hiring. On, inside the team: 'that a new member has joined and their first TMLU negotiation is due', to Responsibilities & TMLUs (context-map link 'new members'; same domain, so no cross-domain contract). Never: a commitment of the member or the content of a TMLU (pt.not-permitted.tmlu-content-not-held-here). Nothing goes back to the Management Team: the capability emits no event.
- **Gap:** Which further facts come with the hand-back (start date, published role, work location, readiness of access) is open, and neither context map's row names the hand-back. The two tool designs do not mirror each other: the Management side emits the event, the Product Team file has `events: []` and names it only in an input note, so nothing binds record-member-arrival to it. Two further inputs have `from: open` (devices and accounts set up; the single-holder responsibility of a successor): no context-map row carries either. Needs agreement from mgmt-human-resources.

## `pt-employment-05` What does onboarding do when the employee has been handed back and their devices and accounts are not set up?

- **Kind:** exception
- **Asked by:** pt:role/membership-coordinator
- **Answered today:** partly
- **How:** contracts/new-member-onboarding.md (Inputs row 2, the note under Preconditions, Error behaviour row 4); code pt.undecided.member-joined-without-working-access in contracts/errors.md; errors of pt:operation/new-member-onboarding/record-member-introduction; the `precedes` edge from mgmt:capability/joiner-and-leaver-setup in the Management graph; the `relates_to` edge from the capability to mgmt:subdomain/workplace-technology-support.
- **Answer:** The ontology says what is certain and marks the rest undecided. The arrival may be recorded: record-member-arrival does not depend on the set-up, which only `precedes` onboarding. At the introduction the caller 'stops and raises the open question' (pt.undecided.member-joined-without-working-access; what is guaranteed afterwards is Open). The set-up itself sits with the Management Team (Workplace technology & support), not with the team.
- **Gap:** A decision: whether the set-up is a condition of the hand-over or of onboarding (already put to the steward). The fact has no route to the team: the input is `from: open`, no context-map row carries it and no operation reads it, so the team's tool could not tell that the set-up is missing. No specification scenario covers the case, and the error code is not a graph node.

## `pt-employment-06` What does the team do with a member it has received when the employment does not hold after the hand-back, or the person leaves during onboarding?

- **Kind:** exception
- **Asked by:** pt:role/membership-coordinator
- **Answered today:** no
- **How:** contracts/new-member-onboarding.md (closing note of Error behaviour, guarantee 5, Rules enforced); the header and `open_questions` of tools/operations/new-member-onboarding.yaml and specifications/new-member-onboarding.feature; ontologies/management/knowledge-catalog/contracts/new-hire-intake.md (Inputs, 'That the employment agreement is in force'); code mgmt.undecided.eligibility-unverified-after-agreement; outgoing edges of pt:capability/new-member-onboarding.
- **Answer:** The ontology says only what onboarding may not do: it never employs the person, never tests them against a condition of employment and never ends their employment (guarantee 5; mgmt:invariant/only-management-ends-employment). For the case itself it says there is nothing: 'A person who leaves, or whose employment does not hold, after onboarding has started has no code: no source says what onboarding does', and no operation handles it. The case can arise: intake hands the employee back once the employment agreement is in force, and the agreement `precedes` eligibility verification.
- **Gap:** A decision, then a scenario, an error code and an edge: what the team is told, whether the team's own record that the member has joined is undone and where that sits, and whether a first TMLU negotiation already scheduled is stopped. No edge joins onboarding to pt:capability/member-departure-handling, pt:capability/member-removal-from-team or mgmt:capability/termination-decision, and nothing crosses back from the Management Team after the hand-back. Guarantee 5 has no specification scenario. Needs agreement from mgmt-human-resources.
