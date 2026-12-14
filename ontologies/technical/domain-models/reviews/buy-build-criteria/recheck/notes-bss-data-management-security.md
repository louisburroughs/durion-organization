# Recheck notes: Data Management & Security (core), 14 December 2026

33 tool designs. Before: 28 buy, 3 build, 2 provider_handover. After: 19 open_source, 5 buy, 4 buy_and_extend, 3 build, 2 provider_handover. 1 question for The Board.

| capability | was | now | reason |
| --- | --- | --- | --- |
| access-provisioning | buy | buy | Identity and access management is in the specialist-service class (input 5); a hosted identity product is a normal choice, with exit plan. |
| access-review | buy | buy | Same class, same product. |
| access-revocation | buy | buy | Same class, same product. |
| identity-lifecycle-management | buy | buy | Same class, same product. |
| privileged-access-register | buy | buy | Same class; privileged access is where threats move fastest. |
| breach-notification | provider_handover | provider_handover | Breach notification is legal judgement under shifting law; outside counsel through Legal. Matches graph provider third-party. |
| security-testing | provider_handover | provider_handover | Specialist outside expertise; graph provider third-party. |
| business-data-ownership-assignment | buy | open_source | Open-source data catalog Durion runs; a full SaaS would hold core governance records and add a subscription. |
| data-catalog-maintenance | buy | open_source | Same catalog platform. |
| data-classification | buy | open_source | Same catalog platform. |
| data-quality-management | buy | open_source | Same catalog platform plus open-source quality tooling. |
| personal-data-inventory | buy | open_source | Built on the same catalog; records only, no legal judgement. |
| data-loss-recovery-support | buy | open_source | Recorded in the open-source incident and case platform. |
| out-of-hours-security-response | buy | open_source | Open-source incident and on-call platform. |
| post-incident-review | buy | open_source | Same incident platform. |
| security-incident-escalation | buy | open_source | Same incident platform. |
| security-incident-response | buy | open_source | Same incident platform. |
| security-monitoring | buy | open_source | Open-source detection and log platforms; not in the specialist class (see question). |
| vulnerability-tracking | buy | open_source | Open-source scanners and tracker reading public feeds; not in the specialist class. |
| privacy-requirements-publication | buy | open_source | Shared open-source publishing platform; legal content from outside counsel via Legal. |
| retention-schedule-management | buy | open_source | Same publishing platform, linked to the hold register; legal periods from counsel. |
| security-awareness-guidance | buy | open_source | Same publishing platform plus own answering layer. |
| security-policy-and-standards | buy | open_source | Same publishing platform. |
| vendor-security-requirements | buy | open_source | Same publishing platform. |
| subscription-end-data-handling | buy | open_source | Same publishing platform; content depends on contract and state law, from counsel via Legal. |
| restricted-repository-management | buy | open_source | Open-source document store with access control, so restricted records stay in Durion's hands. |
| data-protection-impact-checks | buy | buy_and_extend | Thin request and workflow platform with Durion's own check steps; counsel via Legal where law decides. |
| privacy-request-handling | buy | buy_and_extend | Thin workflow platform plus the catalog to locate data; counsel via Legal where needed. |
| security-risk-assessment | buy | buy_and_extend | Thin request desk platform with Durion's rating steps. |
| policy-non-conformance-handling | buy | buy_and_extend | Thin register or case platform, shared with a risk register if Risk and Compliance picks one. |
| legal-hold-handling | build | build | Small register that must reach every holder of records; distinctive; cheap to build now. |
| records-disposal | build | build | Small deterministic check on the hold register. |
| records-production | build | build | Collect and log only; what must be produced is legal judgement with Legal. |

## Questions for The Board

**Q1. Should security monitoring and vulnerability tracking join the specialist-service class?** The input names identity and access management because threats move fast; monitoring and vulnerability work is the same kind of fast-moving work.
- A. No: keep open-source platforms Durion runs (as now).
- B. Yes: a full-featured hosted product becomes a normal choice, with exit plan.
- C. Only monitoring (detection), not tracking.

Recommendation: A for now. The class is meant to be narrow, and open-source tools are mature here; revisit if Durion's team cannot keep detection current.

## Cross-team points

- The same open-source publishing platform serves nine capabilities here and likely many in other domains; Component sourcing (Technical) should pick one shared platform. One incident and case platform serves seven here; one data catalog serves six.
- The identity product is also named for the Management workplace access and devices application (granting a new employee's access is an open conflict between Identity & access management and Workplace technology). Needs agreement from `mgmt-shared-operations`.
- The request desk (data-protection-impact-checks, security-risk-assessment, security-testing) is shared Business Support infrastructure; other Business Support domain agents may choose differently.
- The enterprise risk register belongs to `mgmt-risk-compliance`; policy-non-conformance-handling should share it if chosen.
- Anything depending on privacy, breach or retention law: counsel is instructed through `bss-legal`; Durion systems hold only the hand-over, result and rules with source and jurisdiction.
- Procurement keeps the subscription register; the five IAM buys are the only new full-featured subscriptions from this domain.

## Proposals

- Proposal: treat the open-source incident platform, data catalog, publishing platform, and document store as four shared Business Support components, each with one build-or-buy record, rather than 33 separate decisions. Builds on the Board's remark that decisions are per component. Adoption needs Component sourcing's agreement.
- Proposal: for privacy, mark data-protection-impact-checks, privacy-request-handling, privacy-requirements-publication and breach-notification as "needs legal judgement" for rule F3, confirmed by this domain. Not for retention scheduling, whose periods come from counsel but whose tool only records.
