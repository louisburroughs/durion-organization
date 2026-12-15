# Recheck notes: Legal (bss:domain/legal), class generic, 14 December 2026

Only `realization` and `realization_note` were changed in each of the 21 tool designs.

| capability | was | now | reason |
| --- | --- | --- | --- |
| compliant-path-design | provider_handover | provider_handover | Legal judgement; outside expert through Legal. |
| contract-drafting | provider_handover | provider_handover | Legal judgement. |
| contract-ending-and-transfer-support | provider_handover | provider_handover | Legal judgement. |
| contract-negotiation-support | provider_handover | provider_handover | Legal judgement. |
| contract-obligation-advice | provider_handover | provider_handover | Legal judgement. |
| contract-template-maintenance | provider_handover | provider_handover | Clause wording is legal judgement and the law shifts; Durion only stores templates. |
| delegated-contract-signing | buy | manual | Human-only; the signatory signs. Any signing record comes from the Signature routing platform. |
| dispute-case-support | provider_handover | provider_handover | Legal judgement. |
| ip-assignment-preparation | provider_handover | provider_handover | Legal judgement; Management Team approves. |
| ip-recording | buy | open_source | Record-keeping, not legal judgement; open-source records platform plus Durion's rules; no new subscription. |
| ip-registration-preparation | provider_handover | provider_handover | Needs IP legal expertise. |
| legal-awareness-training | provider_handover | provider_handover | Legal content from an outside expert; publishing uses the shared platform. |
| legal-constraint-explanation | provider_handover | provider_handover | Legal judgement. |
| legal-hold-requests | provider_handover | provider_handover | What a hold covers is legal judgement; the hold record is Records management and retention's. |
| legal-obligation-tracking | provider_handover | provider_handover | Whether a change in law binds Durion is legal judgement. |
| licence-clearance-recording | buy | open_source | Deterministic record-keeping; same platform as IP recording. |
| off-boarding-process-development | buy | open_source | Process work; open-source document and publishing platform. |
| open-source-licence-advice | provider_handover | provider_handover | Graph says third-party; advice outside the pre-cleared list is legal judgement. |
| outside-counsel-engagement | buy | open_source | Engagement tracking, not legal judgement; open-source request and workflow platform. |
| signature-routing | buy | buy_and_extend | Thin e-signature service via published interfaces; limit check and routing built by Durion; records exportable. |
| trade-compliance-advice | provider_handover | provider_handover | Legal judgement; rules shift. |

Counts: before 15 provider_handover, 6 buy. After 15 provider_handover, 4 open_source, 1 buy_and_extend, 1 manual, 0 buy.

## Questions for The Board

None.

## Cross-team points

- **Records platform:** ip-recording and licence-clearance-recording assume one open-source records platform. Legal-hold records belong to `bss-data-management-security` (Records management and retention).
- **Request desk and publishing platform:** outside-counsel-engagement, off-boarding-process-development and legal-awareness-training lean on Business Support's shared request and publishing platforms. This depends on `bss-service-management` and the Technical Team's choice. Needs agreement from them.
- **Signature routing:** the corporate records and signing application involves `mgmt-shared-operations` (Procurement and subscription register) if a thin e-signature service is a subscription.
- **Outside legal services:** who buys those Business Support uses for Product Teams stays open (Business Support budget or Procurement); needs `mgmt-shared-operations`.
- **open-source-licence-advice:** mode is ai-autonomous but provider is third-party; the graph's mode and provider disagree. Not changed here.

## Proposals

- Treat a lookup on the pre-cleared licence list as in-house deterministic work, with the hand-over only for licences off the list. Needs a graph change (provider) and agreement from the Technical Team.
