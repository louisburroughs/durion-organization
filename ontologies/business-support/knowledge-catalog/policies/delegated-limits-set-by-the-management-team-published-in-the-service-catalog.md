---
id: bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/service-catalog-service-levels, bss:capability/delegated-limits-publication]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md]
---

# The Management Team sets the delegated limits; Business Support publishes them in the service catalog

Draft. Not agreed until a steward approves it.

1. **The Management Team sets.** The limits for outside buying, delegated contract signature and team pricing are set by the Management Team, in Governance.
2. **Business Support publishes.** Business Support publishes those limits in the service catalog. Publishing sits in Service catalog & service levels. Publishing a limit does not set it.
3. **No separate limit for service credits and refunds.** Credits and refunds fall under the team pricing limit; no limit of their own is published.

## Where the rule is recorded

- Business Support domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?": "The **Management Team**. Business Support publishes them in the service catalog." (`ontologies/business-support/domain-models/domain-map.md`)
- Same map, Decisions from review, "Is there a separate delegated limit for service credits and refunds?": "**No.** Credits and refunds fall under the **team pricing limit** that Governance already sets and Business Support publishes in the service catalog."
- Same map, Service Management, Service catalog & service levels: "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".
- Management domain map: "Setting limits for outside buying, delegated contract signature and team pricing | Governance" (`ontologies/management/domain-models/domain-map.md`).
- Context maps: "Service catalog & service levels | limits: outside buying, signature, pricing | Into Business Support" (Business Support); "Business Support Team | Governance | Delegated limits for outside buying, contract signature and team pricing | Out to the team" (Management).

## Why it is a policy, not an invariant

It is Durion's choice of where setting and publishing sit, recorded in domain maps that are themselves `status: draft`. A later decision could change it. It states no law. The value of each limit would be a `configurable-policy` of the Management Team; none is defined, so no entry states one.

## Related rules

- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance` (Management Team, draft), point 3, says the same for the delegated signature limit alone.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team` (Business Support Team, draft), point 4, likewise.

## Open questions

1. No limit has a value (`CLAUDE.md`, Known gaps).
2. The graph's reason for the mode of Delegated limits publication says the limits are "published unchanged" and that "a person checks explanatory wording". Neither is in a domain map or a decision, so neither is stated as a rule here.
3. The Management context map's row to Product Teams reads "Pricing, spending, outside-buying and signature limits out": it names a spending limit that the Business Support row and both domain maps do not, and it sends limits to Product Teams directly as well as through the service catalog. Which of the two a team relies on is not recorded.
