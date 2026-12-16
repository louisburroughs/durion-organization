---
id: bss:catalog/contract/cross-team-improvement-sharing
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/cross-team-improvement-sharing
graph_nodes: [bss:capability/cross-team-improvement-sharing]
sources:
  - bss:catalog/capability/cross-team-improvement-sharing
  - bss:catalog/specification/cross-team-improvement-sharing
  - bss:catalog/contract/team-process-improvement
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (open register bss-066)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Cross-team improvement sharing: capability contract

Promises the Business Support Team that it shows at kaizen and gemba walks only process changes it adopted and carried out, that what it brings back from a walk changes nothing until the team adopts a change by consensus, and that no other team, walk host or central function decides what it adopts. It sits in **Project management** (Business Support Team, Team Management). In `bss:journey/team-process-improvement` it is used at stage 4. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's process changes | The changes the team adopted and whether each has been carried out | Project management (`bss:capability/team-process-improvement`, output "The team's process changes") | no | when the team shows an improvement |
| A walk organized | That a kaizen and gemba walk is organized, and when | Team & individual coaching (`bss:capability/kaizen-and-gemba-walk-organization`; domain map, Decisions from review), on the route of open question 1 | no | when the team brings an improvement back; an offer needs none, since the team's offer starts a walk (steward survey, Coaching & Advice 9) |
| Improvements other teams show | Process improvements another team showed at the walk | The other teams' work coordinators, at a walk hosted in Team & individual coaching (`bss:journey/kaizen-gemba-walk`, stage 3), back to Project management on the route of open question 1 (bss-066) | no | when the team brings an improvement back |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| An improvement to show | A process change the team adopted and carried out, offered to show at a walk, with the team's statement that it is in use as part of the offer; the offer starts a walk: the process only, with no coaching content and nothing that identifies a member unless that member agrees (steward survey, Team Management 14; Coaching & Advice 9 and 10) | Team & individual coaching (Improvement walk host), on the context-map row "Project management | Team & individual coaching" (open question 1) | no, unless a member has agreed to be identified |
| An improvement brought back from a walk | A process improvement another team showed at a walk, recorded as a starting point for a proposal | Project management (`bss:capability/team-process-improvement`, input of the same name) | no |

## Preconditions

1. To offer an improvement to show: it is a process change the team adopted by consensus and carried out, and the offer says the change is in use; "in use" is part of the offer, not a separate record ("A carried-out process change is shown at a kaizen and gemba walk", Given; made true in `bss:capability/team-process-improvement`, its guarantees 1 and 4; steward survey, Coaching & Advice 10). No walk need be organized first: the offer starts one (steward survey, Coaching & Advice 9).
2. To record an improvement as brought back: the walk at which it was shown was organized in Team & individual coaching ("An improvement brought back is a starting point, not a change", Given; made true in `bss:capability/kaizen-and-gemba-walk-organization`; domain map, Decisions from review).
3. To record an improvement as brought back: another team showed it at a walk ("An improvement brought back is a starting point, not a change", Given; graph description).

## Guarantees

1. Only a process change the team adopted by consensus and carried out is shown as one of the team's improvements ("A carried-out process change is shown at a kaizen and gemba walk"; "A process change not yet adopted or carried out is not shown").
2. An improvement brought back is passed to Team process improvement as a starting point for a proposal; it changes nothing in the team's way of working until the team adopts a change by consensus, never by a vote or a tie-breaker ("An improvement brought back is a starting point, not a change"; `bss:journey/kaizen-gemba-walk`, stage 4 gap; `pt:catalog/invariant/consensus-not-voting`).
3. No other team, walk host or central function decides what the Business Support Team adopts, and the team decides nothing for another team ("No other team or central function decides what the team adopts"; domain map, Decisions from review, "There is no central quality function"; `bss:journey/kaizen-gemba-walk`, outcome).
4. *Proposed.* No AI agent shows an improvement or chooses what to bring back for the team; members take part in person ("No AI agent takes part in a walk for the team"; graph mode human-only). Whether an AI agent may prepare or record, as the graph's mode reason allows, is open (open question 4).
5. What is shown at a walk is the process only: no coaching or conflict-coaching content is shown, and nothing that identifies a member unless that member agrees ("A walk shows only the process"; steward survey, Team Management 14).
6. Offering a carried-out change to show needs no consensus of its own; the work coordinator offers it ("Offering a change to show needs no consensus of its own"; steward survey, Team Management 4).
7. A walk is optional: the team's offer starts a walk, the team may decline to take part in one, and nothing in the team waits on a walk ("A walk is optional and starts on the team's offer"; steward survey, Coaching & Advice 9).

## Error behaviour

