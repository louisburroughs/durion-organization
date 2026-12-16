---
id: mgmt:catalog/contract/emergency-declaration-and-coordination
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/emergency-declaration-and-coordination
graph_nodes: [mgmt:capability/emergency-declaration-and-coordination]
sources:
  - mgmt:catalog/capability/emergency-declaration-and-coordination
  - mgmt:catalog/specification/emergency-declaration-and-coordination
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/insurance-programme-management
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-041)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-042)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-046)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (15, 23)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-23, mgmt3-067; R-15, mgmt3-092; pt3-037)
---

# Emergency declaration and coordination: capability contract

Promises the teams, Brand & corporate communications and Insurance programme management that an emergency is declared only by a person in the Management Team on a referral, is recorded in Enterprise risk and made known to those it concerns, that its binding decisions are recorded, and that a loss it brings which may be insured is made known to the Enterprise risk officer. Written for one journey: making an insurance claim (`mgmt:journey/insurance-claim`, stage 1); the declaration and coordination are covered because the notice rests on them. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The emergency referral | That an incident crosses teams or cannot wait for consensus, and what is known of it | Product Teams (Consensus decisions & escalation), Business Support (Security operations & incident response), Technical Team (Consensus decisions & escalation), per the context-map rows; *Proposed:* a Management domain (journey trigger; no agreed message, open question 6) | *Proposed:* Open: may concern people affected or involved; held by the referring team (open question 8) | always, for a declaration |
| The decision to declare, or not to declare | That a person has decided the incident is, or is not, a declared emergency | Enterprise risk (decided 7 December 2026); the Continuity and emergency coordinator, with the Enterprise risk officer contributing (third open register, R-15) | no | before a declaration |
| A binding decision | What is decided in coordinating the response, and which teams it binds | The CEO or the CTO, by the emergency's domain; the other if one is unavailable (decided 7 December 2026); where both domains are touched, each decides the part in their own domain and they decide the shared part together by consensus, or the board does if they cannot agree in time (decided 9 December 2026, mgmt-087); it lapses at closure except an irreversible outside commitment made under it (guarantee 13; P-23); *Proposed:* what it may cover during the emergency within a team's own decisions is open (open question 4) | Open | during the emergency |
| An unanswered out-of-hours security alert or report | That no role on Business Support's out-of-hours security rotation answered an alert or report, and what is known of it; it arrives as an emergency referral | Business Support (Security operations & incident response, `bss:capability/out-of-hours-security-response`), over the row "Emergency referrals to the Management Team" (steward survey, Business Support, Data Management & Security 5) | Open (as the referral) | when no role on call answers |
| A further referral of the same situation | That the owning team or Security operations & incident response refers a situation already open as a case | As the emergency referral | Open (as the referral) | when a second source refers |
| The corporate continuity plan | The plan as last approved | Enterprise risk (`mgmt:capability/corporate-continuity-planning`; same subdomain) | no | when the response uses it |
| A loss or incident the emergency brought | That a loss or incident has occurred that may be covered by insurance | Continuity and emergency coordinator, from the coordination of the response | no: the loss, not the person | for the notice of a loss |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The declared emergency | That an emergency is declared, its scope as known, and that it is coordinated from Enterprise risk | Held in Enterprise risk; made known to the referring team and to Brand & corporate communications (cross-domain contracts below) | no |
| The record that a referral was not declared | That the incident stays with the team below the level of a declared emergency | The referring team | no |
| The record of binding decisions | Each binding decision and the teams it binds | Held in Enterprise risk; made known to the teams it binds | Open (as the input) |
| Notice of a loss from the emergency | That a loss or incident that may be insured has occurred in a declared emergency | Enterprise risk officer, for Insurance programme management (same subdomain) | no |
| The closure of the emergency | That Enterprise risk has closed the emergency, that its binding decisions stop binding and are marked for review afterwards, and which irreversible outside commitments made under them stand (guarantee 13) | Held in Enterprise risk; made known to the teams (the referral rows; to a Product Team by the event `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`, third open register pt3-037) and to Brand & corporate communications | no |
| The review of the binding decisions | The later review of the binding decisions taken during the emergency, recorded after closure in Enterprise risk (second open register, mgmt2-042) | Governance, over the row Enterprise risk to Governance, for the board through `mgmt:capability/board-reporting`; lessons to the continuity plan and the risk register (same subdomain) | no |

