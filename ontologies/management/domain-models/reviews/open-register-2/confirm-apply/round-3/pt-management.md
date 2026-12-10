---
id: mgmt:review/open-register-2-confirm-round-3-pt-management
status: draft
owner: pt-management
---

# Round 3: `pt-management` (Product Team, Management)

Answers for the items `ROUND-3.md` names for this agent, read against the "Round 3" section of `ROUND-2-OUTCOME.md`. Only the Product Team's own side (Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management) is answered. No policy content.

| Item | Answer |
| --- | --- |
| Q-036 | Can live with the R3-1 candidate wording |
| Q-049 | Answer for the facilitation and escalation edges (below; the `requires` edge is a **Proposal**); stand aside on `product-handover` to `on-call-and-operating-procedures` |
| Q-052 | Can live with (agreement given): `mandatory-change-published` to `pt:operation/mandatory-change-planning/propose-plan` |
| Q-104 | Can live with (agreement given) `mgmt-human-resources`' Proposal `record-withdrawal` |
| Q-135 | Can live with (agreement given): the Work coordinator as receiver of the stage 7 input |

No objection.

## Q-036: can live with the R3-1 candidate

The candidate meets my round-2 change of mind. Employment & separation's notice reaches the team first, after the member has been told that the case has started. Governance's request, if there is one, comes after that notice, carries only the request and names no grounds, and `request-original-tmlu` keeps the precondition. This fits Product Team Management 15 (`ontologies/product-team/domain-models/decisions-steward-survey.md`, line 90). The team is not told before the member, and a case that ends without termination produces no departure notice.

On the points R3-1 says the answers must close:

1. **Form of the notice.** I can live with either form. I prefer its own row because the notice is not about a departure. On the Product Team side that row would come into Responsibilities & TMLUs, which holds the original and sends it to Governance (Product Team `context-map.md` line 285). The departure row (line 281, Membership & hiring) would stay as it is. This is a preference, not a condition. A separate clause of row 331 received in Membership & hiring is also acceptable.
2. **Whether Governance sends a request at all.** I can live with either. With no separate request, the team gets one message, which I slightly prefer. With a request sent after the notice, the order is still right. The `not-held` follow-up stays under both.
3. **The Board's confirmation that the member is told at the start of a case.** Every form rests on it, as in round 2. If The Board does not confirm it, the team cannot be told at the start under Management 15, and the item comes back.

## Q-049: typed edges for facilitation and escalation

**What I found.**

- `pt:capability/deadlock-escalation` is in Consensus decisions & escalation. Its precondition 3 and guarantee 3 already say that Business Support's consensus facilitation must have been tried before *any* matter is escalated (Strategy & Governance 7; for a hiring decision, the decision of 5 December 2026). The error row `pt.not-ready.consensus-facilitation-not-tried` holds that in the contract (`ontologies/product-team/knowledge-catalog/contracts/deadlock-escalation.md`, lines 64, 71 and 86).
- A reserved matter is referred, not escalated (Q-046 settles that), so no matter that is escalated escapes the condition.
- The graphs still carry two `precedes` edges whose notes predate Strategy & Governance 7:
  - `pt:capability/facilitation-and-mediation-requests` `precedes` `pt:capability/deadlock-escalation` (Product Team `graph.yaml` line 26842, note "required only for a hiring decision").
  - `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation` (Business Support `graph.yaml` line 25127, note "for other matters whether it must come first is open").
- In `ontologies/_schemas/README.md`, `requires` means "needs the target first", so the edge runs from the capability that has the precondition.

**Answer (Proposal; the edge type is what the decisions did not name):**

1. **One `requires` edge, to the capability that makes precondition 3 true.** `pt:capability/deadlock-escalation` `requires` `bss:capability/consensus-facilitation`.
   - It replaces `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation`, so the direction reverses.
   - It is drawn in the Product Team graph, as the existing `deadlock-escalation` `requires` `consensus-decision-making` is.
   - Basis: precondition 3, guarantee 3 and the error row above; Strategy & Governance 7.
   - Note: "Precondition 3: consensus facilitation has been tried, for every matter (Strategy & Governance 7); a reserved matter is referred, not escalated."
   - The edge in the Business Support graph is removed. **Needs agreement from `bss-coaching-advice`**, whose capability it is.
