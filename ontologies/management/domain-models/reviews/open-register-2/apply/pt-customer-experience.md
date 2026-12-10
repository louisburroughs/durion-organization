---
id: mgmt:domain-model/review/open-register-2/apply/pt-customer-experience
status: draft
owner: Product Team (Customer Experience)
---

# Second open register: apply notes, pt-customer-experience

Items read: pt2-001, pt2-002, pt2-019 and pt2-023 (`FINAL-SET.md`, named first), and the W row pt2-061 (`register-product-team.md`, named first). Not mine to apply: pt2-020 (E), pt2-021 (P, inside pt2-030), pt2-022 and pt2-031 (settled and duplicate rows), pt2-045 (E); they stay open. No other FINAL-SET item changes a file of Customer support, Customer success & accounts, Customer feedback & discovery or Customer onboarding & education. None of the files I changed says "Governance team" or carries founder-hiring wording.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| pt2-001 | `ontologies/product-team/knowledge-catalog/contracts/customer-breach-notice-delivery.md` | Related capabilities: the row Breach notification `precedes` this capability replaced by this capability `requires` `bss:capability/breach-notification` (precondition 1); states that no `relates_to` to the domain or to Privacy & data protection is drawn. Source line added. |
| pt2-001 | `ontologies/product-team/knowledge-catalog/capabilities/customer-breach-notice-delivery.md` | Where it sits and Exceptions: the capability `requires` `bss:capability/breach-notification`, no `relates_to`; "Used by" no longer says the graph still uses Support request handling at stage 3 (the Business Support graph now uses this capability). Source line added. |
| pt2-001 | `ontologies/product-team/knowledge-catalog/contracts/support-request-handling.md` | Related capabilities: the retired edge Breach notification `precedes` Support request handling removed from the table and noted as retired; the table now shows Customer breach notice delivery `triggers` Support request handling. Open question 1 states the retirement and that stage 3 of the breach journey uses the new capability. Source line added. |
| pt2-001 | `ontologies/product-team/knowledge-catalog/capabilities/support-request-handling.md` | Intro, "Not settled" bullet and open question 1: stage 3 of the breach journey uses the new capability; the older edge from Breach notification is retired. Source line added. |
| pt2-002 | `ontologies/product-team/knowledge-catalog/contracts/support-launch-readiness-confirmation.md` | Related capabilities: the row Support service design `precedes` this capability marked decided, with the decision's note (mere order; an unagreed design gives not ready, not a failed precondition). Source line added. |
| pt2-019 | `ontologies/product-team/knowledge-catalog/contracts/customer-breach-notice-delivery.md` | New input "The customers' notice contacts" (Sales & customer contracts, contract register, read). Outputs: delivered in writing to the notice contact by the Customer success partner; the same text posted to the open support channel; the record of delivery with its fields; "Notice delivered" per customer and "A failed delivery" to Privacy & data protection (personal-data flag as Business Support's breach notification contract has it). New guarantees 6 to 9 (channel, record, retry and report of a failure, "notice delivered" for the breach record, the condition of `bss-data-management-security`); retention by the existing policy. Open questions 3 (channel and record) closed; 4 reworded (the row in is drawn, the way back is listed below); 1 and 2 kept, citing pt2-020. Source line added. |
| pt2-019 | `ontologies/product-team/knowledge-catalog/capabilities/customer-breach-notice-delivery.md` | Ends when, Exceptions (new "Settled by the second open register" list), Rules it depends on, Open questions: channel and record of delivery settled; who tells individuals and the law stay open (pt2-020). Source line added. |
| pt2-019 | `ontologies/product-team/knowledge-catalog/specifications/customer-breach-notice-delivery.feature` | Four scenarios added: "The notice goes in writing to the recorded notice contact and to the open support channel", "The record of delivery is kept per customer", "A failed delivery is retried and reported", "Notice delivered is returned for the breach record". Header: channel and record removed from "Not covered"; source added. |
| pt2-019 | `ontologies/product-team/tools/operations/customer-breach-notice-delivery.yaml` | `issue-breach-notice` (verb issue, ai-led-human-approved, approval before effect unchanged): new input of notice contacts from `pt:subdomain/sales-customer-contracts`; outputs for the posted copy, the record of delivery, "Notice delivered" and "A failed delivery" to `bss:subdomain/privacy-data-protection`; guarantees 1 to 9; still `open: true` only for the law and who tells individuals (pt2-020). `read-breach-notice-delivery`: names the record's fields, guarantees 1 and 7, now `open: false`. No error code added or removed. |
| pt2-019 | `ontologies/product-team/knowledge-catalog/contracts/support-request-handling.md`; `ontologies/product-team/knowledge-catalog/capabilities/support-request-handling.md` | The copy of the approved notice posted to the customer's open support channel is part of Customer breach notice delivery, and replies arrive here as support requests (guarantee 4 unchanged: no breach notice is given through Support request handling). Source line added. |
| pt2-023 | `ontologies/product-team/knowledge-catalog/contracts/support-service-design.md` | Input "Promised service levels" read on the row Sales & customer contracts to Customer support, kept with `pt-go-to-market`'s agreement; guarantee 7 no longer says the read is open; the error row citing `pt.undecided.promised-service-levels-to-customer-support-not-agreed` removed and the code named as retired with no replacement; Rules enforced, Links and open question 1 no longer say the agreement is not recorded. Source line added. |
| pt2-023 | `ontologies/product-team/knowledge-catalog/capabilities/support-service-design.md` | Exceptions, Rules it depends on, Contract and open question 1: "agreement not recorded" statements removed; the read is on the row. Source line added. |
| pt2-023 | `ontologies/product-team/knowledge-catalog/specifications/support-service-design.feature` | Scenario "A design is made against the promised service levels" now reads them from the contract register in Sales & customer contracts; header no longer lists the read as undecided; decision source added. |
| pt2-023 | `ontologies/product-team/tools/operations/support-service-design.yaml` | `propose-design`: the code `pt.undecided.promised-service-levels-to-customer-support-not-agreed` removed from `errors`; the input note and `when_not_to_use` cite the row and pt2-023; `open_note` no longer lists the read as open. The operation stays `open: true` for contract open questions 3, 4 and 7. |
| pt2-023 | `ontologies/product-team/knowledge-catalog/contracts/support-request-handling.md`; `ontologies/product-team/knowledge-catalog/capabilities/support-request-handling.md` | Input "The service levels promised to the customer" and the Exceptions bullet: "agreement of `pt-go-to-market` not recorded" removed; read on the row. Source line added. |
| pt2-061 | `ontologies/product-team/tools/operations/customer-breach-notice-delivery.yaml` | `realization_note` cites pt2-061; `realization` stays `not_decided` until Component sourcing writes its proposal (see Other domains' files). |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| pt2-001 | product-team | Add edge `from: pt:capability/customer-breach-notice-delivery`, `to: bss:capability/breach-notification`, `type: requires`, `props.basis: "open-register-2 pt2-001; pt:catalog/contract/customer-breach-notice-delivery, precondition 1"`. Add no `relates_to` from the capability to `pt:domain/customer-experience` or to `bss:subdomain/privacy-data-protection`. |
| pt2-001 | business-support | Remove edge `from: bss:capability/breach-notification`, `to: pt:capability/support-request-handling`, `type: precedes` (basis "stage 2 before stage 3"; Business Support graph line 26273). Board answer 4. |
| pt2-002 | product-team | Add edge `from: pt:capability/support-service-design`, `to: pt:capability/support-launch-readiness-confirmation`, `type: precedes`, `props.basis: "pt:catalog/contract/support-launch-readiness-confirmation, Related capabilities; open-register-2 pt2-002"`, `props.note: "The design is agreed before readiness is confirmed; mere order: an unagreed design gives not ready, not a failed precondition"`. |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| pt2-023 | product-team | `pt.undecided.promised-service-levels-to-customer-support-not-agreed` | Retire with no replacement by the first-register mgmt-099 rule (row kept, marked retired; `ontologies/product-team/knowledge-catalog/contracts/errors.md` line 1147). No contract or tool design uses it any longer (the only prose mention left is the retirement note in `support-service-design.md`, Error behaviour). No competency question cites it (checked). |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| pt2-019 | Product Team, Customer success & accounts (`pt:subdomain/customer-success-accounts`) | Business Support, Privacy & data protection (`bss:subdomain/privacy-data-protection`) | Widen the existing row to two-way, not a new row: Product Team map, Business Support table, "Customer success & accounts / Breach decision for customers / Into the Product Team" (line 282), and Business Support map, Product Teams table, "Privacy & data protection / The breach decision for customers, to Customer success & accounts / Out to the team" (line 204), and their `.dot` edges. Back: "notice delivered" per customer for the breach record, and a failed delivery (after the retry on the account's other recorded contact). This is the condition of `bss-data-management-security` in the consented answer. | Two-way; the existing pattern of the row, unchanged. For `context-map-cartographer`. |
| pt2-019 | Product Team, Sales & customer contracts (`pt:subdomain/sales-customer-contracts`) | Product Team, Customer success & accounts (`pt:subdomain/customer-success-accounts`) | New row in section 1: "Customers' notice contacts, read from the customer contract register, for delivering an approved breach notice", source "open register 2, pt2-019". No existing row carries it (lines 36 and 86 carry new accounts and channel-change notices). `pt-go-to-market` took part in the consent round on pt2-019 without objection. | Read, inside the Product Team between domains. For `context-map-cartographer`. |

## Domain map

None. (The Product Team domain map holds no open question on pt2-001, pt2-002, pt2-019 or pt2-023; its Decisions from review row on promised service levels, line 133, is left as it is.)

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt2-001, pt2-019 | `bss-data-management-security` | `ontologies/business-support/knowledge-catalog/contracts/breach-notification.md`; `ontologies/business-support/knowledge-catalog/capabilities/breach-notification.md` | Nothing further: both already state the `requires` edge, the retired `precedes` edge and the "notice delivered, per customer" input (checked). Listed so that it is not done twice. |
| pt2-023 | Product Team steward | `ontologies/product-team/knowledge-catalog/contracts/errors.md` (line 1147) | Mark `pt.undecided.promised-service-levels-to-customer-support-not-agreed` retired with no replacement (see Error codes needed). |
| pt2-061 | `tech-component-sourcing` | `ontologies/product-team/tools/operations/customer-breach-notice-delivery.yaml`, `support-launch-readiness-confirmation.yaml` (and, for the other owners, `sales-readiness-confirmation.yaml`, `plan-service-level-confirmation.yaml`, `imposed-change-assessment.yaml`) | Write the realization proposal for the Product Team's new tool designs (W row pt2-061). Customer Experience does not choose a realization; `realization` stays `not_decided` until then (CONF 16 to 19). |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| pt2-019 / pt2-020 | Who tells individuals under a business customer's contract, and the US federal and state (then Canadian) law that governs telling customers of a breach: evidence (E), none in the RAG; stays with `bss-data-management-security`. If the law sets a channel or timing, it overrides guarantees 6 to 8 of the delivery contract. `issue-breach-notice` stays `open: true` for it. |
| pt2-019 | No event is declared for "notice delivered" or a failed delivery: no cross-domain contract exists on the row from Privacy & data protection to Customer success & accounts, and the decision does not ask for one. |
| pt2-061 | Work for Component sourcing, not for Customer Experience: no realization is written here. |
| pt2-021, pt2-045 | Policy content (readiness criteria) and evidence (accessibility law for help content and training) stay open for their owners. |
