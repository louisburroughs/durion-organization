---
id: mgmt:review/open-register-4-round-2/tech-ai-agent-engineering
status: draft
owner: Technical Team
---

# Round 2: tech-ai-agent-engineering

Items answered: the six T rows in `ROUND-2.md` that name this agent (tech4-046, tech4-047, tech4-051, tech4-052, tech4-053, tech4-062) and conflict C45. The P and R rows that name this agent (tech4-078, tech4-085, tech4-086, and bss4-070 as "needs agreement from") are not in this round; they go to The Board.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| tech4-046 | Can live with | The candidate wording: Contract counsel only; one row per sending subdomain (Automation & agent tooling for `agent-framework-evaluation`; Technology research & experiments for `practical-experimentation`) | It is what I answered in round 1 and follows R-52, which names Contract counsel only. Each agent draws only its own row. |
| tech4-047 | Can live with | (a), as worded | Keeps the trial owner's narrow judgement R-52 gives (guarantee 9) and makes the declined row say the same. Vendor and licence assessment keeps every other licence judgement. |
| tech4-051 | Can live with | (a) Off-boarding only, as worded | R-46's second half is about the Off-boarding automation engineer, whose responsibility does not reach standards exceptions or ADRs. |
| tech4-052 | Can live with | (a), as worded | Same pattern as tech3-039, and P-14 covers generator faults (tech3-051). It still needs `bss-data-management-security` to add the `consumes` on `vulnerability-tracking.yaml`. |
| tech4-053 | Can live with | **B** (template comment and a check in `validate_tools.py`); I withdraw A | `tech-delivery-practices-tooling` owns contract tooling, and its point holds: `contract-compatibility-checking` compares versions of a product's OpenAPI contract and never reads this ontology's event ids, so a guarantee there would have nothing to act on. The template wording is `tech-knowledge-engineering`'s (tech4-054). |
| tech4-062 | Can live with | **A** only (refresh the rest and flag it). I cannot live with B as worded | Under B the last good catalog stays live, and it still holds tools for operations whose form has changed or that no longer exist. Guarantee 4 of `tool-catalog-refresh-in-pipelines.md` exists to stop exactly that drift. Under A no tool is made from a stale entry, so nothing is over-granted, and delivery is not held up (AI & Agent Engineering 4; Q-006; P-79 rule 1). **What would change my mind:** B amended so that when a refresh stops, the tools for the operations with stale entries are taken out of the catalog that stays live, and only they are; or a split where an entry whose operation still exists in a changed form stops the refresh and an entry for a removed operation is only flagged. |
| C45 | Can live with | Park in the Technical domain map's open questions | I raised it in round 1. It changes none of a journey's stages, a capability's owner or a specification's outcome. If `bss-legal` holds that unclear licence terms belong to Open-source licence advice, only the receiving end of the tech4-046 row changes. |

## Cross-team conflicts

None new. C45 stays as reported. On tech4-062, the difference with `tech-delivery-practices-tooling` is inside the Technical Team, so it is not a cross-team conflict. `pt-product-ontology` owns `permissions.yaml`, and neither option edits it (guarantee 5).
