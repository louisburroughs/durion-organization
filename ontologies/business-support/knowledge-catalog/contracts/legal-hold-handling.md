---
id: bss:catalog/contract/legal-hold-handling
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/legal-hold-handling
graph_nodes: [bss:capability/legal-hold-handling]
sources:
  - bss:catalog/capability/legal-hold-handling
  - bss:catalog/specification/legal-hold-handling
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/retention-schedule-management
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-01, C-06)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-048, bss-059)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-027, mgmt2-034)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-010)
---

# Legal hold handling: capability contract

Promises those who may request a legal hold, and whoever holds the records, that a hold is placed and lifted only with the Records manager's approval, that each holder is told what to suspend, that suspending stays with the holder, and that a holder can find out whether a hold covers its records. Written for one journey: recovering technology from a leaver (`mgmt:journey/workplace-leaver-recovery`, stage 4), where the records are the workplace mail and chat of a departing person, run in the Management Team's Workplace technology & support.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The legal hold request | That a matter needs records preserved, and which records. What a request must hold is not recorded (open question 5) | Regulatory & compliance advisory (Legal domain), Disputes & claims or Compliance (context maps: "Legal hold requests"); Tax & statutory filings through Compliance | Open: yes where the request names a person whose records are to be preserved; held in Records management & retention | to place a hold |
| *Proposed.* The holders of the records in scope | Which team or subdomain holds each kind of record the hold covers; here Workplace technology & support, for workplace mail and chat (graph) | Open. No data inventory row reaches this subdomain; within the domain, Data governance & stewardship (journey `bss:journey/legal-hold`, stage 2) | no | to place a hold |
| The Records manager's approval of what the hold covers | That the Records manager approved the proposed scope, or did not | Records manager | no | before a hold is placed |
| That the matter has ended, with the request to lift the hold | That the matter the hold serves is over and lifting is asked for | The requester that placed the hold only: Legal through Legal hold requests, Disputes & claims or Compliance through their own capabilities (Data Management & Security 13) | no | to lift a hold |
| The Records manager's approval of the release | That the Records manager approved lifting the hold, or did not | Records manager | no | before a hold is lifted |
| Which records to preserve under a hold on finance records | The records, by class, store or reference, to keep from change and disposal while a hold the Records manager places on finance records lasts (C-06). Never the matter behind the hold | Compliance (Management Team), with the Compliance officer's judgement on implication recorded in the hold request (R-01), on `mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve` (event `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named`); taken in by `propose-hold-scope` as its second input, next to the hold request (fifth open register, mgmt5-010 (a), 11 December 2026) | no | when the Records manager places a hold on finance records |
| The records asked about | Whose workplace mail and chat, or which kind of record, a holder asks about | Open. For this journey, Workplace technology & support (Management Team), on the drawn hold-notice row "Notice to suspend disposal and the hold check at disposal, including the legal hold check cleared for a leaver" (Business Support context map; corrected 10 December 2026, bss3-016); no cross-domain contract yet (open question 2) | yes: the departing person's identity; held in Employment & separation and, for the accounts, Workplace technology & support | for a check |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed scope of the hold | Which kinds of record, held where, the hold would cover | Records manager | Open: yes where it names a person |
| The notice to suspend disposal | That a hold covers records the holder holds, and which | Every holder of records the hold covers (Data Management & Security 14), on the hold-notice rows with one list of holders per team (open register bss-059, mgmt2-027); here Workplace technology & support. In an outside fraud investigation, the notice goes to Compliance, which holds it, on the row Records management & retention to Compliance; Compliance, not this capability, tells Accounting & financial reporting which records to preserve (The Board, 10 December 2026, point 5; mgmt2-034; Q-028, second confirmation cycle) | yes where it names the person whose mailbox and chat are covered |
| Whether a hold covers the records asked about | That a hold covers them, or that none does. Never the matter behind the hold | The holder that asked; here the Workplace technology administrator | yes: it concerns a named person's records |
| The notice that the hold is lifted | That disposal is no longer suspended and the retention schedule applies again | Each holder that was told to suspend | yes where it names a person |
| *Proposed.* The record of the hold | Its request, approved scope, holders told, approvals and release | Held in Records management & retention | yes where the scope names a person |

