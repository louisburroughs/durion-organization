---
id: mgmt:catalog/contract/escalated-deadlock-resolution
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/escalated-deadlock-resolution
graph_nodes: [mgmt:capability/escalated-deadlock-resolution]
sources:
  - mgmt:catalog/capability/escalated-deadlock-resolution
  - mgmt:catalog/specification/escalated-deadlock-resolution
  - mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/contract/common-consensus-decision-making
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
---

# Escalated deadlock resolution: capability contract

Promises a team that a decision it escalated because it could not reach consensus is resolved in Governance and the outcome returned to it, that only the steps already taken are learned from Business Support and never the content of coaching, and that the outcome of a hiring decision is direction and never the team's decision. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The escalated decision | That a team could not reach consensus on a decision, and what the decision is. Open: what else it may hold (entry, open question 5) | Consensus decisions & escalation of the Product Team, the Business Support Team or the Technical Team | depends on the matter; held in the team's own records | always |
| The steps already taken | Which earlier steps have been taken (direct discussion, renegotiation, conflict coaching), never the content of coaching | Consensus facilitation & escalation support (Business Support Team) | no | always |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried and consensus is still not reached | The escalating team; Consensus facilitation & escalation support (Business Support Team) | no | when the matter is a hiring decision; Open otherwise (entry, open question 4) |
| The outcome of the check for conflicts of interest | Whether a person who would take part has declared a personal stake. Open: what the rule requires (entry, open question 6) | Consensus decisions & escalation (Management Team; `mgmt:capability/decision-conflict-handling`) | yes; held in Consensus decisions & escalation (Management Team) | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The outcome, returned to the team | For a hiring decision: direction to the team. For any other matter: Open (entry, open question 1) | Consensus decisions & escalation of the team that escalated. No context-map row carries it (open question 1) | depends on the matter |
| The resolution, for recording | That the escalated decision was resolved and what the outcome is | Governance (record against the operating rules); Consensus decisions & escalation (Management Team; `mgmt:capability/team-decision-recording`) | depends on the matter |

## Preconditions

1. A team has escalated a decision it could not reach by consensus ("A decision a team escalated is resolved and the outcome returns to the team"; made true by `pt:capability/deadlock-escalation`, `bss:capability/escalation-to-management-team` or `tech:capability/escalation-to-management`).
2. The Management Team has learned from Business Support which steps have already been taken ("Only the steps already taken are learned, never the content of coaching"; policy, point 2; made true by `bss:capability/escalation-process-history`).
3. For a hiring decision: Business Support's consensus facilitation has been tried and consensus is still not reached ("A hiring decision is taken up only after consensus facilitation"; policy, point 3).

## Guarantees

1. An escalated decision that meets the preconditions is resolved in Governance and the outcome is returned to the team that escalated it ("A decision a team escalated is resolved and the outcome returns to the team").
2. Only the steps already taken are learned from Business Support; the content of coaching is never asked for, received or used in the resolution ("Only the steps already taken are learned, never the content of coaching").
3. A hiring decision is not taken up before Business Support's consensus facilitation has been tried; it stays undecided in the team ("A hiring decision is taken up only after consensus facilitation").
4. The outcome of an escalated hiring decision is direction to the team and never stands as the team's decision: the team must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on the outcome alone ("The outcome of an escalated hiring decision is direction to the team").
5. A resolution is given only by a person holding an accountable role; a summary of the steps already taken is never given or returned as the outcome ("A summary of the steps already taken is not a resolution"; rests on the candidate mode).
6. Only a decision a team itself escalated is taken up: the capability is not an approval gate on a team's decisions (entry, Rules it depends on; context-map design rule). No scenario.

## Error behaviour

