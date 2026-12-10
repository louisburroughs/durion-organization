---
id: mgmt:domain-model/review/open-register-2/apply/bss-data-management-security
status: draft
owner: Management Team (Governance)
---

# Apply notes: bss-data-management-security

Items carried: bss2-011, bss2-014, bss2-060, tech2-063 (named first); pt2-001, pt2-019, mgmt2-027, mgmt2-034, tech2-052 (change files this domain owns); W rows bss2-003 and bss2-017 (named first). Checked and needing no change in this domain's files: pt2-047 (no Data Management & Security file says `backup-and-restore-operation` disposes of agent logs), mgmt2-014 and mgmt2-064 (the files are Management's). Nothing invented; the restricted-repository addition of mgmt2-034 stays a **Proposal**, not adopted.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss2-011 | `ontologies/business-support/tools/operations/data-catalog-maintenance.yaml` | New command `bss:operation/data-catalog-maintenance/approve-catalog-change` (operation `mode: ai-led-human-approved`, `ai_agent: none`, caller and `approver_role` `bss:role/data-steward`, `approval.required: true`, `moment: before_effect`, guarantees 7 and 8, errors `bss.not-ready.data-catalog-change-not-approved`, `bss.not-found.data-asset-not-in-catalog`), only for a change that settles a disagreement between two records or changes an asset's owner, classification or meaning. `record-catalog-entry` `open_note` rewritten to cite the decision (the old "not shown as an operation here" sentence removed); open question on secondary modes updated |
| bss2-011 | `ontologies/business-support/knowledge-catalog/contracts/data-catalog-maintenance.md` | Guarantee 8 names the `ai-led-human-approved` secondary mode and the approve operation; error row for `bss.not-ready.data-catalog-change-not-approved` widened to owner, classification or meaning; Rules enforced names the secondary mode; open question 8 closed by the decision; source line added |
| bss2-011 | `ontologies/business-support/knowledge-catalog/capabilities/data-catalog-maintenance.md` | "How it is done" and Exceptions state the secondary mode and the approve operation held by the Data steward role; source line added |
| tech2-052 | `ontologies/business-support/knowledge-catalog/contracts/data-catalog-maintenance.md` | Open question 5 closed (fields that cross; comparison fields; no storage format set by the contracts; Data steward's scope is guarantee 8; the cross-domain contract is the Technical Team's); open question 2 notes the exchange sets no storage format, the catalog's own format stays open (`bss.undecided.data-catalog-format` stays cited by this capability contract only); source line added |
| tech2-052 | `ontologies/business-support/knowledge-catalog/capabilities/data-catalog-maintenance.md` | Open question 6 closed with the same fields; source line added |
| tech2-063 | `ontologies/business-support/knowledge-catalog/capabilities/vulnerability-tracking.md` | "Ends when" and Exceptions: an exploited vulnerability hands to `bss:journey/security-incident-response` (a `hands_to`, not a branch); source line added |
| tech2-063 | `ontologies/business-support/knowledge-catalog/contracts/vulnerability-tracking.md` | Guarantee 4 states the `hands_to` into `bss:journey/security-incident-response`, not a branch; source line added |
| pt2-001 | `ontologies/business-support/knowledge-catalog/contracts/breach-notification.md` | Related capabilities: row `pt:capability/customer-breach-notice-delivery` `requires` Breach notification, replacing the retired edge Breach notification `precedes` `pt:capability/support-request-handling`; source line added |
| pt2-001 | `ontologies/business-support/knowledge-catalog/capabilities/breach-notification.md` | Exceptions: the delivery capability `requires` this one; the older `precedes` edge retired; source line added |
| pt2-019 | `ontologies/business-support/knowledge-catalog/contracts/breach-notification.md` | New input "Notice delivered, per customer" from Customer success & accounts (`pt:capability/customer-breach-notice-delivery`); new guarantee 12 (the breach record shows each customer's notice delivered or failed; who tells individuals stays open); source line added |
| pt2-019 | `ontologies/business-support/knowledge-catalog/specifications/breach-notification.feature` | New scenario "The breach record shows each customer's notice delivered or failed"; source added to the header |
| pt2-019 | `ontologies/business-support/knowledge-catalog/capabilities/breach-notification.md` | Exceptions: channel, record of delivery kept in Customer success & accounts, retry and failure report, and the "notice delivered" return for the breach record; who tells individuals left open |
| pt2-019 | `ontologies/business-support/tools/operations/breach-notification.yaml` | New command `bss:operation/breach-notification/record-notice-delivery` (input from `pt:subdomain/customer-success-accounts`, output to `bss:subdomain/privacy-data-protection`, preconditions 3 and 5, guarantee 12, error `bss.not-found.no-notification-decision-recorded`, caller `bss:role/privacy-officer`, `ai_agent: with_person`, open); header comment updated (delivery to customers is the Product Team's) |
| mgmt2-027 | `ontologies/business-support/knowledge-catalog/capabilities/legal-hold-handling.md` | Holder list: Corporate records keeping (`mgmt:capability/corporate-records-keeping`, Governance) is a Management holder for the records it keeps, confirmed by Governance (the "only if Governance confirms" condition removed); source line added |
| mgmt2-034 | `ontologies/business-support/knowledge-catalog/capabilities/legal-hold-handling.md` | Exceptions: Compliance requests a hold directly when the outside fraud investigation starts (stage 3 of `mgmt:journey/suspected-financial-fraud`, before the investigator is instructed); `controller-fraud-outside-investigation` `requires` this capability; Accounting & financial reporting withdraws the implicated person's ability to change or dispose of the records through Identity & access management; the restricted-repository addition marked a Proposal, not adopted. New open question 11 (Accounting & financial reporting as a holder, not decided); source line added |
| bss2-014 | `ontologies/business-support/knowledge-catalog/capabilities/retention-schedule-management.md` | Restricted stores: two Product Team stores, each with one named holder (restricted research store in Knowledge acquisition & practitioner research; product research repository in Product design & UX), each named once in `pt:capability/research-privacy-safeguards`; source line added |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| bss2-011 | business-support | `bss:capability/data-catalog-maintenance`: `props.mode_secondary` from `[deterministic]` to `[deterministic, ai-led-human-approved]`; `props.mode` stays `ai-autonomous` |
| tech2-063 | business-support | `bss:journey/vulnerability-remediation`, stage 5 ("Confirmation of closure or handling as an incident"): `gap` becomes "If the vulnerability has been exploited, the journey hands to `bss:journey/security-incident-response`." Keep `props.hands_to: ["Responding to a security incident (this domain), if exploited"]`; add no `props.branches` entry |
| pt2-001 | business-support | Remove (retire) the edge `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling` (Board answer 4) |
| pt2-001 | product-team | Add `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification`, `props.basis` "open-register-2 pt2-001; pt:catalog/contract/customer-breach-notice-delivery, precondition 1" (the Product Team steward's; listed so it is not missed). No `relates_to` to the Customer Experience domain or to `bss:subdomain/privacy-data-protection` |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| bss2-017 | Business Support | `bss.undecided.breach-notice-approval-and-delivery` | Retire by the first-register mgmt-099 rule: no catalog contract or tool design cites it (searched `knowledge-catalog/` and `tools/` of all four teams; only its `errors.md` row remains). Keep the row, marked retired, deciding record Business Support `decisions-steward-survey.md` Data Management & Security 7 (notices are decided and approved in Privacy & data protection) and open register-2 bss2-017; replacement: none as a code for the settled question; an unapproved notice is `bss.not-ready.breach-notice-not-approved`. Flag for retest any competency question that cites it |
| bss2-011 | Business Support | `bss.not-ready.data-catalog-change-not-approved` | Reword the meaning: "A catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning, is to stand without the Data steward's approval." Now also raised by `approve-catalog-change` (source: open register bss-078; open register-2 bss2-011) |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| pt2-019 | Business Support, Privacy & data protection | Product Team, Customer success & accounts | Widen the existing row "The breach decision for customers, to Customer success & accounts" (Business Support context map, Product Teams table, "Out to the team") to two-way: "...; 'notice delivered', or a failed delivery, per customer back for the breach record". Same change on the Product Team side; both `.dot` files | as the existing row (customer-supplier, Product Team as customer) |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| bss2-003 | Business Support | The last Decisions-from-review row ("knock-on effects not yet carried through") is out of date: the knock-on was carried through (survey-knock-on README). The register gives this edit to the main session, not to the apply or a steward (Decisions rows are not edited by the apply) |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss2-060 | `bss-team-management` | `ontologies/business-support/knowledge-catalog/capabilities/work-to-commitment-matching.md` (open question 1), `contracts/work-to-commitment-matching.md` (open question 1), `contracts/tmlu-record-keeping.md` (open question 8 as needed), `tools/operations/tmlu-record-keeping.yaml` (`read-commitment-facts` `open_note`) | Replace "agreement not recorded" with: Data Management & Security agrees (open register-2 bss2-060, 10 December 2026): an AI agent proposing matches reads only commitment facts (capacity and availability) through `read-commitment-facts`, never TMLU content, under an access grant limited to that one operation and recorded in Identity & access management |
| mgmt2-064 | `mgmt-team-management` | `ontologies/management/knowledge-catalog/contracts/member-tmlu-record-keeping.md` and its tool design | The access grant for an AI agent lists exactly the agreed facts (that a TMLU exists, its status and dates, whether closed, retention status, any legal hold, commitment facts) and no others; recorded in Identity & access management |
| pt2-001 | `pt-customer-experience` | `ontologies/product-team/knowledge-catalog/contracts/customer-breach-notice-delivery.md` | Related capabilities row from `precedes` to `requires` `bss:capability/breach-notification` |
| pt2-019 | `pt-customer-experience` | `customer-breach-notice-delivery` entry, contract, specification and tool design (Product Team) | Option B as worded, with the condition: returns "notice delivered" for each customer to Privacy & data protection for the breach record (consumed by `bss:operation/breach-notification/record-notice-delivery`) |
| bss2-014 | `pt-product-development`, `pt-product-ontology` | `pt:capability/research-privacy-safeguards` entry and contract; Product Team glossary "Product research repository" | Name each of the two stores once with its holder; drop the sentence that the restricted store's identity with the repository stays open; close contract open question 7 |
| tech2-052 | `tech-knowledge-engineering` | `ontologies/technical/knowledge-catalog/contracts/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md`, `registry-and-data-catalog-alignment` (entry, contract, tool design) | Business Support side is written (fields listed in the Business Support data-catalog contract, open question 5); stop citing `bss.undecided.data-catalog-format` there; reword precondition 3 |
| mgmt2-034 | `mgmt-risk-compliance`, `mgmt-finance-investor-relations` | `controller-fraud-outside-investigation` (Management) | Edge `requires` `bss:capability/legal-hold-handling` and precondition "a legal hold covering the records has been requested" (`mgmt-risk-compliance`); withdrawal, for the hold's duration, of the implicated person's ability to change or dispose of records through Identity & access management (`mgmt-finance-investor-relations`) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| mgmt2-034 | Whether Accounting & financial reporting is a hold-notice holder is not decided (FINAL-SET "Still open", Q); recorded as open question 11 of `legal-hold-handling`. Would change a specification's outcome (whether the hold reaches the finance records through a named holder) |
| mgmt2-034 | The restricted-repository addition (investigator works from copies in `bss:capability/restricted-repository-management`, access through Identity & access management) is a **Proposal** for the steward to adopt or drop; not written into any contract or tool design |
| pt2-019 | Who tells individuals under a business customer's contract waits on the law (pt2-020, E); left open in the breach-notification entry and contract |
| bss2-011, pt2-019 | Two new operations need their permissions, access capabilities and lexicon entries: run `python3 scripts/generate_tools.py` (no shell here). The checks were not run |
| bss2-060 | No Data Management & Security file needed a change; the agreement is carried in `bss-team-management`'s files (above) |
| pt2-047, mgmt2-014 | Checked: no file of this domain states the old position; nothing changed |
