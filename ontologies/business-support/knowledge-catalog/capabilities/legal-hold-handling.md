---
id: bss:catalog/capability/legal-hold-handling
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/legal-hold-handling]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Records management & retention; Decisions from review, who may request a legal hold, and how far legal holds and the retention schedule reach)
  - ontologies/business-support/domain-models/context-map.md (Regulatory & compliance advisory to Records management & retention, Legal hold requests; Management Team, Records management & retention, Legal hold requests)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, the same two rows)
  - ontologies/management/domain-models/context-map.md (Tax & statutory filings to Compliance; Business Support Team, Legal hold requests)
  - ontologies/management/domain-models/journey-map.md (Recovering technology from a leaver, stage 4)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/capability/retention-schedule-management
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-048)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-059)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-034)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-01, C-06, P-28, P-29)
---

# Legal hold handling

Receives legal hold requests, sets what each hold covers across everything Durion holds, tells whoever holds the records to suspend their disposal, and lifts the hold when the matter ends.

This entry is written for one journey only: recovering technology from a leaver (`mgmt:journey/workplace-leaver-recovery`, stage 4, "Preservation of mailbox and chat under retention rules or legal hold"). There the records are the workplace mail and chat of a departing person, run in the Management Team's Workplace technology & support. The other kinds of record and the other journeys that use the capability are not covered here.

## Where it sits

Records management & retention subdomain, Data Management & Security domain, Business Support Team: "The retention schedule and legal holds reach everything Durion holds (customer data inside a product, workplace mail and chat, AI agent logs, team-kept records); whoever holds the record carries out the rule. Legal, Disputes & claims and Compliance may each request a hold" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The mailbox and chat are not held here. The graph names Workplace technology & support (Management Team) for "carrying out of a hold on the workplace mail and chat run there". Under the decision "How far do legal holds and the retention schedule reach?", Records management & retention sets what the hold covers and Workplace technology & support, which holds the records, suspends their disposal.

## Roles

- Accountable: Records manager (`bss:role/records-manager`).
- Contributing: the graph records none on the capability. The journey *Placing and lifting a legal hold* (`bss:journey/legal-hold`) names, at its stages, the Legal hold requester (`bss:role/legal-hold-requester`), the Disputes and claims coordinator and the Compliance officer (Management Team) for the request and the lifting, and the Data steward and the Regulatory advisor for setting what the hold covers.
- This journey's stage 4 names the Records manager and the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who is accountable for Company software administration at the same stage. **The Board, 10 December 2026 (R-29, mgmt3-106):** these two roles hold the legal-hold check in the leaver recovery journey.
- **Finance records (The Board, 10 December 2026, R-27, mgmt3-104):** the Financial controller (`mgmt:role/financial-controller`, Management Team) approves and carries out a legal hold and a record-preservation instruction in the finance system, unless Accounting may be implicated; then the Records manager places the hold. Confirmed with the requests rule by The Board (K-11, 10 December 2026): Compliance requests a hold, and on finance records these R-27 roles place it; see Open question 12. **Fourth open register (The Board, 11 December 2026):** the Compliance officer (`mgmt:role/compliance-officer`) judges whether Accounting may be implicated and records the judgement in the hold request; a request from Legal or Disputes & claims first goes to the Compliance officer; if implication cannot be ruled out, the Records manager places the hold, otherwise the Financial controller (R-01). When the Records manager places it, the instruction naming which records to preserve goes to Records management & retention, not Accounting & financial reporting (C-06; contract guarantee 15). **Fifth open register (11 December 2026, mgmt5-010 (a)):** `propose-hold-scope` takes that instruction in as a second input, on `mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve`, and a confirmation goes back to Compliance as the notice to suspend disposal; where Accounting may be implicated, nothing about the hold goes to Accounting (mgmt5-012).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: AI can map a hold's scope and notify holders, but a role approves scope and release; suspending disposal is then rule-driven.

## Starts when

In general: Legal, Disputes & claims or Compliance requests a hold ([Who may request a legal hold](../policies/who-may-request-a-legal-hold.md)).

Open for this journey. The journey's trigger is the offboarding of a person, which is not a hold request. Nothing says whether stage 4 only finds out whether a hold already placed covers the leaver's mailbox and chat, or whether a departure can itself lead to a hold being asked for (Open question 1).

## Ends when

A hold ends when the matter has ended and the Records manager has approved its release; the holders are told and the records return to the retention schedule. For this journey: Workplace technology & support knows whether a hold covers the leaver's mailbox and chat, and where one does, disposal of them is suspended there until the hold is lifted.

## Exceptions

