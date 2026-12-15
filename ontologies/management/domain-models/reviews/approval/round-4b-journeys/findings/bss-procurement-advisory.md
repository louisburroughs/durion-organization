# bss-procurement-advisory: round 4b findings

Proposals only. Each row cites the recorded decision or graph edge it rests on.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| bss:journey/purchase-advice | 3 | 6 | `ontologies/business-support/domain-models/decisions-steward-survey.md`, Procurement Advisory 4: teams reach the Technical Team's build-or-buy evaluation and vendor and licence assessment by service request | Remove the gap. |
| bss:journey/purchase-advice | 6 | 3 | BSS graph: `bss:capability/delegated-limits-publication` `owned_by` `bss:role/service-catalog-owner` | Add role `bss:role/service-catalog-owner`. |
| bss:journey/vendor-selection-advice | 1, 2 | 1 | BSS decisions, bss3-021: `vendor-security-requirements` `precedes` `vendor-selection-guidance` and is `parallel_with` `data-protection-impact-checks`; Data Management & Security 12: the checks come before the team's choice | On stage 1, remove `bss:capability/vendor-selection-guidance` (keep `bss:capability/sourcing-options-advice`). Move stage 2 (Agreement of selection criteria) after stage 5, so the order is 1, 3, 4, 5, 2, 6. |
| bss:journey/vendor-selection-advice | 4 | 6 | BSS decisions, P-11 (bss3-058): a privacy check is on record when the contract involves personal data | Remove the gap. |
| bss:journey/vendor-selection-advice | 5 | 6 | `ontologies/management/domain-models/decisions-steward-survey.md`, Risk & Compliance 12: "a team's vendor is screened at selection on request to Compliance"; BSS decisions, P-11: compliance screening always | Remove the gap. |
| bss:journey/vendor-security-check | 1 | 3 | BSS graph: `bss:capability/vendor-security-requirements` `owned_by` `bss:role/security-risk-architect`; BSS decisions, R-11 (the Security risk architect signs off a vendor security check) | Add role `bss:role/security-risk-architect`. |
| bss:journey/recruiting-partner-sourcing-advice | 3 | 3 | Same edge as above | Add role `bss:role/security-risk-architect`. |
| bss:journey/vendor-failure-advice | 5 | 3 | BSS graph: `bss:capability/dispute-case-support` `owned_by` `bss:role/regulatory-advisor`; BSS decisions, R-07 (Contract counsel contributes where the claim concerns a contract) | Add role `bss:role/regulatory-advisor`. Keep Contract counsel. |
| bss:journey/over-limit-purchase-advice | 3 | 6 | BSS decisions, R-05 (bss5-072) and bss5-049. The gap text only restates those decisions: the CEO decides, the Corporate secretary records and returns, the Financial controller has left, and the stage uses `above-limit-purchase-decision` with `above-limit-contract-signature` beside it | Remove the gap. The stage already matches the decisions. |
| bss:journey/buying-rule-change-propagation | 1 | 3 | Management graph: `mgmt:capability/delegated-limit-setting` `owned_by` `mgmt:role/governance-rules-steward` (that role holds the outside-buying limits). R-05 removed the Financial controller from the matching above-limit stage | Replace `mgmt:role/financial-controller` with `mgmt:role/governance-rules-steward`. Needs agreement from `mgmt-strategy-governance` and `mgmt-finance-investor-relations`. |

Gaps left open on purpose. No recorded decision settles them:

- the outside-buying limits (purchase-advice stage 6, over-limit stage 1). Procurement Advisory 2 only lets the journey go on with "not given, values missing";
- acceptable vendor evidence (vendor-security-check stage 2). P-13 covers only the light check;
- whether the team or Management pursues a claim against a team's own vendor (vendor-failure stage 5). Legal 7 does not say;
- the security-incident condition (vendor-failure stage 2);
- the missing capability for guidance upkeep (procurement-guidance-upkeep stage 2);
- an inventory of each team's vendors (buying-rule-change stage 4).

No other findings: I consent to the rest.
