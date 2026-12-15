---
id: bss:catalog/capability/records-disposal
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/records-disposal]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, bss:catalog/policy/who-may-request-a-legal-hold, bss:catalog/capability/retention-schedule-management, bss:catalog/capability/legal-hold-handling, bss:catalog/capability/non-hire-record-disposal, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12)", "ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-53)"]
---

# Records disposal

Sets how records are disposed of at the end of their retention period in a controlled, evidenced way, and disposes of the records it holds itself, while whoever holds any other record carries out its disposal.

This entry is written for the journey *Introducing, running and retiring an internal system* (`mgmt:journey/internal-system-lifecycle`, stage 6). What the capability does in the other journeys that use it is covered only as far as the graph's description and the journey maps reach.

## Where it sits

Records management & retention, in the Data Management & Security domain of the Business Support Team: "Retention rules and restricted repositories for company records. The retention schedule and legal holds reach everything Durion holds ...; whoever holds the record carries out the rule" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The periods come from [Retention schedule management](retention-schedule-management.md) and the holds from [Legal hold handling](legal-hold-handling.md), in the same subdomain. Towards other teams the only row for this subdomain's rules is to Product Teams, "Data rules for customer off-boarding (what is returned, kept or deleted)"; no row carries how records are to be disposed of, or evidence of disposal, to or from the Management Team or the Technical Team (open question 1).

## Roles

- Accountable: Records manager (`bss:role/records-manager`). This is the role the journey names at stage 6.
- Contributing: Privacy officer (`bss:role/privacy-officer`), "privacy requirements for deletion of personal data".
- Beside it at stage 6: the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who retires the system, and the Corporate buyer (Management Team), who ends the licence.
- The holder of the records in the system being retired is not named as a role. The journey's outcome names the system's "owners holding configuration and data" (open question 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, with an AI-led, human-approved secondary mode; **in-house**. "Disposal at period end runs by rule with logged evidence and hold checks; a role approves the disposal method and exceptions."

## Starts when

- "Records reach the end of their retention period" (`bss:journey/retention-and-disposal-cycle`, trigger; stage 3, "Identification of records due for disposal").
- In `mgmt:journey/internal-system-lifecycle`, stage 6 ("Retirement and data disposition"): an internal system is to be retired and what happens to the records in it (kept, moved or disposed of) is to be settled "under the retention rules" (journey outcome).

## Ends when

- Records past their published period, and under no legal hold, have been disposed of by whoever holds them, with evidence (`bss:journey/retention-and-disposal-cycle`, outcome: "records past their period are disposed of by their holders with evidence, except those under hold").
- In the internal-system journey: the system "is retired with data kept or disposed of under the retention rules". Records whose period has not passed, or that a hold covers, are kept; where they are kept once the system is gone is not recorded (open question 3).

## Exceptions

Settled by a recorded source:

- **The holder disposes.** Records management & retention sets how; whoever holds a record carries its disposal out, and Records management & retention disposes only of records it holds itself ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md); graph description).
- **A legal hold suspends disposal.** Holds reach everything Durion holds (same policy; domain map, Decisions from review, "How far do legal holds and the retention schedule reach?").
- **Nothing is disposed of before its published period has passed, and nothing on an assumed period** (Retention schedule management: a published period applies to every record of its kind; where none is published, "dispose of nothing on an assumed period").
- **Disposal is evidenced** (graph description: "in a controlled, evidenced way").
- **The disposal method is approved by a role before it is used** (graph, mode reason; candidate).
- **Each disposal checks for holds again when it takes effect** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 14). Legal hold handling notifies every holder; a check made when the disposal was planned is not enough.
- **Wiping workplace equipment is disposal of copies**, started by the retirement schedule once the records are preserved (Data Management & Security 14; needs agreement from `mgmt-shared-operations`).
- **Records inside a product are disposed of by a named Product Team capability** (Data Management & Security 14). Named (open register bss-039, decided 9 December 2026): `pt:capability/backup-and-restore-operation` (DevOps) disposes of product records held in production, including backups, to the retention schedule and after a fresh check for legal holds, and reports the disposal back to this capability; disposal of a closed customer's data stays in `pt:capability/customer-environment-closure`. The roles are: disposal of product-held records names the Product engineer role beside the Site reliability engineer role, and before a product's switch-off data under legal hold is preserved first (Product Team steward survey, Product Development 12).
- **Applicant records are disposed of by their holder, Candidate screening support**, through Non-hire record disposal, under Records management & retention's rules (Business Support steward survey, People Enablement 2).
- **Records still to be kept from a retired tools-development sandbox** move to a Technical Team record store under Records management & retention's rules (Technical steward survey, Experimentation & Innovation 1). The store sits in Tools-development sandboxes (`tech:subdomain/tools-development-sandboxes`), under the retention schedule and, where personal data is in it, as a restricted store with a named holder (open register tech-047, decided 9 December 2026).

