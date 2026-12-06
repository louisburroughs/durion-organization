---
id: bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/team-individual-coaching
  to: mgmt:subdomain/project-management
  carries: Kaizen and gemba walks for sharing process improvements between teams
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/team-individual-coaching, mgmt:subdomain/project-management]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/kaizen-and-gemba-walk-organization, bss:catalog/specification/kaizen-and-gemba-walk-organization, bss:catalog/contract/kaizen-and-gemba-walk-organization, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall]
---

# Team & individual coaching to Project management (Management Team), kaizen and gemba walks: cross-domain contract

Promises the Management Team's Project management kaizen and gemba walks, organized and hosted in Business Support's Team & individual coaching, at which the Management Team shows its process improvements as a peer team and takes back what it chooses; what it adopts stays its own decision. Written for `bss:journey/team-process-improvement`, stage 4.

## Context-map link realized

- Business Support context map, Management Team: "Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map, Business Support Team: "Business Support Team | Project management | Kaizen and gemba walks for sharing process improvements between teams | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps agree.

## Owner

Team & individual coaching (Business Support Team, Coaching & Advice) owns the walks: their plan, the invitation and the hosting (domain maps, Decisions from review, "Who organizes the kaizen and gemba walks"). Project management (Management Team) is its customer side and a peer team at the walk; its process improvements, what it chooses to show and what it adopts are its own. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Walk invitation | That a walk will be held, with its plan, so the team can take part | no | When a walk is planned. Open: how often (open question 1) |
| The walk | Teams showing each other their process improvements, hosted by a person | no | When the walk is held |
| That the walk was held | When it was held and which teams took part; never what a team adopts | no | After the walk |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| An improvement offered to show | A process improvement the Management Team chooses to show (from `mgmt:capability/cross-team-improvement-sharing`) | no. Open: whether it may show a member's work (open question 3) | When the team offers one |
| The team's taking part | That the Management Team will take part in a walk | no | To plan the walk |

Nothing of the Management Team's decision on what it adopts is required.

## Permitted interactions

This is a **service**: the walks are offered to the team, never a routine approval gate. A process change the team has adopted stands without a walk (`bss:catalog/contract/kaizen-and-gemba-walk-organization`, guarantee 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Project management (Management Team) | Offer an improvement to show; take part as a peer team; take back what it chooses and decide by its own consensus what to adopt | Ask Team & individual coaching to approve, reject or rank another team's process change |
| Team & individual coaching | Plan the walk and invite the team, with the help of AI; host the walk | Decide, approve, reject or rank what the team adopts; show anything said in a coaching engagement; act as a central quality function |

Whether the team must take part, or may decline an invitation, is open (open question 2).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Kaizen and gemba walk | Business Support | Not in the Management glossary; reported for it |
| Process change | Business Support | Defined there for the Business Support Team's own processes; the Management glossary has no term for the Management Team's own (reported) |
| Walk invitation | none yet | *Proposed* term; reported for the glossary |
| Confidentiality wall | Business Support | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Team & individual coaching is asked to approve, reject or rank a process change, or to decide what a team adopts | `bss.declined.walk-adoption-stays-with-each-team` | The team decides by its own consensus |
| Something said in a coaching engagement is proposed for showing | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Shows only what it chooses of its process improvements |
| It must be known how often walks happen | `bss.undecided.walk-cadence` | Raises the open question |
| It must be known whether the team must take part | `bss.undecided.walk-participation-required` | Raises the open question |
| An improvement to be shown would show an individual member's work | `bss.undecided.walk-shows-member-work` | Raises the open question |

## Links

- Capability contracts on each side: [`kaizen-and-gemba-walk-organization.md`](kaizen-and-gemba-walk-organization.md); Management Team side: `mgmt:capability/cross-team-improvement-sharing` (its contract is being written in the same run).
- Specifications: [`../specifications/kaizen-and-gemba-walk-organization.feature`](../specifications/kaizen-and-gemba-walk-organization.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support and Management domain maps, Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?".

## Open questions

1. How often walks happen (gap, `bss:journey/kaizen-gemba-walk` stage 1).
2. Whether the Management Team must take part in walks or may decline.
3. Whether an improvement shown may show which member did which work.
4. The rows to the Product Teams' and the Technical Team's Project management carry the same words; their contracts are not written here. Their file names would collide with this one under the naming rule (`<owner>-to-<other>-<what>`), since all four teams call the subdomain Project management.