## Preconditions

1. For a declaration, or a decision not to declare: an incident has been referred to the Management Team (journey trigger, `mgmt:journey/cross-team-emergency`; context-map rows; scenarios "A referred incident is declared an emergency and coordinated in Enterprise risk" and "A referred incident that is not declared an emergency stays with its team", Given).
2. For a binding decision, a notice of a loss or a closure: an emergency is declared and recorded in Enterprise risk (scenarios "A loss from a declared emergency that may be insured is made known for the insurance programme" and "Binding decisions taken during a declared emergency are recorded with it", Given).
3. For the review of the binding decisions: the emergency has been closed in Enterprise risk (scenario "The binding decisions are reviewed in Enterprise risk after closure and the result goes to Governance for the board", Given; second open register, mgmt2-042).

## Guarantees

1. An emergency is declared, or a referral is not declared, only by a person in the Management Team; *Proposed:* no AI agent declares, declines or makes a binding decision ("A referred incident is declared an emergency and coordinated in Enterprise risk"; rests on the graph's candidate mode, human-only).
2. A declared emergency is recorded in Enterprise risk, and the referring team and Brand & corporate communications are told of it ("A referred incident is declared an emergency and coordinated in Enterprise risk"; policy, points 1 and 2; context-map rows).
3. A referral that is not declared leaves no declared emergency, and the incident stays with the team that handles it below that level ("A referred incident that is not declared an emergency stays with its team"; policy, point 3).
4. A loss or incident from a declared emergency that may be insured is made known to the Enterprise risk officer; whether the insurer is notified is not decided here ("A loss from a declared emergency that may be insured is made known for the insurance programme"; `mgmt:catalog/contract/insurance-programme-management`, precondition 1 and guarantee 1).
5. No outside message is approved here; what is said outside is coordinated and approved in Brand & corporate communications ("What Durion says outside during a declared emergency is approved in Brand & corporate communications"; `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3).
6. Every binding decision taken during a declared emergency is recorded with it and made known to the teams it binds ("Binding decisions taken during a declared emergency are recorded with it"; outcome of the candidate journey `mgmt:journey/cross-team-emergency`).
7. Nothing here directs the defence of a claim, uses emergency (break-glass) access, or notifies an insurer or a regulator: those sit in Disputes & claims, Workplace technology & support, Insurance programme management and Compliance. No scenario; it follows from `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims` point 1, `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk` point 5, and the journey stages that place notification elsewhere (`mgmt:journey/insurance-claim`, stage 2; `mgmt:journey/cross-team-emergency`, stage 5).
8. A binding decision is recorded only as taken by the CEO or the CTO, by the emergency's domain, or by the other when the one whose domain it is is unavailable; the record shows who took it. It binds for the emergency's duration only, and it never requires the Technical Team to run anything in production ("A binding decision is taken by the CEO or the CTO, by the emergency's domain", "The other founder role acts when the one whose domain it is is unavailable", "A binding decision cannot require the Technical Team to run anything in production"; steward survey Risk & Compliance 1; domain map, Decisions from review, 7 December 2026).
9. An emergency is closed only in Enterprise risk; at closure its binding decisions stop binding and are marked for review afterwards, and the teams are told the matter is back with them ("The emergency is closed in Enterprise risk and its binding decisions are reviewed afterwards"; same decision).
10. A referral is received without the referring team's consensus when made by a member holding the incident role, and a security referral is received before any notification assessment by the Privacy officer; the first referral of a situation opens the case and a later one joins it, so one situation has one case ("A member holding the incident role refers without waiting for the team's consensus", "A security referral does not wait for the Privacy officer's notification assessment", "A second referral of the same situation joins the case the first one opened"; steward survey Risk & Compliance 2).
11. When an emergency touches both the CEO's and the CTO's domains, the CEO and the CTO each decide the part in their own domain and decide the shared part together by consensus, for the emergency's duration only, reviewed afterwards as for any emergency decision. If they cannot agree in the time the emergency allows, the shared part goes to the board, the tie-breaker for the founder-level pair, and nothing is recorded as binding on it until the board decides. Governance tells the board at once through `mgmt:capability/board-reporting`. If one executive is unavailable the other acts (guarantee 8) ("An emergency that touches both domains is decided part by part, and the shared part together", "A shared part the founders cannot agree in time goes to the board"; open register, mgmt-087).
12. The later review of the binding decisions sits in Enterprise risk, in this capability, and is recorded only after the emergency is closed (stage 7 of `mgmt:journey/cross-team-emergency`); its result goes to Governance over the row Enterprise risk to Governance for the board, and reaches the board through `mgmt:capability/board-reporting`. *Proposed:* The review changes no binding decision and approves nothing for the board ("The binding decisions are reviewed in Enterprise risk after closure and the result goes to Governance for the board"; second open register, mgmt2-042). Who reviews is a role question.
13. A binding decision lapses when the emergency closes. Only two things outlast it: an irreversible outside commitment made under it (a contract signed, a payment made, a notice sent), which the closure records as standing, and the emergency's records. Any other measure taken during the emergency binds nobody after closure and is adopted afterwards, if at all, by the normal route ("Only irreversible outside commitments and the records outlast the closure"; third open register, P-23, mgmt3-067, policy content The Board set, draft). When the referring team is a Product Team, the closure is sent to it as an event, so that its Incident coordinator knows the binding decisions no longer prevail (third open register, pt3-037).

## Error behaviour

All codes are *new* unless marked, proposed in this run's notes and not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A declaration is asked for with no referral | `mgmt.not-ready.emergency-referral-not-received` | Nothing is declared (precondition 1) | Has the incident referred by the team or subdomain that handles it |
| Something is asked of an emergency that is not declared and recorded | `mgmt.not-found.declared-emergency-not-found` | Nothing is recorded or made known (precondition 2) | Checks which emergency is meant, or has the incident referred |
| *Proposed:* An AI agent, or no person, is to declare, decline or make a binding decision | `mgmt.not-permitted.emergency-decision-only-by-a-person` | Nothing is declared or decided (guarantee 1) | Brings the matter to a person in the Management Team |
| A referred incident is not declared an emergency | `mgmt.declined.incident-not-declared-an-emergency` | No declared emergency exists; the incident stays with its team (guarantee 3) | The team keeps handling the incident below that level |
| An outside message is to be approved here | `mgmt.not-permitted.outside-message-not-approved-in-enterprise-risk` | Nothing is approved (guarantee 5) | Takes it to Brand & corporate communications |
| The defence of a claim is to be directed, or a settlement agreed, from here | `mgmt.not-permitted.defence-not-directed-from-enterprise-risk` (existing) | Nothing is directed or agreed (guarantee 7) | Takes it to Disputes & claims |
| *Proposed.* It must be known whether the incident crosses teams or cannot wait for consensus | `mgmt.undecided.emergency-declaration-criteria` | Nothing is declared on an assumed criterion | Stops and raises the open question (entry, open question 2) |
| A binding decision is offered by someone other than the CEO or the CTO | `mgmt.not-permitted.emergency-binding-decision-not-by-founder-role` | It does not bind; nothing is recorded as binding (guarantee 8) | Brings the decision to the CEO or the CTO |
| An emergency is referred again for a situation already open | `mgmt.declined.emergency-already-open` | The referral joins the open case; no second case is opened (guarantee 10) | Carries on with the open case |
| A closure is asked for an emergency that is not declared and recorded | `mgmt.not-found.declared-emergency-not-found` | Nothing is closed (precondition 2) | Checks which emergency is meant |
| The review of the binding decisions is to be recorded before the emergency is closed | `mgmt.not-ready.emergency-not-closed` (new, second open register apply notes) | Nothing is reviewed or sent to Governance (precondition 3, guarantee 12) | Waits for the closure in Enterprise risk |
| *Proposed.* A binding decision would reach, during the emergency, into what a team decides for itself (narrowed by the third open register: what outlasts closure is decided, P-23) | `mgmt.undecided.emergency-binding-decision-scope` (existing; meaning narrowed, see apply-3 notes) | Nothing is recorded as binding | Stops and raises the open question (entry, open question 4) |
| A binding decision is offered as binding after closure, and it is not an irreversible outside commitment made during the emergency | `mgmt.not-permitted.emergency-decision-beyond-closure` (new, third open register apply notes) | Nothing is recorded as binding after closure (guarantee 13) | Takes the measure through the normal route |
| *Proposed.* It must be known what a notice of a loss from the emergency holds | `mgmt.undecided.emergency-loss-notice-content` | The notice is given as known; nothing is added on an assumption | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A Management domain refers an incident | `mgmt.undecided.emergency-referral-route-not-agreed` | The referral is kept as given, not treated as received over an agreed link | Stops and raises the open question (entry, open question 6) |
| *Proposed.* Facts about a person are to be recorded with the emergency | `mgmt.undecided.personal-data-in-emergency-record` | Open | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantees 2, 3 and 7 (points 1, 2, 3 and 5) and their errors.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: guarantee 5 and its `not-permitted` error (point 3).
- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 7 and the existing `not-permitted` error (point 1).
- Guarantee 1 rests on the graph's mode (candidate), not on a catalog rule. Guarantee 6 rests on a candidate journey's outcome.
- No external constraint is enforced: no law on emergencies or on notifying regulators, insurers or customers is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/insurance-claim`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Emergency declaration and coordination | triggers | Insurance programme management (`mgmt:capability/insurance-programme-management`) | The notice of a loss from a declared emergency makes that contract's precondition 1 true, so that the Enterprise risk officer decides on notifying the insurer (guarantee 4; stage 1 to stage 2; graph role edge "insurer notification during the emergency") |

Not reported as edges: Lawsuit and claim intake and Financial fraud investigation share stage 1, but each is another source of notice to Enterprise risk, not work that runs alongside this one; no source orders or joins them.

## Links

- Capability entry: [`../capabilities/emergency-declaration-and-coordination.md`](../capabilities/emergency-declaration-and-coordination.md)
- Specification: [`../specifications/emergency-declaration-and-coordination.feature`](../specifications/emergency-declaration-and-coordination.feature)
- Rules: [`../policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md), [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?" and "Which Management subdomain declares and coordinates an emergency?"
- Cross-domain contracts it relies on: [`enterprise-risk-to-brand-corporate-communications-declared-emergencies`](enterprise-risk-to-brand-corporate-communications-declared-emergencies.md), [`enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`](enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md), [`enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination`](enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md), [`enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination`](enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination.md) (all written in this run). The notice of a loss stays inside Enterprise risk; no cross-domain contract is needed.

## Open questions

1. *Decided 9 December 2026 (open register, mgmt-087):* when an emergency touches both domains, each founder role decides its own part and they decide the shared part together, or the board does (guarantee 11); the undecided code for the declaring authority is no longer raised here. *Decided 10 December 2026 (third open register, R-15):* the Continuity and emergency coordinator declares and closes, with the Enterprise risk officer contributing; binding decisions stay with the CEO and the CTO. The rest was decided on 7 December 2026 (guarantee 8).
2. The criteria for declaring (entry, open question 2).
3. What a closure must record (entry, open question 3). Closing in Enterprise risk was decided (guarantee 9); the operation `record-emergency-closure` is added to the tool design (open register, mgmt-041). *Decided 10 December 2026 (second open register, mgmt2-042):* the review afterwards sits in Enterprise risk, in this capability (guarantee 12; operation `record-binding-decision-review`); who reviews is a role question. The earlier code for an undecided closure is retired, with no replacement code: the closure is an input from Enterprise risk, `record-emergency-closure`, guarantee 9 (second open register, mgmt2-046 and pt2-011; The Board's confirmations of 10 December 2026, point 15).
4. *Decided in part (third open register, P-23):* what outlasts closure (guarantee 13). Still open: what a binding decision may cover during the emergency within what a team decides for itself (entry, open question 4).
5. What a notice of a loss must hold (entry, open question 5).
6. A referral from a Management domain goes through the Management Team's Consensus decisions & escalation (steward survey Risk & Compliance 2), but no context-map row carries it yet (entry, open question 6).
7. Personal data in the emergency record (entry, open question 8).
8. Guarantee 7 has no scenario; guarantee 1 rests on a candidate mode and guarantee 6 on a candidate journey outcome.
9. The codes for a binding decision offered by someone other than the CEO or the CTO, and for a referral of a situation already open, are defined in `errors.md` and now used in the error table above (open register, mgmt-041).