The mailbox and chat themselves never enter this capability; they stay in Workplace technology & support. This file names kinds of fact only and holds no personal data.

## Preconditions

1. To place a hold: a legal hold request has been received from the Legal domain, Disputes & claims or Compliance (`bss:catalog/policy/who-may-request-a-legal-hold`; scenarios "A legal hold is placed only once the Records manager has approved what it covers" and "A need for a hold in Tax & statutory filings comes through Compliance").
2. To place a hold: the holders of the records in scope are known (Inputs; graph `relates_to` edges; scenario "A hold that covers a leaver's mailbox and chat is carried out where they are held", Given).
3. To lift a hold: the hold is in place, the matter has ended and lifting has been asked for by the requester that placed the hold (graph description; scenarios "A legal hold is lifted only when the matter has ended and the Records manager approves" and "Only the requester that placed a hold may ask to lift it"; Data Management & Security 13).
4. For a check: the records asked about are named (scenario "Where no hold covers the leaver's mailbox and chat, the retention schedule alone applies", When).

## Guarantees

1. A hold is placed, and a holder told to suspend disposal, only once the Records manager has approved what the hold covers ("A legal hold is placed only once the Records manager has approved what it covers").
2. Only a request from the Legal domain, Disputes & claims or Compliance is received as a legal hold request; a need in Tax & statutory filings is received through Compliance ("A need for a hold in Tax & statutory filings comes through Compliance").
3. Once a hold is placed, each holder of records it covers is told which records to suspend disposal of; suspending is carried out where the records are held, and no record is preserved, kept or disposed of here ("A hold that covers a leaver's mailbox and chat is carried out where they are held").
4. A hold stays in place until it is lifted; a person's departure lifts none, and neither does the retention schedule (same scenario; `bss:catalog/contract/retention-schedule-management`, guarantee 5).
5. A holder that asks learns whether a hold covers the records named; where none does, the retention schedule alone applies ("Where no hold covers the leaver's mailbox and chat, the retention schedule alone applies").
6. A hold is lifted only when the matter has ended and the Records manager has approved the release; the holders are then told and the records return to the retention schedule ("A legal hold is lifted only when the matter has ended and the Records manager approves").
7. *Proposed.* A check discloses whether a hold applies and never the matter behind it (*Proposed* shape, no scenario covers it).
8. *Proposed.* The record of a hold (request, approved scope, holders told, approvals, release) can be read afterwards (Outputs; *Proposed* shape, no scenario covers it).
9. A request to lift a hold is received only from the requester that placed it ("Only the requester that placed a hold may ask to lift it"; Data Management & Security 13).
10. An urgent hold request made without the outside legal service's view is received and placed like any other, once the Records manager has approved what it covers; the requester confirms it afterwards ("An urgent hold is placed without waiting for the outside service's view"; Data Management & Security 13).
11. Every holder of records a hold covers is told, and a holder can check for holds at the moment a disposal takes effect ("Every holder is told, and each disposal checks for holds when it takes effect"; Data Management & Security 14).
12. On a departure, the answer to Workplace technology & support's check is its clearance: no account is closed, licence released or device wiped until the check clears ("On a departure, accounts, licences and devices wait for the hold check to clear"; Management steward survey, Shared Operations 14). For a leaver's device that is not returned, a remote lock may follow at once and a remote wipe only after the check clears; Employment & separation decides what else follows (The Board, 10 December 2026, C-20). The wipe, the lock and the decision sit in the Management Team, not here.
13. Before a product is switched off, the Product Team (DevOps) is told of any hold covering data in the product, and the held data is preserved first ("Held data is preserved before a product's switch-off"; Product Team steward survey, Product Development 12).
14. In the outside investigation of suspected financial fraud, the notice to suspend disposal goes to Compliance, which holds it; Accounting & financial reporting is told only what to preserve, never the matter behind the hold ("In an outside fraud investigation Compliance holds the hold notice"; The Board, 10 December 2026, point 5; open register-2 mgmt2-034).
15. A hold on finance records is placed by the Records manager only where the hold request records the Compliance officer's judgement that someone in Accounting & financial reporting may be implicated, or that it cannot be ruled out; otherwise the Financial controller approves and places it in the finance system, and this capability places nothing (The Board, R-01, fourth open register, 11 December 2026). When the Records manager places such a hold, the instruction naming which records to preserve is received here, in Records management & retention, not by Accounting & financial reporting (The Board, C-06, 11 December 2026); the records themselves stay where they are held. The instruction is taken in when the scope is drawn, and a confirmation goes back to Compliance: the existing notice to suspend disposal, records by class, store or reference only, never who may be implicated (fifth open register, mgmt5-010 (a), 11 December 2026; scenario "On a hold on finance records the Records manager places, what to preserve comes here and a confirmation goes back to Compliance").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hold is asked for by anyone other than the Legal domain, Disputes & claims or Compliance, or a departure alone is put forward as the reason for a hold | `bss.not-permitted.legal-hold-requester-not-recognised` | No hold is proposed or placed (guarantee 2); a departure is not a request | Takes the need to Legal, Disputes & claims or Compliance; Tax & statutory filings goes through Compliance |
| A scope is proposed and the Records manager has not yet approved it | `bss.not-ready.legal-hold-scope-not-approved` | No hold is placed and no holder is told (guarantee 1) | Waits for the approval |
| *Proposed.* The Records manager does not accept the proposed scope | `bss.declined.legal-hold-scope-not-accepted` | No hold is placed; a hold already in place stays as it is | Proposes a changed scope |
| *Proposed.* The holder of a kind of record in scope cannot be told | `bss.not-found.record-holder-not-identified` | No scope is proposed with an assumed holder | Names the holder, with Data governance & stewardship |
| *Proposed.* A hold named for release or reading is not recorded | `bss.not-found.no-legal-hold-recorded` | Nothing is changed | Checks which hold is meant |
| Release is proposed and the Records manager has not yet approved it | `bss.not-ready.legal-hold-release-not-approved` | The hold stays in place (guarantee 6) | Waits for the approval |
| *Proposed.* The Records manager does not accept the release | `bss.declined.legal-hold-release-not-accepted` | The hold stays in place | Waits until the matter has ended, then asks again |
| Lifting is asked for by someone other than the requester that placed the hold | `bss.not-permitted.legal-hold-release-by-another-requester` (new) | The hold stays in place (guarantee 9) | Takes the matter to the requester that placed the hold |
| *Proposed.* It is asked whether a holder has in fact suspended disposal | `bss.undecided.legal-hold-holder-confirmation` | Only that the holder was told is stated | Stops and raises the open question (open question 3) |

