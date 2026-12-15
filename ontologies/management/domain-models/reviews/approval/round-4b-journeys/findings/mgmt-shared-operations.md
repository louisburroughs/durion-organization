# mgmt-shared-operations: round 4b findings

Source abbreviations: SO n = `ontologies/management/domain-models/decisions-steward-survey.md`, row "Shared Operations n"; RC 19 = same file, "Risk & Compliance other 19"; Conflict 13 = same file, "Conflict 13".

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| mgmt:journey/technical-standard-approval | 2 | 6 | SO 2 | Remove the gap: Product Teams are heard through the Technical Team's proposal, with no separate Standards consultation. |
| mgmt:journey/technical-standard-approval | 4 | 6 | SO 1 | Remove the gap: a standard is decided by Management Team consensus with the CTO's agreement. |
| mgmt:journey/standard-exception-request | 3 | 6 | SO 3 | Remove the gap: a security-policy shortfall goes as an exception request to Business Support's Security policy & risk, and a legal obligation cannot be excepted. |
| mgmt:journey/standard-non-conformance | 4 | 6 | SO 3 | Remove the gap: a team that cannot correct asks Standards for an exception, the risk is registered and the standard applies meanwhile. |
| mgmt:journey/mandatory-cross-team-change | 2 | 6 | SO 4 | Remove the gap: the declaration is taken by Management Team consensus, only on a recorded decision. |
| mgmt:journey/mandatory-cross-team-change | 2 | 2 | SO 4; decision mgmt-072 (same pattern in supplier-exit) | On stage 2 add `mgmt:capability/consensus-decision-making`. |
| mgmt:journey/mandatory-cross-team-change | 2 | 3 | SO 4; Conflict 13 | Add roles `mgmt:role/management-consensus-facilitator` and `mgmt:role/compliance-officer` (Compliance declares a change from a legal obligation). |
| mgmt:journey/mandatory-cross-team-change | 7 | 6 | RC 19; SO 3 | Narrow the gap. Old: "What happens when a team misses the date (cover, exception, escalation) is not set in the domain map." New: "What follows when a team misses the date with no later date or exception granted is not set." (A later date goes to Shared services management unless the date comes from a legal obligation; an exception goes to Standards.) |
| mgmt:journey/regulatory-requirement-to-standard | 5 | 3 | Conflict 13 | Add role `mgmt:role/compliance-officer`: a change that comes from a legal obligation is declared by Compliance and published by Shared services management. |
| mgmt:journey/service-performance-review | 3 | 6 | SO 11 | Remove the gap: improvements are proposals the providing team adopts or declines by its own consensus; a decline is recorded for follow-up and lasting shortfalls feed an agreement change. |
| mgmt:journey/workplace-leaver-recovery | 6 | 6 | `decisions-steward-survey.md` C-20; SO 14 | Narrow the gap. Old: the full text. New: "When a device counts as not returned is policy content (Q-074)." The rest is settled by C-20 and SO 14. |
| mgmt:journey/workplace-leaver-recovery | 7 | 6 | SO 14 | Remove the gap: no licence is released or device wiped until the legal hold check clears. |
| mgmt:journey/corporate-system-access-request | 1 | 6 | SO 12; SO 13 | Remove the gap: the owning function confirms access, and payroll, finance or billing access is approved and granted in Business Support's Identity & access management. |
| mgmt:journey/internal-system-lifecycle | 1 | 2 | SO 12 | On stage 1 add `bss:capability/data-protection-impact-checks`: requirements are stated before sourcing with a security and data check. |
| mgmt:journey/corporate-purchase | 2 | 2 | SO 6 | On stage 2 add `mgmt:capability/supplier-risk-and-exit-planning` and `bss:capability/vendor-security-requirements`: these checks are conditions of signature. |
| mgmt:journey/corporate-vendor-lifecycle | 2 | 2 | SO 6 | On stage 2 add `mgmt:capability/supplier-risk-and-exit-planning` and `bss:capability/data-protection-impact-checks` (the supplier-risk and privacy checks). |
| mgmt:journey/shared-vendor-contracting | - | 4 | SO 6; SO 7 | Description. Old: "Takes a vendor the Technical Team selected for every product, such as the billing provider, to a contract Procurement holds and a relationship it owns." New: "Takes a vendor the Technical Team recommends for every product, such as the billing provider, to a contract Procurement holds and a relationship it owns, or back to the Technical Team if a check fails or the vendor will not sign." Trigger: "selects" becomes "recommends". Outcome: add "or the vendor is returned to the Technical Team with reasons." |
| mgmt:journey/shared-vendor-contracting | 2 | 3 | SO 5 | Add role `mgmt:role/chief-technology-officer`: the CTO must agree the risk assessment and exit plan. |
| mgmt:journey/supplier-exit | 1 | 3 | SO 5 | Add role `mgmt:role/chief-technology-officer`, for the same reason. |
| mgmt:journey/spend-overview-cycle | 1 | 4 | SO 8 | The overview comes from Payables' records with no new duty on teams. Remove `pt:capability/product-purchasing`, `pt:capability/team-vendor-management` and role `pt:role/team-purchasing-coordinator`. New stage name: "Collection of payments, including team purchases, from Payables' records." Needs agreement from `pt-finance`. |

Not flagged: *Gaining and keeping a certification*, stage 5, has no role. Decision 14 in `decisions-steward-survey.md` keeps that stage with no roles and parks its roles.

No other findings: I consent to the rest.
