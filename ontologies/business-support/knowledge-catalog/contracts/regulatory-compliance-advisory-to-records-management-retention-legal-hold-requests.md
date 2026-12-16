---
id: bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests
status: accepted
steward: bss:role/legal-hold-requester
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/regulatory-compliance-advisory
  to: bss:subdomain/records-management-retention
  carries: "Legal hold requests, and requests to lift a hold (by the requester that placed it)"
  maps:
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/regulatory-compliance-advisory
  - bss:subdomain/records-management-retention
  - bss:capability/legal-hold-requests
  - bss:capability/legal-hold-handling
sources:
  - ontologies/business-support/domain-models/context-map.md (section 1, Regulatory & compliance advisory to Records management & retention, "Legal hold requests", "Legal may request a hold directly")
  - ontologies/business-support/domain-models/domain-map.md (Records management & retention; Decisions from review, "Who may request a legal hold?" and "How far do legal holds and the retention schedule reach?")
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/capability/legal-hold-requests
  - bss:catalog/specification/legal-hold-requests
  - bss:catalog/contract/legal-hold-requests
  - bss:catalog/contract/legal-hold-handling
  - ontologies/business-support/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13; open register bss-048)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Legal hold requests (Legal domain): cross-domain contract

The Legal domain's own legal holds are requested, from Regulatory & compliance advisory, directly from Records management & retention (Data Management & Security domain), and their lifting is asked for when the matter ends. It promises nothing about whether or what is placed: placing and lifting a hold sit in Records management & retention.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Regulatory & compliance advisory | Records management & retention | Legal hold requests, and requests to lift a hold (by the requester that placed it) | Legal may request a hold directly |

Shown in one map only, [`ontologies/business-support/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Business Support Team, in different domains (Legal; Data Management & Security), so only this agreed message crosses. The rows that carry Disputes & claims' and Compliance's own requests (section 4, Management Team) are different links; this contract does not cover them.

## Owner

Regulatory & compliance advisory subdomain, Legal domain, Business Support Team. It owns the meaning of the request: which records, systems and people a matter the Legal domain advises on needs preserved. Records management & retention receives it and owns the hold it may place. (A subdomain says where the responsibility lives; the accountable role is a separate question.) *Proposed:* written on the requester's side, as the Management Team's contract for the need for a legal hold from Tax & statutory filings is; `bss:catalog/contract/legal-hold-handling` leaves open which side writes it (its open question 7).

Source capability: `bss:capability/legal-hold-requests`. Receiving capability: `bss:capability/legal-hold-handling` (`bss:journey/legal-hold`, stage 1).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The legal hold request | That a matter the Legal domain advises on needs records preserved, and which records, systems and people a hold must cover. Open: what it must contain (open question 1) | Open: yes where it names people; once received, held in Records management & retention | When a person holding the Legal hold requester role has approved it (legal hold requests contract, guarantee 1) |
| The request to lift the hold | That the matter has ended and the Legal domain asks for its hold to be lifted. Carried by the row "Legal hold requests, and requests to lift a hold (by the requester that placed it)" (Data Management & Security 13; bss-048) | no | When the matter has ended and the Legal hold requester has approved the request (legal hold requests contract, guarantee 6) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as required | Open: whether Records management & retention tells the Legal domain that a hold was placed, narrowed, widened or lifted (open question 3) | no | Open |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Regulatory & compliance advisory | Request its own legal hold directly, with no agreement from Disputes & claims or Compliance (Decisions from review, "Who may request a legal hold?"); ask for its hold to be lifted when the matter ends | Request a hold on behalf of Disputes & claims, Compliance or Tax & statutory filings (graph: their requests are "not routed through Legal"); place a hold, or preserve or dispose of records itself |
| Records management & retention | Set what the hold covers and approve its placing and release (legal hold handling contract, guarantees 1 and 6) | Treat the request as needing anyone else's agreement to be received. *Proposed:* Open: whether it may place less than the request asks without telling the Legal domain (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Legal hold | Business Support | A requested suspension of disposal |
| Legal hold request | Business Support | What crosses on this link |
| Matter | Business Support | The dispute, claim, inquiry or audit the hold serves; for this link, a matter the Legal domain advises on |
| Scope of a hold | Business Support | Set in Records management & retention from the request; the request says what the hold must cover |
| Lifting of a hold | Business Support | Only the requester that placed a hold may ask to lift it (Data Management & Security 13); the glossary may still say it is not defined beyond the Legal domain (for the steward) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A request reaches Records management & retention without the Legal hold requester's approval | `bss.not-permitted.hold-request-without-requester-approval` | It is not received as a legal hold request; the Legal domain puts it before the Legal hold requester |
| A hold is asked for by someone the policy does not recognise | `bss.not-permitted.legal-hold-requester-not-recognised` | As the legal hold handling contract says: the need goes to Legal, Disputes & claims or Compliance |
| *Proposed.* Lifting is asked for a hold that is not recorded | `bss.not-found.no-legal-hold-recorded` | Nothing is changed; the Legal domain checks which hold is meant |
| The Legal domain asks to lift a hold Disputes & claims or Compliance requested | `bss.not-permitted.lifting-hold-placed-by-another-requester` (replaces `bss.undecided.lifting-hold-placed-by-another-requester`; Data Management & Security 13, open register bss-048) | Records management & retention changes nothing; the Legal domain leaves the lifting to the requester that placed the hold |

## Links

- Capability contracts on each side: Regulatory & compliance advisory: [`legal-hold-requests`](legal-hold-requests.md). Records management & retention: [`legal-hold-handling`](legal-hold-handling.md).
- Specifications: [`../specifications/legal-hold-requests.feature`](../specifications/legal-hold-requests.feature), [`../specifications/legal-hold-handling.feature`](../specifications/legal-hold-handling.feature)
- Rules: [`../policies/who-may-request-a-legal-hold.md`](../policies/who-may-request-a-legal-hold.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Decisions from review, "Who may request a legal hold?"

## Open questions

1. What a legal hold request must contain, including what it may record about a person ([policy](../policies/who-may-request-a-legal-hold.md), open question 3).
2. *Closed:* the row now reads "Legal hold requests, and requests to lift a hold (by the requester that placed it)" (Business Support context map, section 1; Data Management & Security 13; open register bss-048, one `triggers` edge covers placing and lifting).
3. Whether anything comes back on this link: that the hold was placed, set narrower or wider than asked, or lifted.
4. Whether Contract support or Intellectual property support may use this link: the decision names the Legal domain, the row names Regulatory & compliance advisory (policy, open question 2).
5. What the law requires to be preserved, in the US (federal and the states involved) and in Canada: no source in the RAG.
