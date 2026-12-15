---
id: mgmt:catalog/capability/termination-decision
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/termination-decision]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation; Governance; Decisions from review, "Who owns employment termination?", "Who owns the TMLU procedures?", "Who decides the outcome of a complaint about a Management Team member?")
  - ontologies/management/domain-models/context-map.md (Governance to Employment & separation, original TMLUs for termination cases)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/collective-separation-measures
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 1)
---

# Termination decision

Makes the decision to terminate employment, which is reserved to the Management Team.

No law is stated here. The RAG holds no source on the grounds or the process for ending a person's employment, in the US (federal or any state) or in Canada. See Open questions.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row: "the decision to terminate employment (reserved to the Management Team) and carrying it out"; Decisions from review, "Who owns employment termination?"). A subdomain says where the responsibility lives; it does not act, and it does not say who decides.

From the graph's `relates_to` edge and the context map: a termination case draws on the original TMLU, which Governance holds for cases that lead to termination (context-map row Governance to Employment & separation, "Original TMLUs for termination cases").

## Roles

- Deciding: **the Chief executive officer and the Chief technology officer together, by consensus** (`mgmt:role/chief-executive-officer`, `mgmt:role/chief-technology-officer`). If they cannot agree they seek advice, and neither breaks the tie. A C-level executive's termination goes to the board (`mgmt:role/board-member`). Decided 7 December 2026 (steward survey Human Resources 1; Management domain map, Decisions from review, "Who decides a termination?"; founder intention I-12).
- Accountable: Employment and separation officer (`mgmt:role/employment-and-separation-officer`; prepares and records the termination case from the original TMLU held by Governance). The Board, 12 December 2026: the owner of the capability, while the decision stays with the deciders above, so neither founder becomes a tie-breaker.
- Contributing: Employee relations investigator (`mgmt:role/employee-relations-investigator`; investigation findings behind a conduct-based case).
- In `mgmt:journey/management-member-complaint`, stage 5, the Chief executive officer, the Chief technology officer and the Board member are the roles at the decision on the outcome, where this capability is used.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only. Provider: in-house. Reason given in the graph: the decision is reserved to the Management Team and carries accountability that cannot be delegated to AI.

## Starts when

A termination case about an employee is put for decision. In `mgmt:journey/collective-separation` (stage 5): the people affected by a collective separation measure are passed on for the termination decision, after the notices and consultation that apply are done ([Collective separation measures](collective-separation-measures.md), contract guarantee 4). In `mgmt:journey/termination`: stage 4.

## Ends when

For each person, the decision is made and recorded: employment is to be terminated, or it is not. A decision to terminate is passed to [Termination execution](termination-execution.md), which carries it out.

## Exceptions

Settled by recorded decisions:

- A team cannot make this decision. A team may remove a member from the team, but not from the company: team removal does not terminate employment ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md)).
- A collective separation measure ends nobody's employment itself: each termination is a termination decision ([Collective separation measures](collective-separation-measures.md), contract guarantee 5).
- A resignation is the member's own act, not a termination decision: it starts in the member's team and passes to Employment & separation for the employment side (Management domain map, Decisions from review, "Where is a team member's resignation handled?").
- The outcome of a complaint about a Management Team member is decided by the C-level executives for a member below C-level and by the board for a C-level executive (Decisions from review). Whether that outcome, when it is the end of the person's employment, is this termination decision or comes before it is not recorded.
- The CEO and the CTO decide together, by consensus, with advice and no tie-breaker if they cannot agree; Employment & separation prepares and carries out the case; a C-level executive's termination goes to the board (steward survey Human Resources 1).

Not settled; each is an open question:

- The grounds on which employment may be ended, and the steps that must come first.
- Whether a case that does not rest on the member's conduct or TMLU (a collective separation) draws on the original TMLU at all.
- What happens to a person a team has removed when no termination is decided (invariant, open question).

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- "Governance ... the TMLU procedures, and the original TMLUs for cases that lead to termination" (Management domain map, Governance row). Recorded; no catalog rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. A termination case and its decision are personal data. The original TMLU reaches the case from Governance, which is in another domain; how the two statements fit is not recorded.
- [Advance notice of a collective separation](../policies/advance-notice-of-a-collective-separation.md) (external constraint, draft; US federal and Canada federal only): bears on when a decision in a collective separation may be carried out. Whether it applies to Durion is not known.

## Used by

- `mgmt:journey/collective-separation`, stage 5, "Termination decisions and execution".
- `mgmt:journey/termination`, stage 4, "Termination decision".
- `mgmt:journey/management-member-complaint`, stage 5, "Decision on the outcome".
- `mgmt:journey/termination-tmlu-custody`, stage 1, "Request for the TMLU".
- Product Team journey map: the hand-over to Employment & separation after a team removes a member (stage 5 of that journey).

This entry was written for the first journey; the others are listed from the graph and the journey maps and not covered in detail.

## Specification

[`../specifications/termination-decision.feature`](../specifications/termination-decision.feature)

## Contract

[`../contracts/termination-decision.md`](../contracts/termination-decision.md) (draft)

## Open questions

1. **Who decides: closed** (7 December 2026, steward survey Human Resources 1): the CEO and the CTO together, by consensus, with advice and no tie-breaker; the board for a C-level executive. Who gives the advice when they cannot agree is not recorded.
2. In a collective separation, whether a decision is made person by person or once for the people affected. The collective-measures contract says "each termination is a termination decision"; whether each can be decided together is not recorded.
3. The grounds and the process: no source records them. The law that bears on them (US federal and each state where a person works; Canada federal and provincial) is not in the RAG and is listed as evidence needed in the run notes.
4. Whether every case draws on the original TMLU, or only a case that rests on the member's TMLU or conduct.
5. How a case reaches this capability from a team that has removed a member, and how the team's TMLU record reaches Governance (gap in the Product Team journey map).
6. What the person, the person's team and anyone else is told of the decision, and by whom: telling the employee sits in [Termination execution](termination-execution.md); the rest is open. Settled for the start of a case (Q-036; Board answer C-01, second confirmation cycle, 10 December 2026): the member is told when the case starts; Employment & separation then tells the member's own team, in its own message apart from the departure notice, that a case under the TMLU procedures has started and that the original TMLU is to be handed to Governance, never the grounds; Governance sends no routine request (contract guarantee 8). Which operation sends that notice is not named by any source.
7. Whether a decision can be reviewed or reversed, and by whom: not recorded.
8. No state model is written: the states of a termination case are not recorded.
