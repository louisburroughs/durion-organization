---
id: mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: bss:subdomain/service-catalog-service-levels
  carries: "Delegated limits for outside buying, contract signature and team pricing"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - bss:subdomain/service-catalog-service-levels
  - mgmt:capability/delegated-limit-setting
sources:
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Business Support Team and Governance, \"Delegated limits for outside buying, contract signature and team pricing\")"
  - 'ontologies/business-support/domain-models/context-map.md (Management Team: Service catalog & service levels, "limits: outside buying, signature, pricing")'
  - ontologies/management/domain-models/domain-map.md (Governance; Responsibilities confirmed in review; Decisions from review, service credits and refunds)
  - mgmt:catalog/capability/delegated-limit-setting
  - mgmt:catalog/specification/delegated-limit-setting
  - mgmt:catalog/contract/delegated-limit-setting
  - bss:catalog/contract/delegated-limits-publication
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-31)
---

# Delegated limits: cross-domain contract

The delegated limits in force are made known from Governance to Business Support's Service catalog & service levels, as they were set, so that the limits published in the service catalog are those the Management Team decided and no others.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Business Support Team | Governance | Delegated limits for outside buying, contract signature and team pricing | Out to the team |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3) and in [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md), which names the receiving subdomain: "Service catalog & service levels | limits: outside buying, signature, pricing | Into Business Support". The two maps name the same three limits in different words; neither names a "spending" limit (open question 2).

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the delegated limits. Service catalog & service levels (Service Management, Business Support Team) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/delegated-limit-setting` (graph edge to Service catalog & service levels, "publication of the limits in the service catalog"). The event `mgmt:event/delegated-limit-setting/limits-set` is consumed by `bss:operation/delegated-limits-publication/publish-limits` (named by `bss-service-management`; Q-051 (4), second confirmation cycle).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The delegated limits in force | The limits for outside buying, delegated contract signature and team pricing, as set. The team pricing limit covers service credits and refunds | no | When a limit is decided (setting contract, guarantees 1 and 2). The limits have draft values (P-31), drafts until published in the service catalog; the dollar cap waits for the first operating budget (P-02, P-03) |
| That a limit has changed | A fact about the limits | no | When a changed limit is decided |

A drafted limit is never exposed as a limit (setting contract, guarantee 3).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Service catalog & service levels on this link | Open: whether it reports back that a limit is published, or what teams find unworkable in a limit (open question 3) | no | Open |

## Permitted interactions

Kind of interface: an agreed message between two teams, carrying a published constraint. Business Support takes the limits as set and publishes them; toward Product Teams they are a published constraint with help to meet it, never a routine approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Make the limits in force, and their changes, known | Pass a draft as a limit; set a separate limit for service credits and refunds |
| Service catalog & service levels (Business Support Team) | Read the limits and publish them in the service catalog as set | Set, change or waive a limit (`bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Delegated limits | Management | Draft values (P-31); drafts until published in the service catalog |
| Delegated signature limit | Management | One of the delegated limits |
| Team pricing limit | Management | Covers service credits and refunds by decision |
| Outside-buying limit | Management (also Business Support) | The Business Support domain map words it as the limits within which a team may buy a service from outside |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The limits are asked for and none is in force | `mgmt.not-found.delegated-limit-not-set` | Service catalog & service levels raises its own `bss.not-ready.limit-not-received-from-governance` or `bss.undecided.delegated-limit-values`; nothing is published as a limit |
| A drafted limit that is not decided is asked for as a limit | `mgmt.not-ready.delegated-limit-not-decided` | Publishes nothing new; the published limits stay as they were |
| A separate limit for service credits and refunds is asked for | `mgmt.declined.no-separate-limit-for-credits-and-refunds` | Publishes none; reads the team pricing limit |

## Links

- Capability contracts on each side: Governance: [`delegated-limit-setting`](delegated-limit-setting.md). Service catalog & service levels: `bss:catalog/contract/delegated-limits-publication` (its preconditions 1 and 2).
- Specifications: [`../specifications/delegated-limit-setting.feature`](../specifications/delegated-limit-setting.feature)
- Rules: [Business Support policy](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md); [`../policies/contracts-above-delegated-limits-signed-in-governance.md`](../policies/contracts-above-delegated-limits-signed-in-governance.md)
- Decisions: Management domain map, "Responsibilities confirmed in review" and Decisions from review, "Is there a separate delegated limit for service credits and refunds?"; Business Support domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?".

## Open questions

1. The limits have draft values only (P-31); the dollar cap waits for the first operating budget (P-02, P-03).
2. The Management context map's row to Product Teams names "pricing, spending, outside-buying and signature limits" and sends them to the teams directly. *Settled* (Strategy & Governance 5): only three limits exist and there is no spending limit, so that row needs correcting. Whether a team relies on the service catalog or on that row is not recorded; this contract covers the Business Support row only.
3. Whether anything flows back to Governance. The row is one-way.
