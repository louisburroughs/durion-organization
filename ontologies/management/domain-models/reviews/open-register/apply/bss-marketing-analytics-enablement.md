---
id: mgmt:domain-model/review/open-register/apply/bss-marketing-analytics-enablement
status: draft
owner: Business Support Team
---

# Open register apply: bss-marketing-analytics-enablement

My items: bss-089 (W, operations for Marketing & Analytics Enablement decisions 4 and 5), mgmt-086 (named in the answer; changes my files), bss-064 (context-map row, cartographer's). pt-048 and pt-110 are owned first by `pt-go-to-market`; I changed nothing for them. bss-106 and bss-108 are P/E items and stay open.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss-089 | `ontologies/business-support/tools/operations/marketing-template-provision.yaml` | Added `propose-review-outcome` and `approve-review-outcome` (review marks keep, revise, retire; ai-led-human-approved, approval before effect by the Marketing methods steward); open question replaced |
| bss-089 | `ontologies/business-support/tools/operations/marketing-training-delivery.yaml` | Same two operations for the training offer (preconditions [4], guarantees [9]); open question replaced |
| bss-089 | `ontologies/business-support/tools/operations/analytics-training-delivery.yaml` | Same two operations (approver: Analytics methods steward); open question replaced |
| bss-089 | `ontologies/business-support/tools/operations/analytics-method-library.yaml` | Added `propose-review-outcome` and `approve-review-outcome` (the Marketing method library already had them); open question replaced |
| bss-089 | `ontologies/business-support/knowledge-catalog/contracts/marketing-template-provision.md` | Added error rows for declined marks and for evidence not gathered; source line |
| bss-089 | `ontologies/business-support/knowledge-catalog/contracts/marketing-training-delivery.md` | Added precondition 4, guarantee 9 (review marks), two error rows, source line |
| bss-089 | `ontologies/business-support/knowledge-catalog/contracts/analytics-training-delivery.md` | Added precondition 4, guarantee 8, two error rows, open question 8 (notice period, parked), source line |
| bss-089 | `ontologies/business-support/knowledge-catalog/contracts/analytics-method-library.md` | Added two error rows; open question 2 updated; source line |
| bss-089 | `ontologies/business-support/knowledge-catalog/specifications/marketing-training-delivery.feature` | Added scenario "At the scheduled review the training offer is marked to keep, revise or retire"; source line |
| bss-089 | `ontologies/business-support/knowledge-catalog/specifications/analytics-training-delivery.feature` | Same scenario for analytics training; source line |
| bss-089 | `ontologies/business-support/knowledge-catalog/capabilities/marketing-training-delivery.md`, `marketing-template-provision.md`, `analytics-training-delivery.md`, `analytics-method-library.md` | Source line added; review-marks sentence in the analytics training entry |
| mgmt-086 | `ontologies/business-support/tools/operations/analytics-training-delivery.yaml` | Notes now say Strategy is decided; removed error `bss.undecided.management-subdomain-using-analytics-methods` from `read-approved-training` |
| mgmt-086 | `ontologies/business-support/tools/operations/analytics-method-library.yaml` | Open notes on `approve-method-release` and `read-published-method` now state Strategy |
| mgmt-086 | `ontologies/business-support/tools/operations/goal-and-measure-setting-methods.yaml` | Removed the undecided error from `read-method`; open note narrowed to Product Team subdomains |
| mgmt-086 | `ontologies/business-support/knowledge-catalog/contracts/analytics-training-delivery.md`, `analytics-method-library.md`, `goal-and-measure-setting-methods.md` | Removed the undecided error row (training and goal contracts); open question on the Management subdomain closed by stating Strategy; source line |
| mgmt-086 | `ontologies/business-support/knowledge-catalog/capabilities/analytics-training-delivery.md`, `analytics-method-library.md`, `goal-and-measure-setting-methods.md` | Open question closed by stating Strategy (use) and Standards (approval of company-wide reporting standards); source line |

## Graph changes needed

None. (No new capability. The review marks are operations of existing capabilities `bss:capability/marketing-template-provision`, `marketing-training-delivery`, `analytics-training-delivery` and `analytics-method-library`; their journey stage `bss:journey/method-library-review` stage 2 is already in the entries as "not yet in the graph": the steward may add `uses` edges from stage 2 to the three capabilities that lack them if the graph does not already have them.)

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| bss-089 | Business Support | `bss.declined.marketing-template-review-not-accepted` | The Marketing methods steward declines the proposed review marks for the marketing templates; what was published stays |
| bss-089 | Business Support | `bss.declined.marketing-training-review-not-accepted` | The Marketing methods steward declines the proposed review marks for the marketing training offer; the last approved offer stays |
| bss-089 | Business Support | `bss.declined.analytics-training-review-not-accepted` | The Analytics methods steward declines the proposed review marks for the analytics training offer; the last approved offer stays |
| bss-089 | Business Support | `bss.declined.analytics-method-review-not-accepted` | The Analytics methods steward declines the proposed review marks for the analytics methods; what was published stays |
| mgmt-086 | Business Support | `bss.undecided.management-subdomain-using-analytics-methods` | Retire by the mgmt-099 rule (Strategy is decided; replacement: none, the point is closed). My contracts and tool designs no longer use it; the cross-domain contract `business-analytics-methods-training-to-strategy-analytics-methods-training.md` still does, so the steward retires it once that contract drops it |

`bss.not-ready.method-review-evidence-not-gathered` already exists (used by the Marketing method library) and is now also used by the other four review operations.

## Context-map links implied

| Item | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-064 | Business Support, Regulatory & compliance advisory | Product Teams and Management Team (one team-level row; both teams' maps) | "compliant alternatives to a legal question raised in method help", delivered to the team subdomain that asked (named in the message, not the row) | Customer-supplier (service); the cartographer applies it. Needs agreement from `bss-legal` |
| mgmt-086 | Business Support, Business analytics methods & training | Management Team, Strategy | Analytics methods and training | Already in the context map; no change |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| mgmt-086 | Management (and Business Support where it repeats it) | Close Management open question 3 (which Management subdomain uses Business Support's analytics methods): Strategy; Standards approves company-wide reporting standards (approval, not use). Any Business Support domain-map text saying "until decided" is to be corrected by the steward |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt-086 | `bss-marketing-analytics-enablement` (cross-domain contract) / Business Support steward | `ontologies/business-support/knowledge-catalog/contracts/business-analytics-methods-training-to-strategy-analytics-methods-training.md` | Remove the use of `bss.undecided.management-subdomain-using-analytics-methods` and close its open question on the Management subdomain |
| bss-089 | `bss-service-management` | `ontologies/business-support/tools/operations/service-catalog*.yaml` (if any operation receives review marks) | Receives the approved review marks of the methods, templates and training offers; no context-map row carries them yet, so no event is written |
| pt-048 / pt-110 | `pt-go-to-market` | its entry, specification, contract and tool design for `pt:capability/marketing-material-compliance-check`; the `pt.undecided.corporate-brand-rules-for-product-marketing` item | I take no position on the Proposal for material naming both brands; nothing in my files states the settled points as open |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss-064 | The context-map row belongs to the cartographer (both teams' maps and Management's map); the final set says one team-level row |
| bss-106 | P item: the length of the notice period is not recorded; left open in the entries and notes |
| bss-108 | E item: which US states and Canadian provinces allow identifiable customer data in analytics data preparation is not in the RAG; left open |
| bss-089 | Who marks a method, template or training offer to retire, and what the scheduled review point is, stay open in the contracts; no context-map row carries the evidence in or the marks out, so no event is written; `generate_tools.py` and the checks were not run (no shell) |