2. **No `requires` edge for the request capability.** `pt:capability/facilitation-and-mediation-requests` `precedes` `pt:capability/deadlock-escalation` stays `precedes`, and only its note changes. The request capability already `triggers` `bss:capability/consensus-facilitation` (Product Team `graph.yaml` line 26680), and every request for help goes through it (Product Team Management 11). The dependency therefore reaches escalation through consensus facilitation. A second `requires` edge would say the same thing twice. The capability also carries requests for mediation and coaching, which are never a condition of escalating (Management 10 and 14). New note: "Every request for consensus facilitation goes through this capability (Management 11); the condition on escalation is carried by `deadlock-escalation` `requires` `bss:capability/consensus-facilitation`. Order only."
3. **Rows in the contract that follow.** In the "Related capabilities" table of `deadlock-escalation.md` (lines 113 and 115):
   - the `consensus-facilitation` row becomes the `requires` edge above;
   - the request row keeps `precedes`;
   - the words "left for the steward" are removed from both.

   In the graph, the `requires` edge's basis should also cite the `facilitation-and-mediation-requests` contract's guarantee 4, which is already reworded for every matter. If it is not reworded yet, that is a work item.

**`product-handover` to `on-call-and-operating-procedures`: stand aside.** Both capabilities belong to other agents: Product succession & continuity (`pt-product-evolution`) and DevOps (`pt-product-development`). For the record, the Product Team graph already has `pt:capability/product-handover` `requires` `pt:capability/on-call-and-operating-procedures` (line 26242, basis Product Evolution 14). That part of Q-049 may already be applied, which the owners can confirm.

## Q-052: agreement given

I can live with `mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published` being consumed by `pt:operation/mandatory-change-planning/propose-plan`. That operation already takes the declared change and its date as an input from `mgmt:subdomain/shared-services-management` (`ontologies/product-team/tools/operations/mandatory-change-planning.yaml`, lines 39 and 44). Its note at line 260 ("not as a consumed event") is reworded in the apply. This fits Product Team Management 17: a declared change enters through Mandatory change planning. Choosing the other receiving operations in my files stays a work item, as in round 2.

## Q-104: agreement given on `record-withdrawal`

I can live with `mgmt-human-resources`' Proposal `mgmt:operation/new-hire-intake/record-withdrawal`, emitting `mgmt:event/new-hire-intake/selected-person-withdrew` to the handing-over team's Membership & hiring. It carries only the fact that the person withdrew, and no reasons.

- On the Product Team side it fits Management 2: a withdrawal returns the hiring to selection, then to sourcing. The code `mgmt.withdrawn.selected-person-withdrew` is already cited in `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml` line 173.
- Today no Product Team operation consumes `hire-approved`, `hire-declined-on-condition` or the withdrawal. Naming the receiving operation in `member-selection-and-hiring` is my work item for the apply, not a condition.

## Q-135: agreement given

I can live with option (a): the Work coordinator (`pt:role/work-coordinator`) as the receiver of stage 7, "Periodic delivery-risk input to the team's risk report", with "Team risk reporting" in `hands_to`. This matches the graph and the contract:

- `pt:capability/team-risk-reporting` is `owned_by` `pt:role/work-coordinator` (Product Team `graph.yaml` line 30909).
- The capability's contract already takes the periodic delivery-risk input from `release-planning-and-rollback` on the row DevOps to Project management (`ontologies/product-team/knowledge-catalog/contracts/team-risk-reporting.md`, lines 42 and 107).
- Removing Enterprise risk from the stage is `mgmt-risk-compliance`'s to agree.

The change to the journey's stages still needs The Board's confirmation (`ROUND-2-OUTCOME.md`, sections 1 and 2).

## Cross-team conflicts

None new. The Q-049 Proposal changes an edge that sits in the Business Support graph today, so it needs agreement from `bss-coaching-advice`. If `bss-coaching-advice` objects, the effect is only on how the edge is drawn. Precondition 3 already holds in the contract, so no journey's stages, no capability's owner and no specification's outcome change. The point would be parked in the Product Team domain map's open questions.
