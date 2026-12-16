---
id: mgmt:catalog/contract/service-agreement-management
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/service-agreement-management
graph_nodes: [mgmt:capability/service-agreement-management]
sources:
  - mgmt:catalog/capability/service-agreement-management
  - mgmt:catalog/specification/service-agreement-management
  - bss:catalog/contract/service-level-definition
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-081)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-21, C-22)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-051, Q-111)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-46, mgmt3-087; mgmt3-036; bss3-046)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-036, mgmt4-039, mgmt4-053; P-06, mgmt4-066)
---

# Service agreement management: capability contract

Promises Business Support's Service catalog & service levels that when Business Support has decided to change or end one of its services, the service agreement for it is changed or withdrawn by agreement of both sides, and that the agreement in force is always the last one both sides agreed. Written for `bss:journey/service-change-or-retirement`, stage 3; the second confirmation cycle (10 December 2026) added first agreements (Q-111), renewal on a fixed term (The Board, C-21) and realignment at once when a service standard changes (The Board, C-22), from `mgmt:journey/service-agreement-lifecycle`.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The decided service change | That Business Support has decided by consensus to change a service's scope, request route or service level, or to end it, and what the change is | Business Support (Service catalog & service levels; decision recorded in Team Management, Team decision log) over the "Service agreements" row | no | always |
| The case for the change | Usage, performance and satisfaction behind the change | Business Support (Service Management; journey stage 1) | no | *Proposed:* Open: whether the agreement needs it (entry, open question 6) |
| The service agreement in force | What is currently agreed for the service | Shared services management (held here) | no | always |
| Service catalog owner's agreement | That the providing side agrees the changed or withdrawn agreement | Service catalog owner (Business Support) | no | always |
| The Technical Team's service levels and agreement | For a Technical Team service: the service levels the Technical Team drafted and its agreement as a party (Shared Operations 10) | Technical Team, over the "Service agreements" row with Shared services management, through Packaging & dissemination (Technical service offering) as the single contact point (mgmt-076, tech-081) | no | for a Technical Team service |
| A lasting shortfall | That a service performance review found a shortfall that lasts (Shared Operations 11) | Service performance review (`mgmt:capability/service-performance-review`, same subdomain) | no | when a review found one |
| The providing team's drafted service levels | For a new service, the levels the providing team drafted (Shared Operations 10); a Business Support level published before the agreement is in force is marked provisional (Q-111) | Service catalog & service levels (Business Support), or Packaging & dissemination (Technical Team; mgmt-076, tech-081) | no | for a first agreement |
| The result of the service standards check | That a new service's check against the service standards is finished (Service Management 5) | Service standards alignment (same subdomain) | no | for a first agreement |
| The renewal term | The fixed term on which an agreement renews (The Board, C-21): 12 months, renewing for another 12 months after the service performance review, in step with the annual budget | Policy content The Board set (third open register, P-46, mgmt3-087, 10 December 2026) | no | for a first agreement and each renewal |
| The service performance review for the term | That the review of the service over the term has been made, before the agreement renews (P-46) | Service performance review (`mgmt:capability/service-performance-review`, same subdomain) | no | for a renewal |
| The changed service standard | A service standard Standards has changed, which an existing agreement must meet at once (The Board, C-22) | Standards (Management context map, Standards to Shared services management, "Service standards") | no | when a service standard changes |

No fact about a person is an input or an output.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The changed service agreement | The agreement for the service as both sides agreed it after the change | Service catalog & service levels (Business Support), over the "Service agreements" row | no |
| The withdrawn service agreement | That the agreement for the service has ended, by agreement | Service catalog & service levels (Business Support), over the same row | no |
| The service agreement in force | The last agreement both sides agreed for a service; for a first agreement, also sent to the providing team when it is made (Q-111) | Anyone who asks (for example Service level definition, which keeps levels in step with it); Service catalog & service levels, or Packaging & dissemination, when a first agreement is made | no |
| The renewed service agreement | That an agreement renewed at the end of its fixed term (The Board, C-21) | The providing team (Service catalog & service levels, or Packaging & dissemination) | no |
| The realigned service agreement | The agreement as changed at once to meet a changed service standard (The Board, C-22) | The providing team, which brings its service levels into step | no |

