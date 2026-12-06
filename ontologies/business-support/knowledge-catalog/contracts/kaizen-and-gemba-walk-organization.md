---
id: bss:catalog/contract/kaizen-and-gemba-walk-organization
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/kaizen-and-gemba-walk-organization
graph_nodes: [bss:capability/kaizen-and-gemba-walk-organization]
sources: [bss:catalog/capability/kaizen-and-gemba-walk-organization, bss:catalog/specification/kaizen-and-gemba-walk-organization, bss:catalog/contract/team-process-improvement, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md]
---

# Kaizen and gemba walk organization: capability contract

Promises every team a kaizen and gemba walk, organized and hosted by a person in Team & individual coaching, at which teams show each other their process improvements; and promises that the walk decides, approves and ranks nothing, that each team decides for itself what to adopt, and that no process change waits for a walk. Written for `bss:journey/team-process-improvement`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a walk is due | That the time for a walk has come | Open: how often walks happen is not decided (open question 2) | no | when the walk is not prompted by an offer |
| An improvement offered to show | A process improvement a team chooses to show at a walk | Each team's Project management, through its Cross-team improvement sharing (`bss:capability/cross-team-improvement-sharing`, `mgmt:capability/cross-team-improvement-sharing`; Business Support Team: no context-map row, open question 1) | no. Open: whether it may show a member's work (open question 6) | when a team offers one |
| A team's taking part | That a team will take part in the walk, and as a peer team | Each team's Project management (graph `relates_to` edges, "participation in the walks as a peer team") | no. Which members take part is the team's; whether it is recorded here is open (open question 6) | to plan the walk |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Walk plan | When and how the walk is held, and which improvements are shown | Improvement walk host; the teams taking part | no |
| Walk invitation | That a walk will be held, with its plan, so a team can take part | Each team's Project management; to the Management Team through `bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks` | no |
| The walk | The walk itself: teams showing each other their process improvements | The teams taking part | no |
| That the walk was held | A fact about the walk: when it was held and which teams took part, never what any team then adopts | Held in Team & individual coaching; readable by the teams that took part | no |

What a team adopts is **not** an output of this capability. It is decided in that team (its Project management and Consensus decisions & escalation).

## Preconditions

1. A walk is due, or a team has offered an improvement to show (scenario "A walk is held and each team decides for itself what to adopt"; entry, "Starts when"; `bss:journey/kaizen-gemba-walk`, trigger). What makes a walk due is Open (open question 2).
2. An improvement is shown only when the team that made it has chosen to show it (same scenario, Given, and "Nothing said in coaching is shown at a walk", Then; graph description, "teams show each other their process improvements"; made true by the team's Cross-team improvement sharing).

## Guarantees

1. The walk is organized and hosted, and the teams that take part show each other their process improvements (scenario "A walk is held and each team decides for itself what to adopt").
2. Each team takes back what it chooses and decides for itself, by its own consensus, what to adopt; the Improvement walk host, Team & individual coaching and AI decide, approve, reject or rank no team's process change. There is no central quality function (scenarios "A walk is held and each team decides for itself what to adopt" and "There is no central quality function"; domain map, Decisions from review).
3. A person hosts the walk; AI only helps with scheduling, invitations and logistics and decides nothing about what is shown or adopted (scenario "A person hosts and AI only helps with scheduling, invitations and logistics"; graph mode reason).
4. A walk is never a condition: a process change a team has adopted by consensus stands and is carried out without a walk, and no approval from Team & individual coaching is needed (scenario "A process change does not wait for a walk"; context map, design principle "Enable, don't gate"; `bss:catalog/contract/team-process-improvement`, guarantee 1).
5. Nothing said in a coaching engagement is shown at a walk (scenario "Nothing said in coaching is shown at a walk"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).

## Error behaviour

All codes below are new with this contract, except where marked (exists).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A walk is to be planned and no walk is due and no team has offered an improvement | `bss.not-ready.no-walk-due-or-improvement-offered` | No walk is planned | A team offers an improvement, or waits until a walk is due |
| The host, or AI, is asked to approve, reject or rank a team's process change, or to decide what a team adopts | `bss.declined.walk-adoption-stays-with-each-team` | Nothing is decided for the team (guarantee 2) | The team decides by its own consensus |
| Something said in a coaching engagement is proposed for showing at a walk | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | It is not shown (guarantee 5) | The team shows only what it chooses of its process improvements |
| It must be known how often walks happen, or whether one is due | `bss.undecided.walk-cadence` | No walk is planned on an assumed cadence | Stop and raise the open question (open question 2) |
| It must be known whether a team that is invited must take part | `bss.undecided.walk-participation-required` | Nothing treats a team's absence as a failure | Stop and raise the open question (open question 3) |
| It must be known what form a walk takes for a remote workforce | `bss.undecided.walk-form-for-remote-teams` | No form is assumed | Stop and raise the open question (open question 4) |
| An improvement to be shown, or the record of who took part, would show an individual member's work | `bss.undecided.walk-shows-member-work` | Nothing naming a member is shown or recorded | Stop and raise the open question (open question 6) |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2, in that each team adopts by its own consensus; applied in the team, not here.
- Domain maps, Decisions from review, "Each team improves its own processes ... There is no central quality function": guarantee 2; error `bss.declined.walk-adoption-stays-with-each-team`. Not a catalog entry of its own (`bss:catalog/capability/team-process-improvement`, open question 6).
- Context-map design principle "Enable, don't gate": guarantee 4. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `bss:journey/team-process-improvement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/cross-team-improvement-sharing` | requires | `bss:capability/kaizen-and-gemba-walk-organization` | Sharing is "taking part in kaizen and gemba walks with the other teams" (graph description); the walk it takes part in is organized here (guarantee 1) |
| `mgmt:capability/cross-team-improvement-sharing` | requires | `bss:capability/kaizen-and-gemba-walk-organization` | It shares "through the kaizen and gemba walks organized in Business Support's Team & individual coaching" (graph description) |
| `bss:capability/team-process-improvement` | precedes | `bss:capability/kaizen-and-gemba-walk-organization` | Stage 3 before stage 4: a carried-out change is available to show at a walk (`bss:catalog/contract/team-process-improvement`, guarantee 4). Not `requires`: a walk is held for other teams' improvements too (precondition 1), and a change does not wait for a walk (guarantee 4) |

## Links

- Capability entry: [`../capabilities/kaizen-and-gemba-walk-organization.md`](../capabilities/kaizen-and-gemba-walk-organization.md)
- Specification: [`../specifications/kaizen-and-gemba-walk-organization.feature`](../specifications/kaizen-and-gemba-walk-organization.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?", "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?"; the same rows in the Management, Product Team and Technical domain maps.
- Cross-domain contracts it relies on: [`team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md`](team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md) (Management Team). The rows to the Product Teams and the Technical Team are not used by this journey; their contracts wait for a journey that crosses them.

## Open questions

1. No context-map row carries the walks between Team & individual coaching and the Business Support Team's own Project management; Coaching & Advice then hosts a walk at which its own team is a peer (entry, open question 1).
2. How often walks happen, and what makes one due (entry, open question 2).
3. Whether taking part is required of a team (entry, open question 3).
4. The form of a walk for a remote US workforce (entry, open question 4).
5. Whether AI may send invitations or settle logistics with no person present, and within which limits (entry, open question 6).
6. Whether an improvement shown, or the record of who took part, may show an individual member's work (entry, open question 7).
7. How the walks are published in the service catalog (entry, open question 8).