- **How product records are disposed of, and how that is proved** (The Board, 10 December 2026, P-53, pt3-058; policy content, `status: draft`; needs evidence in part, below): deletion from production with backups expiring normally (key destruction where allowed); vendors delete and confirm in writing; a content-free disposal record (class, store, date, method, hold check, role). Periods follow the schedule. Asked as the Product Team's question; it is the disposal method this capability sets for records held inside a product. Where the Product Team states it (fourth open register, pt4-059 option A, 11 December 2026): once, as a guarantee of `pt:capability/backup-and-restore-operation`; `pt:capability/customer-environment-closure` cites it and keeps its own confirmation (production deletion done, backup expiry date). The disposal record's "hold check" is the check against the legal holds placed through Records management & retention. The same method applies to an unaccepted customer environment after a failed or declined migration (P-18, 11 December 2026; see Retention schedule management). Evidence: no US federal rule was found that requires backups to be purged early or a disposal certificate; for consumer-report data, federal law asks for reasonable disposal measures and checks on a disposal vendor (`pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, finding 2). Still needs evidence: state disposal laws, Canada, and NIST SP 800-88 (the federal guide to wiping storage media), which bears on proof and is not yet read.

Not settled; each is an open question:

- What the disposal method is for records held outside a product (open question 4); for product records see P-53 above.
- Whether the content-free disposal record (P-53) is checked once it reaches Records management & retention (gap in `bss:journey/retention-and-disposal-cycle`, stage 6).
- What counts as an exception a role approves (open question 5).
- Periods are set for some kinds of record (Retention schedule management, Exceptions; [AI agent log retention](../policies/ai-agent-log-retention.md)); for every other kind no period is set, and nothing of that kind is disposed of by rule.

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the holder carries the rule out; a hold suspends disposal.
- [Who may request a legal hold](../policies/who-may-request-a-legal-hold.md) (Business Support Team, draft): where the holds this capability checks come from.
- [Privacy requirements are published once, for every team, with help to meet them](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the source of the requirements for deleting personal data, which the Privacy officer contributes. None of its points covers deleting personal data at period end.
- [Employment and payroll records an employer must keep](../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md) (Management Team, draft, external constraint; US federal and Canada federal only): minimum periods the schedule respects for the records of an HR/payroll system. This capability applies the published period; it sets none.

## Used by

- `mgmt:journey/internal-system-lifecycle`, stage 6, "Retirement and data disposition"
- `bss:journey/retention-and-disposal-cycle`, stages 3, 5 and 6
- `bss:journey/privacy-request-handling`, stage 5
- `bss:journey/subscription-end-data-disposition`, stage 6
- `bss:journey/business-data-asset-onboarding`, stage 7
- `bss:journey/restricted-record-custody`, stage 4
- `bss:journey/legal-hold-lifecycle`, stage 3
- `bss:journey/applicant-record-lifecycle`, stage 6
- `bss:journey/recruiting-partner-exit`, stage 3
- `bss:journey/departing-team-service-closure`, stage 3
- `bss:journey/team-records-retention-and-hold`, stage 3
- Other teams' journeys that use it are listed in their journey maps; only the internal-system journey was read for this entry.

## Specification

[`../specifications/records-disposal.feature`](../specifications/records-disposal.feature)

## Contract

[`../contracts/records-disposal.md`](../contracts/records-disposal.md) (draft). No cross-domain contract was written: no context-map row carries the disposal method or evidence of disposal to or from the holder of an internal system's records.

## Evidence

The Management RAG's research notes behind [Employment and payroll records an employer must keep](../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md) cover minimum retention for those records at US federal and Canadian federal level only. Nothing in the RAG covers how records must be destroyed, or deletion of personal data, in any jurisdiction. This entry states no law on disposal. US state and Canadian provincial rules, and rules for financial and tax records held in a finance system, are listed as evidence needed.

## Open questions

1. **No context-map row carries the disposal method, the list of records due, or evidence of disposal** between Records management & retention and the Management Team or the Technical Team (the retention policy's open questions 2 and 3 record the same for the schedule). In the internal-system journey they move by no agreed message. Needs agreement from `mgmt-shared-operations`.
2. **Who holds the records in an internal system being retired**: the function that owns the system's data (HR/payroll, finance) or Workplace technology & support, which administers the platform. The holder carries the disposal out, so the answer decides which capability disposes. Workplace mail and chat disposal has the same gap (`bss:journey/retention-and-disposal-cycle`, stage 5).
3. **Where records that must still be kept go when their system is retired**, and who holds them afterwards. The journey says "data kept or disposed of" and names no capability for the keeping.
4. **The disposal method** is not written for any kind of record, nor is what makes disposal "controlled".
5. **What an exception is** (the mode reason says a role approves "the disposal method and exceptions"), and whether a holder may ask for one.
6. **What evidence a holder returns, and whether Records management & retention checks it** (gap in `bss:journey/retention-and-disposal-cycle`, stage 6).
7. **How this capability and [Non-hire record disposal](non-hire-record-disposal.md) divide** for applicant records. Decided (People Enablement 2): Candidate screening support holds the applicant record and carries out disposal of a non-hire record, so Non-hire record disposal disposes and this capability sets only the rules. Both are still used at the same stage of `bss:journey/applicant-record-lifecycle` in the graph.
8. **Whether a retired system's vendor holds copies**, and who sees to their disposal. A contract term for return and deletion would sit in Contract support; nothing records it. Needs agreement from `bss-legal`.
9. **Which system, if any, holds the records Records management & retention holds itself** (the restricted repositories), so that the "records it holds itself" can be named.
