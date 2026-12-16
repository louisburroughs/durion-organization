---
id: bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks
status: accepted
steward: bss:role/improvement-walk-host
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/team-individual-coaching
  to: mgmt:subdomain/project-management
  carries: Kaizen and gemba walks for sharing process improvements between teams
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/team-individual-coaching, mgmt:subdomain/project-management]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/kaizen-and-gemba-walk-organization, bss:catalog/specification/kaizen-and-gemba-walk-organization, bss:catalog/contract/kaizen-and-gemba-walk-organization, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-116)]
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
| Walk invitation | That a walk will be held, with its plan, so the team can take part | no | When a walk is planned; a team's offer or request starts one (steward survey, Coaching & Advice 9) |
| The walk | Teams showing each other their process improvements, hosted by a person | no | When the walk is held |
| That the walk was held | The offering team, the date, the process change shown, the host (by role) and the number of attendees; never a list of attendee names, member work or what any team adopts (FINAL-SET.md, bss-116) | no | After the walk |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| An improvement offered to show | A process change the Management Team offers through `mgmt:capability/cross-team-improvement-sharing`, with its statement that the change is in use, which is part of the offer (steward survey, Coaching & Advice 10); which improvements are offered is the Management Team's decision by consensus; confidential content (personnel, investor, legal or deal matters) is never shown (Team Management 4) | no. Customer, personal and confidential material is withheld or redacted under Business Support's security and privacy rule (steward survey, Coaching & Advice 11) | When the team offers one |
| Request for a walk | That the Management Team asks for a walk to be held (steward survey, Coaching & Advice 9) | no | When the team asks |
| The team's taking part | That the Management Team will take part in a walk; taking part is optional | no | To plan the walk |

Nothing of the Management Team's decision on what it adopts is required.

## Permitted interactions

This is a **service**: the walks are offered to the team, never a routine approval gate. A process change the team has adopted stands without a walk (`bss:catalog/contract/kaizen-and-gemba-walk-organization`, guarantee 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Project management (Management Team) | Offer an improvement to show; ask for a walk; take part as a peer team, or decline; take back what it chooses and decide by its own consensus what to adopt | Ask Team & individual coaching to approve, reject or rank another team's process change |
| Team & individual coaching | Set up the walk; let AI send invitations and settle logistics for a walk a person set up; host the walk (a person) | Read a team's adopted changes directly; decide, approve, reject or rank what the team adopts; show anything said in a coaching engagement; act as a central quality function |

A walk is optional: the team may decline an invitation (steward survey, Coaching & Advice 9). Only process changes the team offers reach a walk (steward survey, Coaching & Advice 10).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Kaizen and gemba walk | Business Support | Also in the Management glossary |
| Process change | Business Support | Defined there for the Business Support Team's own processes; the Management glossary has *Process change (Management Team)* |
| *Proposed.* Walk invitation | none yet | *Proposed* term; reported for the glossary |
| Confidentiality wall | Business Support | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Team & individual coaching is asked to approve, reject or rank a process change, or to decide what a team adopts | `bss.declined.walk-adoption-stays-with-each-team` | The team decides by its own consensus |
| Something said in a coaching engagement is proposed for showing | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Shows only what it chooses of its process improvements |
| An improvement to be shown would show customer, personal or confidential material, or an individual member's work | `bss.not-permitted.walk-material-withheld` (replaces `bss.undecided.walk-shows-member-work`, FINAL-SET.md, bss-116) | Withholds or redacts it |

## Links

- Capability contracts on each side: [`kaizen-and-gemba-walk-organization.md`](kaizen-and-gemba-walk-organization.md); Management Team side: [`cross-team-improvement-sharing.md`](../../../management/knowledge-catalog/contracts/cross-team-improvement-sharing.md) (`mgmt:catalog/contract/cross-team-improvement-sharing`).
- Specifications: [`../specifications/kaizen-and-gemba-walk-organization.feature`](../specifications/kaizen-and-gemba-walk-organization.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support and Management domain maps, Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?".

## Open questions

1. Closed: a team's offer or request starts a walk (steward survey, Coaching & Advice 9).
2. Closed: a walk is optional (steward survey, Coaching & Advice 9).
3. Which rule decides what may be shown is closed: Business Support's security and privacy rule (steward survey, Coaching & Advice 11). The rule is not yet written.
4. The rows to the Product Teams' and the Technical Team's Project management carry the same words; their contracts are not written here. Their file names would collide with this one under the naming rule (`<owner>-to-<other>-<what>`), since all four teams call the subdomain Project management.
