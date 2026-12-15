# bss-legal: round 4b findings

Proposals only. Kind 3 rows add the accountable role (`owned_by` in the graphs) of a capability the stage already uses.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| bss:journey/contract-request-to-signature | 6 | 4 | `ontologies/business-support/domain-models/decisions-steward-survey.md` rows K-17, C-01 Terms, C-02 NDAs; BSS domain map, Contract support | Old: "Check against the delegated signature limits." New: "Check for signature: a purchase contract against the delegated signature limit, a customer contract for the team's own approval and standard terms." |
| bss:journey/contract-request-to-signature | 7 | 4 | same rows (C-01 Terms: non-standard terms go to the Management Team; C-02 NDAs: a contract with no purchase goes to the Management Team) | Old: "Signature within the limits or by the Management Team above them." New: "Signature under delegated authority, or by the Management Team for a purchase above the limit, non-standard customer terms or a contract with no purchase." |
| bss:journey/contract-request-to-signature | 6 | 3 | graphs, `owned_by` | Add roles `mgmt:role/corporate-secretary` (Signing authority register), `bss:role/service-catalog-owner` (Delegated limits publication), `pt:role/account-executive` (Contract signature routing) |
| bss:journey/contract-request-to-signature | 7 | 3 | graphs, `owned_by` | Add role `mgmt:role/chief-executive-officer` (Above-limit contract signature). The stage's gap stays: the accountable role is not necessarily the signer. |
| bss:journey/contract-request-to-signature | 8 | 3 | graphs, `owned_by` | Add role `mgmt:role/corporate-secretary` (Corporate records keeping) |
| bss:journey/contract-renewal-renegotiation-termination | 5 | 3 | graphs, `owned_by` | Add role `mgmt:role/chief-executive-officer` (Above-limit contract signature) |
| bss:journey/contract-template-upkeep | 2 | 3 | graphs, `owned_by` | Add role `bss:role/regulatory-advisor` (Outside counsel engagement) |
| bss:journey/contract-ending-on-product-retirement-or-sale | 2 | 3 | graphs, `owned_by` | Add role `pt:role/continuity-steward` (Key dependency tracking) |
| bss:journey/contract-ending-on-product-retirement-or-sale | 5 | 3 | graphs, `owned_by` | Add role `mgmt:role/chief-executive-officer` (Above-limit contract signature) |
| bss:journey/contract-ending-on-product-retirement-or-sale | 6 | 3 | graphs, `owned_by` | Add role `pt:role/continuity-steward` (Product handover) |
| bss:journey/compliant-path-design | 6 | 3 | graphs, `owned_by` | Add role `mgmt:role/standards-steward` (Standards exception and non-conformance handling) |
| bss:journey/legal-obligation-tracking | 5 | 3 | graphs, `owned_by` | Add roles `mgmt:role/shared-services-agreement-owner` (Mandatory cross-team change coordination), `pt:role/work-coordinator` (Mandatory change planning) |
| bss:journey/dispute-case-support | 3 | 3 | graphs, `owned_by` | Add role `bss:role/regulatory-advisor` (Dispute case support) |
| bss:journey/dispute-case-support | 5 | 3 | graphs, `owned_by` | Add role `bss:role/regulatory-advisor` (Dispute case support) |
| bss:journey/outside-counsel-engagement | 2 | 3 | graphs, `owned_by` | Add role `bss:role/vendor-relationship-advisor` (Vendor selection guidance) |
| bss:journey/ip-registration | 2 | 3 | graphs, `owned_by` | Add role `bss:role/regulatory-advisor` (Outside counsel engagement) |
| bss:journey/open-source-licence-clearance | 3 | 3 | graphs, `owned_by` | Add role `tech:role/sourcing-analyst` (Licence clearance record keeping) |

Not checked: the owners of Data classification, Vendor security requirements, Privacy requirements publication, Security policy and standards, IP recording, Licence clearance recording, Open-source licence advice and Team vendor management; the consent round can confirm them. No gap in these 17 journeys is settled by a recorded decision.

No other findings: I consent to the rest.