Settled by a recorded decision, a context map or a catalog rule:

- A hold is requested only by Business Support's Legal domain, Disputes & claims or Compliance; Tax & statutory filings goes through Compliance ([policy](../policies/who-may-request-a-legal-hold.md)).
- No hold is placed, and none is lifted, until the Records manager has approved what it covers or its release (graph mode reason, candidate).
- A hold is carried out by whoever holds the records. This capability preserves, keeps and disposes of no mailbox and no chat ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- A hold reaches everything Durion holds, so workplace mail and chat are within reach of any hold (same policy).
- A hold is a requested suspension of disposal (glossary, "Legal hold"). Where no hold covers the records, the retention schedule alone applies ([Retention schedule management](retention-schedule-management.md)). The schedule lifts no hold.
- A hold is lifted "when the matter ends" (graph description). Nothing in the sources lets a person's departure, or the closing of an account, lift one.
- **Only the requester that placed a hold may ask to lift it** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 13): Legal through Legal hold requests (`bss:capability/legal-hold-requests`), Disputes & claims and Compliance through their own Management capabilities. A request to lift from anyone else is refused. Carried through by open register bss-048 (9 December 2026).
- **An urgent hold may be requested without the outside legal service's view and confirmed after** (Data Management & Security 13). Such a request is received and handled like any other; the Records manager still approves what it covers.
- **Every holder is told** (Data Management & Security 14): legal hold handling notifies every holder of records a hold covers, and each disposal checks for holds again when it takes effect. Wiping workplace equipment is disposal of copies, started by the retirement schedule once the records are preserved; product records held in production, including backups, are disposed of by `pt:capability/backup-and-restore-operation` (DevOps) to the retention schedule and after a fresh check for legal holds (open register bss-039; a closed customer's data stays in `pt:capability/customer-environment-closure`). **Holders notified** (open register bss-059, decided 9 December 2026): the hold-notice routing carries a list of holders per team, not one link per record. Product Team: DevOps and Product design & UX (SRE's sandboxes need no row). Management Team: Workplace technology & support, Procurement, and Corporate records keeping (`mgmt:capability/corporate-records-keeping`, in Governance) for the records it keeps (register of directors and officers, board minutes and resolutions, shareholder register, official mail), confirmed by Governance (open register-2 mgmt2-027, decided 10 December 2026); Human Resources holders await `mgmt-human-resources`. In the outside fraud investigation, Compliance holds the hold notice and Accounting & financial reporting is told only what to preserve, since someone there may be implicated (The Board, 10 December 2026, point 5; open question 11). Technical Team: Tools-development sandboxes and Automation & agent tooling. A new holder is a list change, not a new link.
- **An outside fraud investigation starts with a hold** (open register-2 mgmt2-034, decided 10 December 2026): when the outside investigation of suspected financial fraud starts, Compliance requests a legal hold directly from this capability, at stage 3 of `mgmt:journey/suspected-financial-fraud`, before the investigator is instructed; `mgmt:capability/controller-fraud-outside-investigation` `requires` this capability and has no preservation rule of its own. For the hold's duration, Accounting & financial reporting withdraws the implicated person's ability to change or dispose of the records, through Identity & access management. That the investigator works from copies in a restricted repository is a **Proposal** of Data Management & Security, not adopted.
- **On a departure the hold check clears first** (Management steward survey, Shared Operations 14): no account is closed, licence released or device wiped until the check clears; the answer goes to Workplace technology & support. For a device not returned, a remote lock may follow at once and a remote wipe only after the check clears, and Employment & separation decides what else follows (The Board, 10 December 2026, C-20).
- **Before a product's switch-off, held data is preserved first** (Product Team steward survey, Product Development 12): the Product Team is told of any hold on data in the product.

Not settled; each is an open question:

- What stage 4 uses the capability for (above).
- How a holder confirms that it has suspended disposal (gap recorded in `bss:journey/legal-hold`, stage 4).
- How a hold already placed is extended to new holders or kinds of record (gap recorded in `bss:journey/legal-hold`, stage 5).
- What the law requires to be preserved and from when: no source is in the RAG.

## Rules it depends on

