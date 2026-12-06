---
id: bss:domain-model/review/method-library-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Periodic review of the method library and training offer

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/method-library-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-marketing-analytics-enablement-1`, `bss-service-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Stage 2 of bss:journey/method-library-review reviews 'methods, templates, standards and training' but uses no capability for templates (Marketing template provision) or training (Marketing training delivery, Analytics training delivery). Should those capabilities be added to stage 2, or does the method library review cover templates and training? | the journey's stages (capabilities used at stage 2) and the Marketing method library specification's review outcome |
| `bss-marketing-analytics-enablement-1` | May a method be marked at review to be retired, and with what effect on teams still using it? No capability covers retirement and the deciding role is not agreed. | the specification's outcome (the review scenario now marks only keep or revise) and possibly a new capability in stage 2 of the review journey and stage 7 of the marketing lifecycle |
| `bss-service-management-1` | May a service level be published for a Business Support service before a service agreement for it is in force in Shared services management, or only after one has been agreed? No agreement is recorded for any service. | The outcome of bss:catalog/specification/service-level-definition (precondition 3 and the first two scenarios), and whether stage 4 of bss:journey/method-library-review needs a stage of mgmt:journey/service-agreement-lifecycle before it. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-usage-demand-reporting | bss:subdomain/marketing-methods-training | Usage and satisfaction evidence for the scheduled method library review (bss:journey/method-library-review, stage 1 to stage 2) |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/marketing-methods-training | bss:subdomain/service-catalog-service-levels | Approved review outcome (methods to keep or revise) to be reflected in the service catalog offer (stage 2 to stage 4); also the listing of a published method (bss:journey/marketing-method-lifecycle, stage 5) |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/marketing-methods-training | Method need taken in through Service request intake (bss:journey/marketing-method-lifecycle, stage 1) |
| `bss-service-management-1` | bss:subdomain/marketing-methods-training and bss:subdomain/business-analytics-methods-training | bss:subdomain/service-catalog-service-levels | The reviewed methods and training offer (kept, revised or retired), needed to bring the offer's service levels into step (journey stage 2 to stage 4); between domains only agreed messages cross. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Advertising and marketing-consent law a marketing method must carry (truth in advertising, commercial email and telemarketing consent, endorsements) | US federal and the states involved (not listed); then Canada federal and provincial | regulator texts and guidance, e.g. FTC (US) and the Canadian anti-spam and privacy regulators |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-marketing-analytics-enablement-1` | How far marketing methods and templates carry the corporate brand's usage rules is not decided (gap in bss:journey/marketing-method-lifecycle stage 4, needs agreement from mgmt-strategy-governance); the Management journey mgmt:journey/corporate-brand-change uses this library at stage 2 ('Design of the change') for the corporate brand itself, while the BSS policy and the Management domain map keep the corporate brand with the Management Team. Not a contradiction in text, but the two maps do not say what the library contributes to a corporate brand change. Would change: none of journey stages, owner or outcome for this capability; park in ontologies/management/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Which role decides to retire a method (role question; candidate Marketing methods steward) | ontologies/management/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The rows 'marketing methods, training' Out to the team, to Product Teams (PT map: Marketing) and to the Management Team (Mgmt map: Brand & corporate communications), have no cross-domain contract; none written because this journey carries neither hand-over | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The policy bss:catalog/policy/marketing-and-analytics-methods-and-training-only does not list bss:capability/marketing-method-library in its graph_nodes; not edited in this run | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The existing error bss.undecided.method-check-before-publication is worded for analytics methods only; it is reused here for the advertising, consent and privacy stage before publication of a marketing method, so its meaning should be widened to 'a marketing or analytics method' | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | What the domain's scheduled review point is (how often, set by whom) | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether the advertising, consent and privacy stage (marketing lifecycle stage 3) is a condition of publication | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Where this library ends and Marketing template provision and Market and competitor research methods begin | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether the Technical Team uses the marketing methods (no context-map row) | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | What a service level promises (time to respond, time to finish, other) and its values; none is recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | What happens to the offer's service level when the review retires or revises a method. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Whether the capacity planned in stage 3 binds the service level set in stage 4 or only informs it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | How teams are told that a service level changed; no capability covers announcing catalog changes. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | No cross-domain contract realizes the row 'Service catalog & service levels / service agreements / Two-way'; the agreements sit in Shared services management, so it belongs on the Management side. | ontologies/management/domain-models/domain-map.md |
| `bss-service-management-1` | The Management row carries 'service agreements' and the Technical row 'service catalog'; neither names service levels, so whether those teams read published levels through them is not recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | How Product Teams, as customers, are heard on service levels beyond satisfaction feedback (gap in mgmt:journey/service-agreement-lifecycle, stage 4). | ontologies/management/domain-models/domain-map.md |
| `bss-service-management-1` | Who holds the Service catalog owner role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
