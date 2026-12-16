---
id: mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/tax-statutory-filings
  to: mgmt:subdomain/compliance
  carries: "The need for a legal hold"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/tax-statutory-filings
  - mgmt:subdomain/compliance
  - mgmt:capability/tax-assessment-handling
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Tax & statutory filings to Compliance, "The need for a legal hold"; section 3, Business Support Team, "Legal hold requests, also on behalf of Tax & statutory filings")
  - ontologies/management/domain-models/domain-map.md (Compliance; Decisions from review, "Who may request a legal hold?")
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/contract/legal-hold-handling
  - mgmt:catalog/capability/tax-assessment-handling
  - mgmt:catalog/specification/tax-assessment-handling
  - mgmt:catalog/contract/tax-assessment-handling
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles, accepted in approval rounds 3 and 4a)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
  - mgmt:catalog/contract/government-inquiry-response
---

# The need for a legal hold (tax): cross-domain contract

Tax & statutory filings makes known to Compliance that records concerned in a tax matter need to be preserved, so that Compliance can request a legal hold on its behalf. It promises nothing about whether or when a hold is placed: placing a hold sits in Business Support's Records management & retention.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Tax & statutory filings | Compliance | The need for a legal hold | Tax requests a legal hold through Compliance |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team, in different domains (Finance & Investor Relations; Risk & Compliance), so only this agreed message crosses. The onward link is a different row, in section 3 of the same map and in the Business Support map: "Business Support Team, Compliance, Legal hold requests, also on behalf of Tax & statutory filings"; this contract does not cover it.

## Owner

Tax & statutory filings subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of the need: which records of a tax matter need preserving. Compliance (Risk & Compliance domain) receives the need and owns the legal hold request it then makes. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/tax-assessment-handling`. Receiving capability: `mgmt:capability/government-inquiry-response` (Compliance), per `mgmt:journey/government-inquiry-response`, stage 2. The hold is placed by `bss:capability/legal-hold-handling`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The need for a legal hold | That records concerned in a tax matter need to be preserved, and which records. *Proposed:* Open: what the need must state (open question 1) | *Proposed:* Open: yes where the need names a person whose records are to be preserved | When the accountable role holder in Tax & statutory filings has approved the need (tax assessment handling contract, precondition 4 and guarantee 5) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as required | Open: whether Compliance tells Tax & statutory filings that the hold was requested, placed or lifted (open question 2) | no | Open |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Tax & statutory filings | Make the need for a legal hold known to Compliance | Request a legal hold from Records management & retention directly (Decisions from review, "Who may request a legal hold?") |
| Compliance | Request a legal hold on behalf of Tax & statutory filings | *Proposed:* Open: whether Compliance may decline or narrow the need (open question 3) |
| Tax & statutory filings | *Proposed:* Open: ask for the hold to be lifted when the tax matter ends (open question 4) | Dispose of the records concerned while the need stands. *Proposed:* Open: nothing records how the holders in Finance learn that a hold is in place other than from Records management & retention |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Legal hold | Business Support | Owned in Records management & retention |
| Legal hold request | Business Support | What Compliance makes; the need on this link is not itself a request |
| Need for a legal hold | none | Proposed for the Management glossary in this run's notes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The need is to be made known and the Financial controller has not approved it | `mgmt.not-ready.tax-facts-and-records-not-approved` | Compliance waits; no hold is requested on an unapproved need |
| A legal hold is to be requested from Records management & retention directly | `mgmt.not-permitted.legal-hold-request-outside-compliance` | The need is brought to Compliance instead |
| A hold is asked for of Records management & retention by Tax & statutory filings all the same | `bss.not-permitted.legal-hold-requester-not-recognised` | As Business Support's legal hold handling contract says: the need goes through Compliance |

## Links

- Capability contracts on each side: Tax & statutory filings: [`tax-assessment-handling`](tax-assessment-handling.md). Compliance: `mgmt:catalog/contract/government-inquiry-response` (written by Risk & Compliance). Records management & retention: `bss:catalog/contract/legal-hold-handling`.
- Specifications: [`../specifications/tax-assessment-handling.feature`](../specifications/tax-assessment-handling.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md`](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md)
- Decisions: Management domain map, Decisions from review, "Who may request a legal hold?"

## Open questions

1. What the need must state: which records, held where, for which matter, and whether it names persons. Business Support's legal hold handling records that what a request must hold is not recorded.
2. Whether anything comes back on this link: that the hold was requested, placed or lifted.
3. Whether Compliance may decline or narrow a need Tax & statutory filings has stated.
4. For a tax inquiry or audit, Compliance requests the release at closure (Risk & Compliance 10). Open: a tax matter that is not an inquiry (open question 5), and whether Tax & statutory filings is told (open question 2).
5. Whether a need can arise for a tax matter that is not an inquiry or audit (the journey *Requesting and releasing a legal hold* names "tax matter" as a trigger on its own).
6. What the law requires to be preserved for a tax matter, in the US (federal and the states involved) and in Canada: no source in the RAG.