- [Who may request a legal hold](../policies/who-may-request-a-legal-hold.md) (Business Support Team, draft; written with this entry from the domain maps' Decisions from review).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): what a hold covers can name the people whose records are held, which is personal data.

## Used by

- `mgmt:journey/workplace-leaver-recovery`, stage 4, "Preservation of mailbox and chat under retention rules or legal hold", beside Company software administration (`mgmt:capability/company-software-administration`, Management Team) and Retention schedule management (`bss:capability/retention-schedule-management`).
- Also, per the graphs and not covered by this entry: `bss:journey/legal-hold` (the capability's own lifecycle), and the other journeys in the four teams' graphs that use it.

## Specification

[`../specifications/legal-hold-handling.feature`](../specifications/legal-hold-handling.feature)

## Contract

[`../contracts/legal-hold-handling.md`](../contracts/legal-hold-handling.md) (draft)

## Open questions

1. **What stage 4 uses this capability for.** Finding out whether a hold already placed covers the leaver's mailbox and chat (a look-up), or also placing a new hold because of the departure (which needs a request from Legal, Disputes & claims or Compliance, and the Records manager's approval). The first never makes the stage wait on an approval; the second does. Not recorded.
2. **The row to Workplace technology & support is drawn** (corrected in the third open register, 10 December 2026, bss3-016): the Business Support context map carries "Notice to suspend disposal and the hold check at disposal, including the legal hold check cleared for a leaver, to Workplace technology & support, to Procurement and to Governance for the corporate records it keeps" (one list of holders per team; open register 2, mgmt2-027). Still open: no cross-domain contract is written for it, and no confirmation back from the holder is carried (open question 3). Writing the contract needs agreement from `mgmt-shared-operations`.
3. **How a holder confirms it has suspended disposal** is not described (`bss:journey/legal-hold`, stage 4 gap), so Records management & retention cannot state that a hold is in effect, only that the holder was told.
4. **How the closing of the leaver's accounts and the release of licences (stages 2 and 6) are kept from destroying a mailbox or chat a hold covers.** Decided (Data Management & Security 14; Shared Operations 14): each disposal checks for holds again when it takes effect, equipment is wiped only once the records are preserved, and no account is closed or licence released until the hold check clears. Conflict 25 (confirmed 9 December 2026): revocation comes first and is not a disposal; every disposal stage (account closure, licence release, device wipe) re-checks holds when it takes effect; no disposal comes before the hold check or before the records are preserved; the middle stages run in order A, preservation then hold check. The stage order itself is the cartographer's and Management's to carry. Needs agreement from `mgmt-shared-operations`.
5. **Who may ask for a hold to be lifted.** Decided (Data Management & Security 13): only the requester that placed it.
6. **What a hold request and a hold's scope contain.** A scope can name the people whose records are covered. That is personal data held in Records management & retention; what is recorded, who may read it, and whether the person is told are not recorded. Privacy & data protection has published no requirement for it.
7. **What the law requires.** When a duty to preserve records arises, what it covers and what follows a failure are not in the RAG, for the US (federal or any state) or for Canada. No legal rule is stated here.
8. **Whether more than the Records manager's approval is needed** to place or lift a hold (for example the requester's confirmation of the scope) is not recorded.
9. **What the leaver's mailbox and chat are kept under when no hold applies**: no retention period is written (Retention schedule management, open question 2).
10. **Upkeep while a matter runs**: adding new holders or kinds of record has no described step (`bss:journey/legal-hold`, stage 5 gap).
11. **Whether Accounting & financial reporting is a hold-notice holder** (Management Team). Decided (The Board, 10 December 2026, point 5; mgmt2-034): in the outside fraud investigation Compliance holds the hold notice; Accounting & financial reporting is told only what to preserve, since someone there may be implicated. Settled in the second confirmation cycle (10 December 2026, Q-028): the notice goes to Compliance on the row Records management & retention to Compliance, and Compliance, not Records management & retention, tells Accounting & financial reporting which records to preserve, on its own row (never the hold notice); a disposal there still checks for holds when it takes effect. Who carries out the preservation is answered by R-27 (below).
12. **R-27 against the recorded rules. Settled (The Board, K-11, 10 December 2026): both stand together.** Compliance requests a hold; on finance records the R-27 roles place it. R-27 has the Financial controller approve and carry out a hold in the finance system, and the Records manager place the hold where Accounting may be implicated. Three recorded points read differently: (a) holds are requested by Legal, Disputes & claims or Compliance, and the Records manager approves what a hold covers ([policy](../policies/who-may-request-a-legal-hold.md); Risk & Compliance 10; mgmt2-034), so a Financial controller "approving" a hold would be a second approval this entry does not have; (b) whoever holds the records carries the hold out ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)), so the Records manager placing the hold in a Management system is a carry-out by a Business Support role; (c) in the outside fraud investigation Compliance holds the notice and Accounting is told only what to preserve (The Board's point 5; Q-028). Applied as given in Roles; this entry reads R-27 as the holder-side approval of the preservation instruction, not of the hold's scope.
