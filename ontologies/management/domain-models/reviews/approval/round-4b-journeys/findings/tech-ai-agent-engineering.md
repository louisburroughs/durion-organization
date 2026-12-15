# tech-ai-agent-engineering: round 4b findings

Proposals only. Sources are rows of `ontologies/technical/domain-models/decisions-steward-survey.md` (AAE = AI & Agent Engineering).

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| tech:journey/agent-action-trail-tooling-release | 3, 4 | 1 | AAE 6: the trail is fitted to the monitoring tooling "only after sandbox demonstration and release" | Move stage 4 (Sandbox demonstration and release) before stage 3 (Fitting to the monitoring tooling). |
| tech:journey/agent-action-trail-tooling-release | 4 | 2 | AAE 8 (amended): the owning capability approves build and release; AAE 1: every released version goes into the one register | On stage 4 add `tech:capability/agent-action-trail-tooling` and `tech:capability/recommendation-and-adoption-register`; add role Agent tooling engineer. |
| tech:journey/generator-language-validation | 3, 4 | 1 | AAE 9 (the recommendation requires the licence checks; same rule applied to a contributed generator) | Move stage 4 (Licence check of the contributed generator) before stage 3 (Report of differences or recommendation). |
| tech:journey/off-boarding-automation-release | 7 | 2 | AAE 8 (amended) and AAE 1 | On stage 7 add `tech:capability/customer-off-boarding-automation-tooling` (owning capability approves the release) and `tech:capability/recommendation-and-adoption-register`; remove `tech:capability/adoption-documentation` from stage 7, since stage 8 already uses it. |
| tech:journey/off-boarding-automation-release | 7 | 5 | as above | Old: "Release and documentation for Product Teams." New: "Release and registration of the tools." |
| tech:journey/model-integration-provision | 3 | 6 | AAE 7 (with L4-25, The Board, 11 December 2026): Procurement holds a shared AI model provider contract, each team gets its own account under it; the first team holds the account until Procurement lists the vendor as shared | Remove the gap. |
| tech:journey/domain-agent-method-release | 6 | 6 | AAE 10: a method version must pass a trial and a missed-ambiguity test before approval; the gap restates that scope and asks nothing | Remove the gap. |

Note (not a flag): the gaps on `tech:journey/model-integration-provision` stage 6 and `tech:journey/model-change-notice` stage 2 (which products use which model, outside the adopted integrations) are not settled. Two recorded answers differ: `ontologies/business-support/domain-models/decisions-steward-survey.md` (Coaching & Advice 19) puts the record in the recommendation and adoption register, while `ontologies/product-team/domain-models/decisions-steward-survey.md` (Finance other 18) has each Product Team record its models with the components it ships. These gaps stay open, and the difference should go into the later gap list as a cross-team conflict. Resolving it would change who owns that record and the capability stage 6 uses.

No other findings: I consent to the rest.