## Preconditions

1. A service agreement is in force for the service (scenarios "A decided change to a service is reflected in its service agreement", "A decided withdrawal ends the service agreement", Given).
2. Business Support has decided the change or the ending by consensus and recorded it (journey stage 2; scenario "An agreement is not changed on a change Business Support has not decided").
3. For a withdrawal or change that would move a responsibility a decision from review assigned: the steward has decided it (Service Management 6; scenario "Nothing that moves a responsibility is withdrawn before the steward decides").
4. For recording a change or a withdrawal: both the Shared services agreement owner and the Service catalog owner have agreed it (graph description "Agreeing"; mode reason; two-way row; scenario "A draft is not an agreement").
5. For the first agreement of a new Business Support service: its check against the service standards in Service standards alignment is finished (Service Management 5; scenario "A new service's agreement waits for the service standards check").
6. For a realignment: Standards has approved and published the changed service standard (scenario "A changed service standard changes an agreement at once").

## Guarantees

1. A changed service agreement agreed by both sides is in force and available to Service catalog & service levels ("A decided change to a service is reflected in its service agreement").
2. A withdrawal agreed by both sides is shown as withdrawn and passed to Service catalog & service levels ("A decided withdrawal ends the service agreement").
3. The agreement in force is never changed on a change Business Support has not decided ("An agreement is not changed on a change Business Support has not decided").
4. A draft, or a change only one side has agreed, is never the agreement in force; the last agreed agreement stands ("A draft is not an agreement"; mode: AI drafts, people agree).
5. The capability does not set or publish service levels or the catalog, and does not handle open requests: those sit in Business Support (entry, Where it sits; journey stages 4 and 5).
6. A Technical Team service is under a service agreement in the same way: the Technical Team drafts its service levels and is a party, and guarantees 1 to 4 hold for it with the Technical Team in Business Support's place (Shared Operations 10; "A Technical Team service is under a service agreement like Business Support's"; mgmt-076 and tech-081, The Board's choice).
7. A withdrawn agreement withdraws the offering: a service whose agreement is withdrawn is no longer offered (Shared Operations 10; "A withdrawn agreement withdraws the offering").
8. A lasting shortfall found in a service performance review feeds a change to the agreement; the change still needs the providing team's decision (precondition 2) and both sides' agreement (precondition 4) (Shared Operations 11; "A lasting shortfall feeds a change to the agreement").
9. When the Shared services agreement owner does not accept a change or withdrawal Business Support has decided, the current agreement stays in force. E-2 does not apply, because the Management Team is itself a party. A Coaching & Advice member with no part in the service helps the two sides agree (K-01). If they still disagree, the Management Team's own route applies (E-1): the CEO or the CTO (direction), then the board of directors (fourth open register, mgmt4-036, option A; replaces "escalation (Governance), which returns the matter" of Service Management 6; "A disagreement keeps the current agreement and goes to facilitation, then the Management Team's own route"). Which roles act is a role question and is not settled here.
10. Nothing that would move a responsibility a decision from review assigned is withdrawn or changed before the steward decides (Service Management 6).
11. No first agreement for a new Business Support service is made before its check against the service standards is finished (Service Management 5).
12. A first agreement is made only when both parties have agreed it, the providing team by its own consensus, with no approval gate on a Product Team; once it is in force the providing team is told, so that a provisional service level can be proposed against it and recorded without the provisional mark (Q-111; Shared Operations 10; "A first agreement is in force once both parties agree it").
13. A service agreement between teams runs for a fixed term of 12 months and renews for another 12 months after the service performance review, in step with the annual budget; it renews on its term, not on a review alone (The Board, C-21, 10 December 2026; policy content set by The Board, P-46, mgmt3-087, third open register, 10 December 2026; "A service agreement renews on a fixed term").
14. When a service standard changes, an existing service agreement changes at once, not at its next renewal; a changed service standard never makes a Technical Team method or tooling binding on a team unless that method or tooling is itself an approved standard (The Board, C-22, 10 December 2026, with `tech-experimentation-innovation`'s condition; "A changed service standard changes an agreement at once"). The realignment emits *Proposed:* `mgmt:event/service-agreement-management/agreement-realigned` (Proposed id; agreement id, version and the service standard that caused it), which Service standards alignment's follow-up check consumes; the realignment never waits on the check (fourth open register, mgmt4-039; mgmt3-036).
15. If the service performance review has not been held when the term ends, the agreement carries on unchanged for up to 3 months. The review must be held in that time, and the agreement then renews for 12 months from the end of the original term. The missed review is recorded on the agreement (The Board, P-06, mgmt4-066, fourth open register, draft; "A missed review gives a short extension, not a lapse").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change or withdrawal is asked for a service with no agreement recorded | `mgmt.not-found.service-agreement-not-found` (new) | Nothing is changed | Check which service is meant; a new service gets a first agreement (guarantee 12) |
| A change is put forward that Business Support has not decided and recorded | `mgmt.not-ready.service-change-not-decided` (new) | The agreement in force stays as it was (guarantee 3) | Take the change through Business Support's consensus first |
| A change or withdrawal is to be recorded and only one side has agreed it | `mgmt.not-ready.service-agreement-not-agreed-by-both-sides` (new) | The last agreed agreement stands (guarantee 4) | Continue the agreement between the two sides |
| *Proposed.* The withdrawal or change would move a responsibility a decision from review assigned to Business Support | `mgmt.undecided.service-withdrawal-moves-responsibility` (to be reworded: the route is decided, Service Management 6) | Nothing is withdrawn or changed on it before the steward decides (guarantee 10) | Takes it to the steward |
| The Shared services agreement owner does not agree to a change Business Support has decided | `mgmt.declined.service-agreement-change-not-agreed` (renamed from `mgmt.undecided.service-agreement-disagreement`, mgmt5-029; the route is decided, mgmt4-036 option A) | The current agreement stays in force (guarantee 9) | Asks for a Coaching & Advice member with no part in the service to help the two sides agree; if they still disagree, the Management Team's own route: the CEO or the CTO, then the board of directors |
| The term ends and the service performance review has not been held | `mgmt.not-ready.service-performance-review-not-held` (new) | The agreement carries on unchanged for up to 3 months, with the missed review recorded on it (guarantee 15) | Holds the review within the 3 months; the agreement then renews for 12 months from the end of the original term |
| The first agreement for a new Business Support service is to be made before its check against the service standards is finished | `mgmt.not-ready.service-standards-check-not-finished` (existing) | No agreement is made (guarantee 11) | Finishes the check in Service standards alignment |
| A changed service standard would make a Technical Team method or tooling binding on a team when that method or tooling is not an approved standard | `mgmt.not-permitted.unapproved-method-made-binding-by-service-standard` (existing; C-22 condition) | The agreement is realigned without making it binding (guarantee 14); Service standards alignment checks the realigned agreement afterwards as a follow-up, never a step the realignment waits on (mgmt3-036) | Takes the method or tooling through the Technical Team's proposal and Standards' approval if it is to bind |
| A realignment names a service standard that is not approved and published | `mgmt.not-found.standard-not-published` (existing) | Nothing is realigned | Checks which standard is meant |
| *Proposed.* It is needed whether the changed agreement must first meet the service standards | `mgmt.undecided.service-standards-check-on-change` (new) | Open | Stop and raise the open question (entry, open question 3) |

## Rules enforced

No catalog rule yet. From the Management context map, section 2 (open host service, ACL at the team boundary): the outputs are published in Shared services management's terms and Business Support translates them. From the journey gap, stage 2, and `CLAUDE.md` (a change that shifts responsibility between teams needs the user's decision): precondition 3.