`bss.declined.records-under-legal-hold` (existing) is raised by the capabilities that hold and dispose of records, not here.

## Rules enforced

- `bss:catalog/policy/who-may-request-a-legal-hold`: precondition 1; guarantee 2 and its error.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 3; workplace mail and chat are within a hold's reach.
- *Proposed.* The graph's mode (AI-led and human-approved, candidate): guarantees 1 and 6.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Legal hold handling | parallel_with | Retention schedule management (`bss:capability/retention-schedule-management`) | Both are used at stage 4; no source orders them. One says how long the mail and chat are kept, the other whether disposal is suspended |
| Legal hold handling | parallel_with | Company software administration (`mgmt:capability/company-software-administration`) | Both are used at stage 4; no source orders them |

Not reported, because the sources do not show it: `Company software administration requires Legal hold handling` (the decision that the holder carries a hold out points that way; the hold-notice row to Workplace technology & support is drawn, but no source names the edge); any edge with Access revocation or Joiner and leaver setup (stage 2), or with Renewal and licence tracking (stage 6), although removing an account or releasing a licence could destroy what a hold covers (open question 6).

## Links

- Capability entry: [`../capabilities/legal-hold-handling.md`](../capabilities/legal-hold-handling.md)
- Specification: [`../specifications/legal-hold-handling.feature`](../specifications/legal-hold-handling.feature)
- Rules: [`../policies/who-may-request-a-legal-hold.md`](../policies/who-may-request-a-legal-hold.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support and Management domain maps, Decisions from review, "Who may request a legal hold?" and "How far do legal holds and the retention schedule reach?"; Business Support decisions from the steward survey, Data Management & Security 13 and 14 (7 December 2026).
- Cross-domain contracts it relies on: `mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve` (which records to preserve under a hold on finance records the Records manager places; C-06, mgmt5-010). Context-map rows carry "Legal hold requests" into Records management & retention from Regulatory & compliance advisory, Disputes & claims and Compliance; this journey makes no request, and no cross-domain contract for those rows was written here (open question 7). The hold-notice rows out to each team's holders (Workplace technology & support, Procurement and Governance in the Management Team; DevOps and Product design & UX; Tools-development sandboxes and Automation & agent tooling) are drawn in the Business Support context map; no cross-domain contract is written for them (open question 2).

## Open questions

1. Whether stage 4 only checks for a hold or can lead to a new one (entry, open question 1). The contract covers the check and the general placing and lifting. Settled for a departure alone (Business Support domain map, Decisions from review, "Who may request a legal hold"; confirmed 10 December 2026 under The Board's point 16): only Legal, Disputes & claims and Compliance may request a hold, so a departure alone is refused as `bss.not-permitted.legal-hold-requester-not-recognised` and `bss.undecided.legal-hold-on-departure` is no longer raised.
2. Settled in part (Data Management & Security 14; open register bss-059 and mgmt2-027; confirmed 10 December 2026 under The Board's point 16): every holder is told, on the hold-notice rows with one list of holders per team, now drawn in the Business Support context map, so `bss.undecided.legal-hold-notice-handover-message` is no longer raised. The notice to Compliance for an outside fraud investigation (guarantee 14) travels on the row Records management & retention to Compliance, now drawn in both maps; Compliance tells Accounting & financial reporting what to preserve on its own row, and this capability tells it nothing directly (second confirmation cycle, 10 December 2026, Q-028). Still open: no cross-domain contract says what the notice, the check and its answer carry. Needs agreement from `mgmt-shared-operations` and `mgmt-risk-compliance`.
3. How a holder confirms that it has suspended disposal (entry, open question 3).
4. Decided (Data Management & Security 13): only the requester that placed a hold may ask to lift it (entry, open question 5).
5. What a request and a scope contain, including what they record about a person, and who may read it (entry, open question 6). Needs a privacy requirement from Privacy & data protection (same domain).
6. Decided (Management steward survey, Shared Operations 14): no account is closed, licence released or device wiped until the hold check clears (guarantee 12). Conflict 25 (confirmed 9 December 2026): revocation comes first and is not a disposal; every disposal stage re-checks holds when it takes effect; none comes before preservation and the hold check. Carrying the stage order is the Management side's (entry, open question 4).
7. Whether the cross-domain contracts for the "Legal hold requests" rows are written on the requesters' side (they own the request) or here (Records management & retention owns the hold). Not decided; none exists yet.
8. What the law requires to be preserved, in the US (federal and the states involved) and in Canada: no source in the RAG (entry, open question 7).
9. Whether more than the Records manager's approval is needed (entry, open question 8).
10. Roles answered by The Board (10 December 2026): the Records manager and the Workplace technology administrator hold the legal-hold check in the leaver recovery journey (R-29); in the finance system the Financial controller approves and carries out a hold and a record-preservation instruction, unless Accounting may be implicated, when the Records manager places the hold (R-27). R-27 stands together with Risk & Compliance 10 and mgmt2-034: Compliance requests a hold, and on finance records the R-27 roles place it (The Board, K-11, 10 December 2026). No operation here is changed: the hold's scope stays approved by the Records manager. **Fourth open register (The Board, 11 December 2026):** R-01 names the role that judges whether Accounting may be implicated: the Compliance officer (`mgmt:role/compliance-officer`), who records the judgement in the hold request; a request from Legal or Disputes & claims first goes to the Compliance officer. C-06 settles the R-27 collision: when the Records manager places the hold, the records-to-preserve instruction goes to Records management & retention (guarantee 15).
11. **Settled (fifth open register, mgmt5-010 (a), 11 December 2026):** `propose-hold-scope` takes in which records to preserve as a second input, on `mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve`, and a confirmation comes back to Compliance as the existing notice to suspend disposal (guarantee 15). The earlier text, kept for the record: **The records-to-preserve instruction to Records management & retention** (C-06). No context-map row carries it from Compliance to this subdomain, no cross-domain contract names this subdomain as its receiver (`mgmt:catalog/contract/compliance-to-accounting-financial-reporting-records-to-preserve` names Accounting & financial reporting), and no operation here takes it in. C-06 names the subdomain only, not an operation, so none is added here.