All codes below are new with this contract, except where marked (exists). `bss.undecided.own-walk-handover-route` is no longer used here: the route between Project management and Team & individual coaching is decided (steward survey, open register bss-066; context map, Business Support internal links, "Project management | Team & individual coaching"), and it is retired (open register 2, confirmation point 16).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An improvement is offered to show and it is not a process change the team adopted and carried out | `bss.not-ready.own-improvement-not-carried-out` | Nothing is shown (guarantee 1) | Take it through Team process improvement first |
| *Proposed.* The team's improvements are asked for and none is recorded | `bss.not-found.own-process-change-not-found` (exists) | Nothing changes | Propose a change, or ask again after the team has adopted one |
| An improvement is offered and the offer does not say the change is in use | `bss.not-ready.own-improvement-not-carried-out` | Nothing is shown (precondition 1) | Offer it once the change is in use |
| An improvement is to be brought back and no walk was organized | `bss.not-ready.no-kaizen-walk-organized` | Nothing is recorded | Ask Team & individual coaching which walk is meant; an offer of the team's own starts a walk |
| *Proposed.* Improvements brought back are asked for and none is recorded | `bss.not-found.own-improvement-brought-back-not-found` | Nothing changes | Ask again after a walk |
| An improvement brought back is to be put into effect without the team's consensus | `bss.declined.own-process-change-not-adopted-by-team` (exists) | Nothing changes (guarantee 2) | Put a proposal to the team through Team process improvement |
| Another team, the walk host or anyone outside the team directs the team to adopt an improvement | `bss.not-permitted.own-improvement-adoption-directed-from-outside` | The direction adopts nothing (guarantee 3) | Offer it to the team as an improvement brought back |
| *Proposed.* An AI agent is asked to show an improvement or choose what to bring back for the team | `bss.not-permitted.own-walk-participation-by-ai-agent` | Nothing is shown or brought back on its output (guarantee 4) | A member does it in person |
| *Proposed.* An improvement to show would show coaching or conflict-coaching content, or identify a member who has not agreed | Open: no code is defined yet (listed for the error vocabulary) | Only the process is shown; the content or the member's identity is left out (guarantee 5) | Offer the process alone, or ask the member's agreement |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: an improvement brought back becomes the team's only by consensus (guarantee 2; the code `bss.declined.own-process-change-not-adopted-by-team`).

Guarantee 3 rests on the domain maps' Decisions from review, not on a catalog entry (`bss:catalog/capability/team-process-improvement`, open question 6). Guarantees 5 and 6 rest on the steward survey, Team Management 14 and 4; guarantee 7 and the "in use" of precondition 1 on Coaching & Advice 9 and 10.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/cross-team-improvement-sharing` | requires | `bss:capability/team-process-improvement` | Precondition 1 holds only because Team process improvement adopted and carried out the change (its guarantees 1 and 4); stage 3 before stage 4 |
| `bss:capability/cross-team-improvement-sharing` | triggers | `bss:capability/kaizen-and-gemba-walk-organization` | The team's offer starts a walk, and a walk is optional (steward survey, Coaching & Advice 9 and 10; was `requires`). Precondition 2, for bringing back, is made true there |
| `bss:capability/cross-team-improvement-sharing` | parallel_with | `mgmt:capability/cross-team-improvement-sharing` | Same stage; each team shows and brings back for itself (domain maps, Decisions from review) |

Not reported: the return of an improvement brought back to Team process improvement (stage 4 to stage 1 of the next cycle). It would read as the reverse of the `requires` above; Team process improvement's contract already names it as an input.

## Links

- Capability entry: [`../capabilities/cross-team-improvement-sharing.md`](../capabilities/cross-team-improvement-sharing.md)
- Specification: [`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?" and "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?".
- Capability contracts it follows or feeds: [`team-process-improvement.md`](team-process-improvement.md).
- Cross-domain contracts it relies on: none exists, and none was written. The context-map row "Project management | Team & individual coaching" (Business Support internal links; steward survey, open register bss-066) carries the route.

## Open questions

1. Settled; no longer open: the route is decided (steward survey, open register bss-066: Project management to Team & individual coaching, request for a walk, open host service, the same as the two-way walk rows for the other teams), and the context map carries it ("Project management | Team & individual coaching (both ways)"). No cross-domain contract is needed: both subdomains are in the Business Support Team, so the message is an agreed one between its domains.
2. Settled; no longer open: showing needs no consensus of its own (guarantee 6; steward survey, Team Management 4).
3. Settled; no longer open: only the process is shown (guarantee 5; steward survey, Team Management 14). Still open: how a member's agreement to be identified is asked for and recorded, and no error code is defined for a showing that would break guarantee 5.
4. Whether an AI agent may prepare the team's material or record what was brought back (graph mode reason against mode human-only).
5. Settled; no longer open: a walk has no cadence and is optional; a team's offer or request starts one (steward survey, Coaching & Advice 9). Its form for a remote workforce stays Team & individual coaching's question.