## Related capabilities

Edges to other capabilities in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`bss:capability/consensus-decision-making`) | precedes | Service agreement management | Stage 2 then stage 3; precondition 2 needs Business Support's decision. Not reported as `requires`, because the recorded decision is the input, not the consensus capability's own output to this one |
| Team decision log (`bss:capability/team-decision-log`) | precedes | Service agreement management | Stage 2 then stage 3; precondition 2 needs the decision recorded |
| Service agreement management | precedes | Service request intake (`bss:capability/service-request-intake`) | Stage 3 then stage 4 (journey order only) |
| Service level definition (`bss:capability/service-level-definition`) | requires | Service agreement management | Its precondition 3 ("A service agreement is in force for the service") and guarantee 2 (levels in step with the agreement in force) hold only because this capability produced the agreement (`bss:catalog/contract/service-level-definition`) |
| Service standards alignment (`mgmt:capability/service-standards-alignment`) | precedes | Service agreement management | For a new Business Support service, the check against the service standards is finished before the agreement is made (Service Management 5; precondition 5). Replaces any `parallel_with` between the two |
| Service agreement management | precedes | Service catalog publication (`bss:capability/service-catalog-publication`) | Stage 3 then stage 5; whether a listing change needs the agreement first is Business Support's open question (`bss:catalog/capability/service-catalog-publication`, open question 9) |
| Service performance review (`mgmt:capability/service-performance-review`) | requires | Service agreement management | Its precondition 1 (an agreement in force) holds only because this capability produced it (graph basis: the service performance review contract; guarantee 4) |
| Service performance review (`mgmt:capability/service-performance-review`) | triggers | Service agreement management | A lasting shortfall feeds an agreement change (graph basis: Shared Operations 11; guarantee 8) |
| Team process improvement (`bss:capability/team-process-improvement`) | parallel_with | Service agreement management | Same stage of `mgmt:journey/service-performance-review` (stage 4); agreement changes are made here, process changes there (Business Support graph; basis: `bss:catalog/contract/team-process-improvement`, guarantee 3) |
| Technical service offering (`tech:capability/technical-service-offering`) | precedes | Service agreement management | Stage 2 then stage 4 (Technical graph; basis: `tech:catalog/contract/technical-service-offering`) |