All `mgmt` codes below are new with this contract, except `mgmt.undecided.persistent-deadlock-criteria`, which exists.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A resolution or an outcome is asked for and no team has escalated the decision | `mgmt.not-found.no-escalated-decision` | Nothing is resolved or returned (guarantee 6) | Check which decision is meant; the team escalates it if it so judges |
| A resolution is to be given and the steps already taken have not been learned from Business Support | `mgmt.not-ready.steps-already-taken-not-learned` | Nothing is resolved | Talk with Business Support first (Consensus facilitation & escalation support) |
| A hiring decision is brought and Business Support's consensus facilitation has not been tried | `mgmt.not-ready.consensus-facilitation-not-tried` | The hiring decision is not taken up and stays undecided in the team | The team asks Business Support for consensus facilitation first |
| The content of coaching is asked for, offered or to be used in the resolution | `mgmt.not-permitted.coaching-content-in-escalation` | The content is not received, recorded or used (guarantee 2) | Carry on with the steps already taken only |
| An outcome is to be recorded or returned that no person holding an accountable role has given | `mgmt.not-permitted.resolution-not-given-by-accountable-role` | Nothing is returned to the team as a resolution (guarantee 5) | Put the escalated decision to the accountable role |
| The outcome of an escalated hiring decision is to be recorded or used as the team's decision | `mgmt.declined.escalation-outcome-not-the-teams-decision` | Nothing stands as the team's decision; no vacancy is opened and nobody is handed over | The team takes the direction back to its own consensus decision |
| Whether a failed consensus has become a persistent deadlock has to be known | `mgmt.undecided.persistent-deadlock-criteria` | The decision stays undecided | Stop and raise the open question |
| A matter that is not a hiring decision is resolved and no rule says whether the outcome binds the team or returns the matter | `mgmt.undecided.escalation-outcome-for-other-matters` | Open | Stop and raise the open question (entry, open question 1) |
| Which role gives the resolution, or whether it is the Management Team's consensus, has to be known | `mgmt.undecided.escalated-deadlock-resolving-authority` | Nothing is resolved on an assumed authority | Stop and raise the open question (entry, open question 2) |
| A person who would take part in the resolution has a personal stake in the matter | `mgmt.undecided.conflict-of-interest-in-escalated-resolution` | Open: the rule's content is not recorded | Stop and raise the open question with Governance (entry, open question 6) |
| The team reaches consensus itself, or the matter falls away, after it has been escalated | `mgmt.withdrawn.escalated-decision-resolved-in-team` | Open; the handling is not recorded | Open (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance`: guarantee 1 (point 1), precondition 2 and guarantee 2 (point 2), precondition 3 and guarantee 3 (point 3), guarantee 4 (point 4).
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 2 and the error on coaching content.
- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantee 4, the team's decision stays its own consensus.
- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: the input on conflicts of interest; no guarantee can be written until the rule's content is recorded.
- Guarantee 5 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Deadlock escalation (`pt:capability/deadlock-escalation`) | triggers | Escalated deadlock resolution | Precondition 1: a Product Team's escalation starts the resolution (context map, Product Teams and Governance, "escalated deadlocks in") |
| Escalation to Management Team (`bss:capability/escalation-to-management-team`) | triggers | Escalated deadlock resolution | Precondition 1: the Business Support Team's escalation starts the resolution (context map row, own hiring decisions escalated; Business Support domain map, "Unresolved issues go to the Management Team") |
| Escalation to Management (`tech:capability/escalation-to-management`) | triggers | Escalated deadlock resolution | Precondition 1: the Technical Team's escalation starts the resolution (context map row, own hiring decisions escalated; `tech:catalog/contract/escalation-to-management`, guarantee 1) |
| Escalated deadlock resolution | requires | Escalation process history (`bss:capability/escalation-process-history`) | Precondition 2: the Management Team talks with Business Support first to learn the steps already taken (Business Support domain map, Decisions from review; context map, Business Support Team to Governance) |
| Decision conflict handling (`mgmt:capability/decision-conflict-handling`) | precedes | Escalated deadlock resolution | Stage 5 before stage 6. Mere order: whether the check is a condition is open (entry, open question 6) |
| Escalated deadlock resolution | precedes | Team decision recording (`mgmt:capability/team-decision-recording`) | Stage 6 before stage 7: the resolution is recorded after it is given |
| Escalated deadlock resolution | precedes | Team decision record (`pt:capability/team-decision-record`) | Stage 6 before stage 7: the team records what was returned to it. Mere order; for a hiring decision the outcome is not the team's decision (guarantee 4) |

Already in the graph: `bss:capability/consensus-facilitation` precedes this capability. Not reported: edges to the Management Team's Consensus decision-making and Own-deadlock handling (stage 6); whether the resolution is the Management Team's consensus is open (entry, open question 2).

## Links

- Capability entry: [`../capabilities/escalated-deadlock-resolution.md`](../capabilities/escalated-deadlock-resolution.md)
- Specification: [`../specifications/escalated-deadlock-resolution.feature`](../specifications/escalated-deadlock-resolution.feature)
- Rules: [`../policies/escalated-deadlocks-resolved-in-governance.md`](../policies/escalated-deadlocks-resolved-in-governance.md), [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md), [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review (5 December 2026): "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?". Business Support domain map, Decisions from review, "What is shared on escalation?".
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-hiring-decisions-escalated`](../../../technical/knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md) (Technical Team, draft; the escalating side owns what is exposed). None written from this side: Governance exposes only the outcome, and no context-map row carries it back (open question 1).

## Open questions

1. No context-map row carries the outcome back to the team: the Business Support and Technical rows run "into the Management Team", and the Product Team row is two-way but names only limits out and escalated deadlocks in. No cross-domain contract was written for the outcome; reported as a hand-over with no row.
2. No context-map row carries the escalation of a Business Support or Technical Team matter that is not a hiring decision; precondition 1 rests on those teams' domain maps for such matters.
3. What the outcome is for a matter that is not a hiring decision, and which role gives the resolution (entry, open questions 1 and 2). Both change guarantee 1 and the first scenario.
4. The Technical Team's contract uses `tech.*` codes for the same conditions on the team's side (facilitation not tried, outcome not the team's decision, resolved in the team); whether one shared code should serve both sides is for the error scheme.
5. Guarantee 6 has no scenario.
6. Whether the steps already taken reach Governance from Business Support directly or with the team's escalation as well: the Technical Team's contract lists them as an input of the team's escalation too.
