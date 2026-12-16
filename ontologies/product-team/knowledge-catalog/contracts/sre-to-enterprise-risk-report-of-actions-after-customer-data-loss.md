---
id: pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/sre
  to: mgmt:subdomain/enterprise-risk
  carries: "Report of actions taken after customer data is lost or corrupted without a security breach"
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/sre, mgmt:subdomain/enterprise-risk, pt:capability/customer-data-loss-handling]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - pt:catalog/policy/team-handles-customer-data-loss-without-a-breach
  - pt:catalog/contract/customer-data-loss-handling
  - mgmt:catalog/contract/enterprise-risk-register
---

# SRE to Enterprise risk, report of actions taken after customer data loss without a breach: cross-domain contract

Promises Enterprise risk (Management Team) that a Product Team which has lost or corrupted customer data without a security breach reports the actions it has taken. An agreed message out of the team; it gives Enterprise risk no approval over what the team did.

## Context-map link realized

- Product Team context map, section 4, Management Team: "SRE | First and final reports of actions taken after customer data is lost or corrupted without a security breach | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, section 3: "Product Teams | Enterprise risk | First and final report of customer data loss, with the actions taken after customer data is lost or corrupted without a security breach | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

Both maps say a first and a final report (Risk & Compliance 4); the Management map names "Product Teams" without a subdomain.

## Owner

SRE (Product Team, Product Development) owns the handling of the loss and so the meaning of the report; it governs this contract as the side that exposes it ([policy](../policies/team-handles-customer-data-loss-without-a-breach.md), point 3). Enterprise risk is its customer and translates the report into the enterprise risk taxonomy in its own anti-corruption layer (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2; the Management catalog records that each reporting side writes the contract for its row into Enterprise risk). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The report of the actions taken | The event (customer data lost or corrupted without a breach) and the actions the team has taken, in the team's own terms. *Proposed:* Open: what else it contains (open question 1) | *Proposed:* Open: flagged yes until it is decided whether it may identify a customer (`mgmt:catalog/contract/enterprise-risk-register`, Inputs) | When the Site reliability engineer has accepted it (`pt:catalog/contract/customer-data-loss-handling`, guarantee 5). A first report as soon as the loss is known, and a final report at the end (Risk & Compliance 4) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing on this link | The enterprise risk taxonomy is Enterprise risk's own; the team does not have to adopt it | no | n/a |

## Permitted interactions

An **agreed message** out of the Product Team, not an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| SRE (Site reliability engineer, accountable; Incident coordinator, coordination and reporting) | Report the event and its actions in its own terms | Send a report a person has not accepted; include a fact about one person (`mgmt.not-permitted.individual-data-in-risk-reporting`) |
| Enterprise risk | Record the report and translate it into its taxonomy; assess and treat the risk it shows | Approve, reverse or direct what the team did by recording it (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 7); require the team to use the taxonomy |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Customer data loss without a breach | Product Team | In the Product Team glossary (draft); the decisions word it "customer data that is lost or corrupted inside a product without a security breach" |
| Report of actions taken | Product Team | In the Product Team glossary (draft); the Management glossary was not found to hold it |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A report is asked for and the Site reliability engineer has not accepted one | `pt.not-ready.data-loss-findings-not-accepted` (new, this run) | Waits for the team's report |
| *Proposed.* It must be said what a report contains, or whether it may identify a customer | `pt.undecided.data-loss-report-content` (new, this run) | Raises the open question with the team |
| A report would hold a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Records nothing about the person; asks the team for the report without it |

## Links

- Capability contracts on each side: [`customer-data-loss-handling.md`](customer-data-loss-handling.md); Management side: [`enterprise-risk-register`](../../../management/knowledge-catalog/contracts/enterprise-risk-register.md), input "The report after customer data loss without a security breach" and guarantee 6.
- Specifications: [`../specifications/customer-data-loss-handling.feature`](../specifications/customer-data-loss-handling.feature), scenarios "The actions taken are reported to Enterprise risk in the team's own terms" and "A report drafted by AI is not sent until a person has accepted it".
- Rules: [`team-handles-customer-data-loss-without-a-breach`](../policies/team-handles-customer-data-loss-without-a-breach.md)
- Decisions: Product Team and Management domain maps, Decisions from review, "Who owns customer data that is lost or corrupted inside a product without a security breach?" and "Which Management subdomain receives the report after customer data is lost or corrupted without a security breach?".

## Open questions

1. What the report contains, and whether it may identify a customer (`mgmt:catalog/contract/enterprise-risk-register`, open questions 3 and 6). Needs agreement from `mgmt-risk-compliance`.
2. *Settled (Risk & Compliance 4):* a first report as soon as the loss is known, a final report at the end. Open: what the first report must hold.
3. Business Support's Data governance & stewardship helps draft the account of actions taken (`bss:catalog/contract/data-loss-recovery-support`, guarantee 5); whether it also reports to Enterprise risk is that contract's open question 2. Under this link the report is the team's.