## Links

- Capability entry: [`../capabilities/service-agreement-management.md`](../capabilities/service-agreement-management.md)
- Specification: [`../specifications/service-agreement-management.feature`](../specifications/service-agreement-management.feature)
- Rules: none in the catalog yet.
- Decisions: none specific to this capability.
- Cross-domain contracts it relies on: [`shared-services-management-to-service-catalog-service-levels-service-agreements`](shared-services-management-to-service-catalog-service-levels-service-agreements.md) (draft); and, for the Technical Team row, [`shared-services-management-to-packaging-dissemination-service-agreements`](shared-services-management-to-packaging-dissemination-service-agreements.md) (draft; the Technical party is Packaging & dissemination through `tech:capability/technical-service-offering`).

## Open questions

1. Decided (Service Management 6): a withdrawal or change that moves a responsibility goes to the steward first (guarantee 10).
2. Decided (Service Management 6; reworded by the fourth open register, mgmt4-036 option A): on disagreement the current agreement stays in force, a Coaching & Advice member with no part in the service helps, and then the Management Team's own route applies (guarantee 9). Which roles act is open (a role question).
3. Decided for a new service (Service Management 5, guarantee 11). Whether a changed agreement is checked against service standards is still open (entry, open question 3).
4. Open requests (entry, open question 4) and what an agreement contains (open question 6) stay open. First agreements (Q-111), renewal on a fixed term (C-21) and realignment at once on a changed service standard (C-22) are decided (guarantees 12 to 14; entry, open question 7); the term is 12 months, renewing after the service performance review (P-46, third open register). What follows if the review is not made by the end of the term is decided (P-06, fourth open register: a short extension of up to 3 months; guarantee 15). Which role marks a level agreed: the Service catalog owner (The Board, R-09, third open register).
5. Events: `service-agreement-changed` is consumed by Business Support's `propose-service-level` (Q-051 (5)); `service-agreement-made` is consumed by the same operation (third open register, bss3-046: Business Support adds the `consumes` entry). No event goes to the Technical Team yet, and none carries a renewal. A realigned agreement is checked afterwards in Service standards alignment (mgmt3-036), inside this subdomain; the realignment reaches the check as `agreement-realigned` (fourth open register, mgmt4-039), with no context-map row. Business Support need not consume it now.
6. The Technical Team's services (Shared Operations 10): decided 9 December 2026 (mgmt-076, tech-081): the party is Packaging & dissemination through `tech:capability/technical-service-offering`, the agreement names the subdomain that provides each service, and the cross-domain contract is written (see Links). The capability is still limited here to `bss:journey/service-change-or-retirement`; no Technical Team journey uses it yet.
