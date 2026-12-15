# mgmt-risk-compliance: round 4b findings

Proposals only. Decision files: MDS = `ontologies/management/domain-models/decisions-steward-survey.md`, PDS = `ontologies/product-team/domain-models/decisions-steward-survey.md`, DM = `ontologies/management/domain-models/domain-map.md`.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| mgmt:journey/enterprise-risk-reporting-cycle | 1 | 6 | PDS rows R-26 and R-34: the Work coordinator sends a Product Team's risk report | Remove the gap ("Which Product Team role sends delivery and product risk..."). `pt:role/work-coordinator` already sits on the stage and owns `pt:capability/team-risk-reporting`. |
| mgmt:journey/ai-agent-risk-reporting | 3 | 2 | DM, Enterprise risk scope: each Product Team reports its own AI agents' risk in its one risk report per cycle; graph edge `pt:capability/production-ai-agent-oversight` precedes `pt:capability/team-risk-reporting` | On stage 3, add `pt:capability/team-risk-reporting`. |
| mgmt:journey/ai-agent-risk-reporting | 3 | 3 | PDS R-26 (Work coordinator sends, SRE contributes); `owned_by` edges in the Product Team graph | Add role `pt:role/work-coordinator`, the owner of team-risk-reporting, and role `pt:role/site-reliability-engineer`, the owner of production-ai-agent-oversight. |
| mgmt:journey/ai-agent-risk-reporting | 3 | 6 | PDS R-26 and R-34 | Remove the gap ("Who in a Product Team reports its AI agents' risk..."). |
| mgmt:journey/cross-team-emergency | 2 | 3 | MDS R-15: the Continuity and emergency coordinator declares; binding decisions stay with the CEO and CTO | Remove role `mgmt:role/chief-executive-officer` from stage 2, since declaring is not the CEO's step. |
| mgmt:journey/cross-team-emergency | 2 | 6 | MDS R-15 | Narrow the gap. Old: "The criteria for declaring and who in the Management Team may declare are not recorded; Governance defines the reserved authority." New: "The criteria for declaring are not recorded; Governance defines the reserved authority." |
| mgmt:journey/cross-team-emergency | 3 | 4 | DM, Decisions from review, row on emergencies that cannot wait (steward survey Risk & Compliance 1): the CEO or the CTO decides, by the emergency's domain, for its duration only; MDS R-15 | Stage 3 carries the binding decisions but names neither the CEO nor the CTO. Add roles `mgmt:role/chief-executive-officer` and `mgmt:role/chief-technology-officer`. |
| mgmt:journey/insurance-claim | 4 | 2 | Journey's own outcome: "any recovery is recorded"; DM, Enterprise risk holds insurance | Stage 4 recovers money from the insurer but uses only the dispute and accounting capabilities. Add `mgmt:capability/insurance-programme-management`. |
| mgmt:journey/control-testing-cycle | 3 | 6 | MDS Risk & Compliance 9; the edge `mgmt:capability/certification-and-external-audits` precedes `mgmt:capability/control-remediation-follow-up` now exists in the Management graph (open-register-2 apply, item 93) | Remove the gap ("...no capability edge carries them yet"). |
| mgmt:journey/government-inquiry-response | 6 | 6 | MDS Risk & Compliance 13 and P-24: the Disputes and claims role decides inside the delegated limit, the CEO between, the board above the material figure | Remove the gap. The missing limit values are already a gap at stage 6 of `mgmt:journey/lawsuit-defence`. |
| mgmt:journey/government-inquiry-response | 6 | 3 | MDS P-24 | The stage uses `mgmt:capability/dispute-settlement-and-resolution` but not the role that decides inside the limit. Add role `mgmt:role/disputes-and-claims-coordinator` (label "Disputes and claims lead"). |
| mgmt:journey/supplier-or-third-party-claim | 3 | 6 | MDS Risk & Compliance 13 and P-24 (the same route covers pursuing a claim; open-register-2 item 91 shows the route is settled and only the limit value is open) | Remove the gap ("Who decides whether a claim is worth pursuing is not recorded."). |
| mgmt:journey/escalated-chargeback | 1 | 2 | PDS Go-to-Market 16 and pt2-034: chargeback evidence comes from `pt:capability/customer-contract-register` (operation hand-over-chargeback-evidence) | On stage 1, add `pt:capability/customer-contract-register`. |
| mgmt:journey/escalated-chargeback | 1 | 3 | `owned_by` edge in the Product Team graph: the Account executive owns the customer contract register | Add role `pt:role/account-executive`. |
| mgmt:journey/escalated-chargeback | 1 | 6 | PDS Go-to-Market 16 and pt2-034 | Remove the gap ("Who in a Product Team supplies chargeback evidence..."). |
| mgmt:journey/sanctions-screening | 2 | 2 | No recorded decision puts billing in screening. MDS Q-032 sends screening results to Sales & customer contracts. | Remove `mgmt:capability/billing-operations` from stage 2, unless `mgmt-finance-investor-relations` shows the reason it was added (needs agreement from `mgmt-finance-investor-relations`). |

Notes, not flags. The R-15 row and the domain-map row on emergencies differ slightly: R-15 says "the CEO and CTO" and the domain map says "by the emergency's domain". Either reading supports adding both roles to stage 3.

No other findings: I consent to the rest.
