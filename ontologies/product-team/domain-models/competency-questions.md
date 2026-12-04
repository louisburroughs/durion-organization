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
