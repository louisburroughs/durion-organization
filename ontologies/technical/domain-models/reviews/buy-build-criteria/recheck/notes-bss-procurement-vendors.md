# Recheck notes: Procurement Advisory (bss:domain/procurement-vendors), class generic

14 December 2026. Nine tool designs, reviewed against the buy-or-build criteria. All are advice work with no legal judgement and none is in the specialist-service class.

| capability | was | now | reason |
| --- | --- | --- | --- |
| budget-and-limit-guidance | buy | open_source | Generic class; a full-featured SaaS would hold team budget data and add a subscription. Open-source budgeting or workflow platform plus Durion's own limit check. |
| purchase-requirements-definition | build | open_source | Drafting requirements is intake and templating; an open-source form engine and request desk does the plumbing. |
| quote-comparison | buy | build | Small, distinctive comparison logic that AI-assisted building covers cheaply; intake uses the shared request desk. |
| renewal-and-exit-advice | buy | open_source | Open-source request desk and workflow with a review step before advice goes out; no new subscription. |
| sourcing-options-advice | buy | open_source | Same shared request desk; Durion adds the options logic. |
| vendor-dependency-advice | buy | open_source | Same shared request desk and review step. |
| vendor-performance-review-guidance | buy | open_source | Same shared request desk; Durion adds the guidance content. |
| vendor-security-requirements-guidance | buy | open_source | Explains published requirements only; the vendor check sits in Security policy & risk. |
| vendor-selection-guidance | buy | open_source | Same shared request desk. |

## Questions for The Board

None.

## Cross-team points

- Eight designs share one open-source Business Support request desk. Its choice should be made once, with Service Management (service request desk) and Component sourcing; needs agreement from `bss-service-management` and `tech-architecture-standards`.
- budget-and-limit-guidance reads the team budget application (Team Management, Team budget); the platform should be the same one. Needs agreement from `bss-team-management`.
- Renewal advice touches contract terms: any legal reading goes through `bss-legal`; this design holds no legal rule of its own.
- Subscription register is Procurement's (Board answer 2); none of these adds a subscription.

## Proposals

- Proposal: one shared request desk and workflow platform for all Business Support advice capabilities, with the review steps already in the designs (before or after the effect) kept as they are. Builds on the "service request desk" grouping in the old notes; adopting it needs a Component sourcing decision.
