# Recheck notes: Service Management (bss:domain/service-management), class supporting

| capability | was | now | reason |
| --- | --- | --- | --- |
| delegated-limits-publication | buy | open_source | A page in the shared open-source catalog and desk platform; limits are set elsewhere, so no legal judgement. |
| demand-and-capacity-planning | not_decided | build | Small analysis over Durion's own usage records, human-approved; cheap to build with AI assistance. |
| service-catalog-publication | buy | open_source | Supporting domain; the catalog is Business Support's own data and should not sit in a full SaaS. |
| service-level-definition | buy | open_source | Settings in the same platform. |
| service-level-performance-reporting | buy | open_source | The platform's reporting plus Durion's layout on top. |
| service-request-intake | buy | open_source | A request desk is the core of the platform; adopt an open-source one Durion runs. |
| service-satisfaction-measurement | buy | open_source | Open-source survey engine or the desk's rating step. |
| service-usage-recording | buy | build | Small, deterministic, fed from the desk; keeps usage data in Durion's hands. |
| team-usage-reporting | buy | build | Small deterministic report over usage records. |

Before: 8 buy, 1 not_decided. After: 6 open_source, 3 build.

## Questions for The Board

None.

## Cross-team points

- Six capabilities share one open-source service catalog and request desk platform. Choosing it is a platform choice for Component sourcing (`tech` Architecture & Standards); if none fits, the fallback is `buy_and_extend`.
- Usage recording and reporting rely on the desk exposing request records. Needs agreement from the Technical Team's Component sourcing.
- Financial Advisory's profit and pricing limits feed the delegated limits; this domain only publishes them.

## Proposals

- Treat the six open-source capabilities as one application (one platform, one deployment) in the build-or-buy record, as the criteria advise reading per application.
