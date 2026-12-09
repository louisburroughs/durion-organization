---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/bss-legal
status: draft
owner: bss-legal (conflicts 10 to 13; carried from OUTCOME.md, nothing invented)
---

# Apply: Legal (Business Support), conflicts 10 to 13

All paths are under `ontologies/business-support/knowledge-catalog/`. Each changed entry has `OUTCOME.md (conflict <n>)` added to its `sources`. `status: draft` kept. No shell: no check was run.

## Changed

| # | File | Change |
|---|---|---|
| 10 | `capabilities/signature-routing.md` | Product Team's Contract signature routing and Outside service contracting `require` the one check and keep none; the signer within the limit is a Contract support role on Governance's list (The Board, 9 Dec 2026); Sales & customer contracts receives the signed result; open question 2 reworded |
| 10 | `specifications/signature-routing.feature` | Product Team keeps request, customer relationship and above-limit hand-over; new scenario "Sales receives the signed result of a contract signed within the limit" |
| 10 | `contracts/signature-routing.md` | New guarantee 12 (signer and Sales receives result); related-edges note names both Product Team capabilities as `requires` |
| 11 | `capabilities/ip-recording.md` | Open question 1 states conflict 11: Product portfolio management owns the IP and approves; one record kept in Intellectual property support for it; no second register |
| 11 | `contracts/ip-recording.md` | Open question 1 likewise |
| 11 | `capabilities/ip-assignment-preparation.md` | Open question 5 closed: the one record is in `bss:capability/ip-recording`; `mgmt.undecided.ip-record-holder` retired |
| 11 | `contracts/ip-assignment-preparation.md` | Error row for `mgmt.undecided.ip-record-holder` marked settled; the caller reads the one record |
| 12 | `capabilities/signature-routing.md` | Supplier risk is one more required result for vendor contracts, checked only for being on record, never judged; scope and producer left open |
| 12 | `specifications/signature-routing.feature` | New scenario "Supplier risk is checked only for being on record" |
| 12 | `contracts/signature-routing.md` | Guarantee 11 reworded; open question 10 partly closed |
| 13 | `capabilities/legal-awareness-training.md` | Compliance declares a change from a legal obligation; Shared services management publishes, tracks and takes later-date requests; open question 1 closed |
| 13 | `specifications/legal-awareness-training.feature` | Scenario "A notice of a change in the law declares no mandatory change" states the declare and publish split; undecided note removed |
| 13 | `contracts/legal-awareness-training.md` | Guarantee 5 and open question 1 reworded |
| 13 | `capabilities/legal-obligation-tracking.md` | Register note: Compliance declares, Shared services management publishes |
| 13 | `contracts/legal-obligation-tracking.md` | Guarantee 4 likewise |

## Graph changes needed

| # | Change (exact ids) |
|---|---|
| 10 | Add edge `pt:capability/contract-signature-routing` `requires` `bss:capability/signature-routing`; remove any limit check of its own from that node's description |
| 10 | Add edge `pt:capability/outside-service-contracting` `requires` `bss:capability/signature-routing` |
| 10 | Add edge `bss:capability/signature-routing` `requires` `mgmt:capability/signing-authority-register` |

## Error codes needed

| # | Change |
|---|---|
| 11 | Retire `mgmt.undecided.ip-record-holder` (Management vocabulary; still cited by `contracts/ip-assignment-preparation.md` and `tools/operations/ip-assignment-preparation.yaml`, which Legal did not edit) |
| 13 | `bss.undecided.legal-change-to-mandatory-change` is settled by conflict 13; retire or reword in `errors.md` |
| 13 | `bss.not-permitted.mandatory-change-declared-in-shared-services-management`: reword to "declared by Compliance, published by Shared services management" |

## Context-map links implied

| # | Link |
|---|---|
| 10 | Product Team (Sales & customer contracts; Purchasing & outside services) to Contract support: a call for the one delegated-limit check (both teams' maps) |
| 10 | Contract support to Sales & customer contracts: the signed result within the limit. Whether the Product Team's own Governance row for contracts above the limit stays: for the maps |
| 11 | Intellectual property support to Product portfolio management: the one IP record (read), beside "IP assignments for approval" (both teams' maps) |
| 13 | Compliance to Shared services management: the declared mandatory change for publishing (Management map; Legal has no link of its own) |

## Domain map

| # | Change |
|---|---|
| 13 | Business Support domain-map decision Legal 14: add that Shared services management publishes, tracks and takes later-date requests (answer B) |

## Other domains' files

| # | File and agent | Change |
|---|---|---|
| 10 | Management policy `contracts-above-delegated-limits-signed-in-governance` (`mgmt-strategy-governance`) | "A team signs within its limit" states an old position; within the limit a Contract support role on Governance's list signs |
| 10 | `pt:capability/contract-signature-routing`, `pt:capability/outside-service-contracting` entries, specifications, contracts (`pt-go-to-market`, `pt-finance`) | Call the one check; keep none; signed result received by Sales |
| 11 | `mgmt:capability/ip-ownership-and-assignment-approval`, Strategy & Governance 13 wording and note, Corporate secretary's "Record of executed IP assignments" (`mgmt-strategy-governance`) | "Keeps the IP register" reads "owns the IP and reads the one record"; retire `mgmt.undecided.ip-record-holder` |
| 12 | `mgmt-risk-compliance`, `bss-procurement-advisory` | Own whether supplier risk covers team vendors and who produces the result |
| 13 | Management policy `mandatory-cross-team-change-declared-in-shared-services-management` (`mgmt-shared-operations`, `mgmt-risk-compliance`) | Compliance declares a legal change; Shared services management publishes, tracks, takes later-date requests |
| 13 | `mgmt:capability/mandatory-cross-team-change-coordination`, `pt:capability/mandatory-change-planning` | Planning starts from the publication by Shared services management |

## Open points

| # | Point |
|---|---|
| 10 | Whether a signing capability exists at all is Governance's call; which candidate role it is (the Delegated contract signatory) is a role question. Limit values and what "value and type" mean stay open |
| 12 | Whether supplier risk covers team vendors, and who produces the result (stays open in OUTCOME.md) |
| 13 | Who tracks delivery to a date: not Legal's (stood aside); decided as Shared services management |
| 10-13 | `tools/operations/signature-routing.yaml`, `ip-recording.yaml`, `ip-assignment-preparation.yaml` were not edited; no operation changes follow (no signing operation exists; a read operation for the IP record by Product portfolio management waits on the context-map row) |
