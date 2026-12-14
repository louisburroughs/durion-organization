# Recheck notes: People Enablement (bss:domain/people-enablement), class supporting

Reviewed 14 December 2026 against the buy-or-build criteria. Only `realization` and `realization_note` were changed in the 14 tool designs.

| capability | was | now | reason |
| --- | --- | --- | --- |
| applicant-record-keeping | buy | open_source | Candidate personal data; keep it in a platform Durion runs (criteria 3, 4, 5). |
| application-intake | buy | open_source | Same applicant tracking platform. |
| external-training-programme-sourcing | buy | open_source | Low-volume request flow; shared open-source service desk. |
| hiring-and-interviewing-training | buy | open_source | Supporting domain; open-source publishing platform, own release behaviour on top. |
| non-hire-record-disposal | buy | open_source | Deterministic rule inside the same applicant platform; schedule comes from Records management and retention. |
| onboarding-and-feedback-materials | buy | open_source | Same publishing platform. |
| people-practice-materials-feedback | not_decided | open_source | Form and comment features of the publishing platform. |
| preliminary-candidate-screening | buy | open_source | Pipeline of the applicant platform plus Durion's own filtering; human reviews. |
| recruiting-partner-engagement-support | manual | manual | Low-volume human help; no component. |
| recruiting-partner-performance-review | buy | open_source | Reporting on screening records already in the applicant platform. |
| recruiting-partner-search | not_decided | build | Small AI-assisted shortlist; no platform fits. |
| role-and-pay-framework-alignment | build | build | Distinctive check against the Management Team's frameworks; small. |
| screening-criteria-definition | buy | open_source | Criteria per role kept in the applicant platform. |
| training-provider-review | not_decided | open_source | Results kept on the service desk and publishing platform. |

Before: 9 buy, 3 not_decided, 1 build, 1 manual. After: 11 open_source, 2 build, 1 manual.

## Questions for The Board

None.

## Cross-team points

- The applicant platform is one component for five capabilities; it holds applicant personal data, so `bss-data-management-security` (privacy, retention) should confirm the data-handling checks. Needs agreement from `bss-data-management-security`.
- The shared service request desk is likely shared with other Business Support domains and is a Service Management matter.
- Retention and disposal rules come from Records management and retention; law behind them goes through Legal. Any recruiting-partner contract terms go to Legal.

## Proposals

- Treat the open-source applicant tracking platform, the open-source publishing platform and the service request desk as three shared components, each with one build-or-buy record. This is my invention for this recheck and is not adopted.
- `recruiting-partner-search` has no open-source platform looked for yet; the build-or-buy record should note that search (F4).
