---
id: mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/tax-statutory-filings
  to: mgmt:subdomain/compliance
  carries: "Facts and records for a government inquiry"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/tax-statutory-filings
  - mgmt:subdomain/compliance
  - mgmt:capability/tax-assessment-handling
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Tax & statutory filings to Compliance; section 2, All domains to Risk & Compliance)
  - ontologies/management/domain-models/domain-map.md (Tax & statutory filings; Compliance; Decisions from review, "Who leads when a government agency opens an inquiry or audit?")
  - mgmt:catalog/capability/tax-assessment-handling
  - mgmt:catalog/specification/tax-assessment-handling
  - mgmt:catalog/contract/tax-assessment-handling
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles, accepted in approval rounds 3 and 4a)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
---

# Facts and records for a government inquiry (tax): cross-domain contract

Tax & statutory filings supplies Compliance with the facts and records of a tax matter, so that Compliance can lead the response to the tax authority as the single point of contact. It promises nothing about what Compliance then answers.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Tax & statutory filings | Compliance | Facts and records for a government inquiry | Compliance leads every inquiry as the single contact |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. The two subdomains are in different domains (Finance & Investor Relations; Risk & Compliance), so only this agreed message crosses. Section 2 of the same map puts the anti-corruption layer in Risk & Compliance: each domain reports in its own terms.

## Owner

Tax & statutory filings subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of the facts and records of a tax matter. Compliance (Risk & Compliance domain) is its customer on this link, and owns the response. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/tax-assessment-handling`. Receiving capability: `mgmt:capability/government-inquiry-response` (Compliance).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Facts and records for a government inquiry | The facts and records of the tax matter that the response needs, approved by the accountable role holder in Tax & statutory filings | yes, flagged until it is known that none is included; the records stay held in the Finance subdomains they come from | When they have been assembled and approved (tax assessment handling contract, guarantees 1 and 2) |

*Proposed:* Unapproved facts and records are never exposed (tax assessment handling contract, guarantee 2). Nothing is made up to fill a gap (guarantee 6).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That an inquiry or audit on a tax matter is open | That Compliance leads a response to a tax authority | no | Before anything is assembled. *Proposed:* Open: no context-map row carries it back to Tax & statutory filings (open question 1) |
| What the response needs | Which facts and records are asked for | *Proposed:* Open | Before anything is assembled. *Proposed:* Open, as above |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Tax & statutory filings | Supply facts and records it has assembled and approved | Answer the tax authority itself: Compliance always leads and is the single point of contact (Decisions from review) |
| Tax & statutory filings | Pass on a notice that reached it | *Proposed:* Supply facts and records the accountable role holder has not approved |
| Compliance | Use the facts and records in the response it leads | Change the facts and records supplied: their meaning is owned in Tax & statutory filings. *Proposed:* Open: how a correction is asked for (open question 3) |
| Compliance | Ask for what the response needs | *Proposed:* Open: whether Compliance may read the books or the billing data directly. No row gives it (open question 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Government inquiry or audit | none | Used in the decision and the context-map row; proposed for the Management glossary by whichever run defines it (Compliance owns the term) |
| Single point of contact | none | From the decision; Compliance's term |
| Tax assessment, enquiry or audit | none | Proposed for the Management glossary in this run's notes |
| Facts and records (for a government inquiry) | none | Proposed for the Management glossary in this run's notes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Facts and records are asked for and no assessment, enquiry or audit is with Compliance | `mgmt.not-ready.tax-assessment-not-with-compliance` | Compliance takes the matter up first |
| *Proposed.* Facts and records are asked for and the Financial controller has not approved them | `mgmt.not-ready.tax-facts-and-records-not-approved` | Compliance waits; nothing unapproved is used in a response |
| A record asked for has not been supplied by the subdomain that holds it | `mgmt.not-ready.tax-records-not-supplied-by-holder` | *Proposed:* Compliance waits or answers without it; which is open |
| *Proposed.* It must be settled what personal data a supply may hold | `mgmt.undecided.personal-data-in-tax-records-supply` | Stop and raise the open question |

## Links

- Capability contracts on each side: Tax & statutory filings: [`tax-assessment-handling`](tax-assessment-handling.md). Compliance: `mgmt:catalog/contract/government-inquiry-response` (written by Risk & Compliance).
- Specifications: [`../specifications/tax-assessment-handling.feature`](../specifications/tax-assessment-handling.feature)
- Rules: none in the Management catalog; the decision below.
- Decisions: Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?"

## Open questions

1. Nothing carries the opening of an inquiry, or what the response needs, from Compliance to Tax & statutory filings: the row runs one way.
2. Whether Compliance may read the records where they are held, or only receives what is supplied.
3. How Compliance asks for a correction or for more, and whether each further supply is approved again.
4. What personal data a supply may hold, and which security, privacy and retention requirements bind it once it is with Compliance.
5. Settled for a question on a filed return: it stays in Tax & statutory filings and does not use this link; an assessment, enquiry or audit is led by Compliance (steward survey Risk & Compliance 10). Still open for other kinds of routine exchange.
