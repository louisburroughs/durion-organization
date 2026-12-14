# Recheck notes: Human Resources (generic class), 14 December 2026

40 tool designs. Before: 30 buy, 5 manual, 3 provider_handover, 1 build, 1 not_decided. After: 22 open_source, 9 provider_handover, 6 build, 3 manual, 0 buy, 0 buy_and_extend, 0 not_decided.

Common reasoning: HR data is personal data Durion should hold itself, and HR is generic work, so the default is an open-source platform Durion runs (one people platform, one case platform, one survey platform, one document-publishing platform, one workflow platform), not a hosted full-featured product. Work resting on employment, tax or benefits law goes to outside experts through Business Support Legal.

| capability | was | now | reason |
| --- | --- | --- | --- |
| advancement-outcome-intake | buy | build | Small intake, cheap to build, no new subscription. |
| aggregate-people-risk-reporting | buy | build | Distinctive aggregate view; never individual data. |
| benefits-administration | buy | open_source | Open-source HR platform module; hand-over to providers stays. |
| benefits-programme-design | provider_handover | provider_handover | Third-party; benefits and employment expertise. |
| bonus-payout | buy | build | Small Durion-specific step feeding the payroll provider. |
| collective-separation-measures | manual | provider_handover | Notice duties under employment law; counsel advises, people run it. Graph provider is in-house. |
| complainant-protection-and-support | manual | manual | Human-only. |
| complaint-intake | buy | open_source | Sensitive data stays in Durion's hands; open-source case platform. |
| complaint-investigation | buy | open_source | Same case platform. |
| conditions-of-employment-publication | buy | open_source | Open-source document publishing. |
| corrective-outcome-decisions | manual | manual | Human-only. |
| employee-hr-enquiries | buy | open_source | Open-source help desk or knowledge base plus Durion's AI answering. |
| employee-record-keeping | buy | open_source | Core personal data; open-source HR platform Durion runs. |
| employment-agreements | buy | provider_handover | Agreement terms are legal judgement, differ by state; counsel supplies templates. |
| employment-eligibility-verification | not_decided | provider_handover | Federal law that shifts; counsel sets the procedure through Legal. |
| engagement-measurement | buy | open_source | Open-source survey platform. |
| exit-feedback-collection | buy | open_source | Same survey platform. |
| governance-report-handling | buy | open_source | Same case platform. |
| hiring-procedures | buy | open_source | Open-source document publishing. |
| hr-payroll-system-configuration | buy | open_source | Configuration of the chosen open-source HR platform. |
| leave-administration | buy | open_source | HR platform leave module; state leave law from experts. |
| new-hire-intake | buy | open_source | Open-source onboarding workflow. |
| offboarding | buy | open_source | Open-source workflow platform. |
| offer-of-employment | buy | open_source | Same platform as intake; legal terms from the agreement templates. |
| outplacement-support | provider_handover | provider_handover | Third-party provider. |
| pay-and-reward-decisions | buy | build | Small, distinctive, deterministic check against published rates. |
| payroll-processing | buy | provider_handover | Tax and wage law that shifts; outside payroll provider; Durion stays employer. |
| payroll-tax-withholding | buy | provider_handover | Tax law by year and state. |
| people-strategy | buy | open_source | Document published on the shared publishing platform. |
| pre-employment-background-check | provider_handover | provider_handover | Consumer-reporting and employment law; outside screener. |
| retention-risk-review | buy | build | Distinctive, sensitive; built in Durion's systems. |
| role-and-pay-frameworks | buy | open_source | Open-source document publishing. |
| role-competency-definition | buy | open_source | Same. |
| technical-team-placement | buy | open_source | Workflow on the shared workflow platform. |
| termination-decision | manual | manual | Human-only, reserved to Management. |
| termination-execution | buy | open_source | Checklist workflow; legal rules from experts. |
| time-recording | buy | open_source | HR platform time module, feeding payroll provider. |
| well-being-programmes | manual | provider_handover | Graph provider is third-party (F5). |
| workforce-planning | build | build | Distinctive; ties to portfolio and budget. |
| workplace-health-and-safety | buy | open_source | Open-source incident and case platform. |

## Questions for The Board

None.

## Cross-team points

- **Payroll provider** (payroll-processing, payroll-tax-withholding, bonus-payout, time-recording): the provider is a vendor Durion depends on; Procurement (`mgmt-shared-operations`) selects, holds the contract and the subscription register entry. The contract must say who carries which tax and wage duty, with Legal's advice (`bss-legal`). Needs agreement from both.
- **Shared platforms**: the five shared open-source platforms (people, case, survey, publishing, workflow) are components the Technical Team's Component sourcing should record once per application, not per capability. Publishing also serves Strategy & Governance and others (`mgmt-strategy-governance`, `mgmt-shared-operations`).
- **Outside experts through Legal**: employment agreements, eligibility, collective separation, benefits design and background checks need `bss-legal` to instruct outside employment counsel; who buys that counsel for HR is the open Business Support point.
- **Graph mismatch**: collective-separation-measures and employment-agreements, employment-eligibility-verification and payroll-processing are `provider: in-house` in the graph but now `provider_handover`. Either the graph provider changes, or the choice is revisited (F5, `props.provider`; graph not touched here).
- **Access**: the HR platform's access grants depend on Business Support's Identity & access management choice.

## Proposals

- A single "people platform" (open-source HR information system) as the shared base for record keeping, leave, time, benefits, onboarding and configuration. Builds on the Board's inputs 2 and 3; adopting it needs Component sourcing's evaluation and a licence check by `bss-legal`. No product is named because none was evaluated.
