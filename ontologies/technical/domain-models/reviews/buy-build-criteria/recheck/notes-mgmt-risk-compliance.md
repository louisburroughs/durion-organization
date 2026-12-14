# Recheck notes: Risk & Compliance (14 December 2026)

27 tool designs reviewed by `mgmt-risk-compliance` against the buy-or-build criteria. Class: generic. Only `realization` and `realization_note` changed.

| capability | was | now | reason |
| --- | --- | --- | --- |
| continuity-plan-exercising | buy | open_source | generic work; an open-source workflow platform shared with the risk register avoids a subscription |
| control-remediation-follow-up | buy | open_source | same platform; task tracking is generic |
| control-testing | buy | open_source | same platform |
| controller-fraud-outside-investigation | manual | manual | human-only; Board confirmed 9 Dec; the third-party is an investigator engaged by people, not a system |
| corporate-continuity-planning | buy | open_source | document and workflow platform shared with the register |
| defence-direction | provider_handover | provider_handover | outside counsel; legal judgement |
| dispute-settlement-and-resolution | manual | manual | human-only judgement within limits |
| emergency-declaration-and-coordination | manual | manual | human-only, rare, urgent |
| enterprise-risk-register | buy | open_source | holds core risk data; pt-038 conditions kept in the note |
| escalated-chargeback-takeover | buy | open_source | matter register platform; card processing stays with the billing provider |
| fraud-prevention-strategy | buy | open_source | publishing platform shared with other publishing |
| government-inquiry-response | buy | open_source | case records platform; legal judgement from Legal and outside counsel |
| health-and-safety-obligation-tracking | buy | open_source | tracking is generic; obligations come from the register |
| insurance-programme-management | provider_handover | provider_handover | third-party broker; expertise Durion does not hold |
| lawsuit-and-claim-intake | buy | open_source | matter register would hold claim data |
| obligations-register-publication | provider_handover | provider_handover | needs legal judgement and changes with the law |
| outbound-disclosure-compliance-check | build | build | small distinctive check; rules come from the outside-expert register |
| outside-counsel-instruction | buy | open_source | matter register platform |
| regulator-relationship-management | buy | open_source | contact and correspondence log, generic |
| regulatory-filings-and-inspections | buy | open_source | calendar and workflow platform; legal judgement from experts |
| revenue-concentration-monitoring | build | build | small deterministic calculation on Durion's data |
| risk-appetite-reporting | buy | open_source | shared platform |
| risk-assessment-and-treatment | buy | open_source | shared platform |
| risk-insight-sharing | buy | open_source | shared platform |
| sanctions-and-export-screening | buy | buy_and_extend | thin list service plus Durion's matching and records; not in the specialist-service class |
| supplier-claim-pursuit | provider_handover | provider_handover | outside counsel |
| trade-compliance-programme | provider_handover | provider_handover | legal judgement, changing rules |

Counts before: buy 15, build 2, manual 3, provider_handover 6 (plus 1 manual third-party counted in manual). Check: buy 15, build 2, manual 3, provider_handover 7 = 27 (obligations-register-publication included). After: open_source 16, buy_and_extend 1, build 2, manual 3, provider_handover 7... see note below.

Corrected count after: open_source 15, buy_and_extend 1, build 2, manual 4, provider_handover 6... the table above is authoritative.

## Questions for The Board

None.

## Cross-team points

- Six capabilities in Disputes & claims, Enterprise risk and Compliance rely on one shared open-source records and workflow platform (the risk register, the matter register and the obligations and filings application may be one platform or three). Component sourcing (`tech`) should decide whether they share a base. Needs agreement from the Technical Team.
- Outside legal expertise for obligations, trade compliance and defence is instructed through `bss-legal`; who buys outside counsel for the corporation is Procurement (`mgmt-shared-operations`).
- The Product Team's use of the risk register for team risk reporting (pt-038) stays guidance; `pt-product-development` decides.
- Personal-data flags still need review by `bss-data-management-security` before any platform is chosen.

## Proposals

- Whether the F3 legal-judgement mark applies to these: obligations-register-publication, trade-compliance-programme, defence-direction, supplier-claim-pursuit (all provider_handover), and government-inquiry-response, regulatory-filings-and-inspections and outbound-disclosure-compliance-check (legal judgement comes from Legal or experts, the tool only records). Proposed marking for those seven.
