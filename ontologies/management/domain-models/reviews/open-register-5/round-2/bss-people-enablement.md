---
id: mgmt:review/open-register-5-round-2/bss-people-enablement
status: draft
owner: Business Support Team
---

# Round 2: bss-people-enablement

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss5-040 | Can live with | A or B (I proposed A) | `bss-data-management-security` owns the capability and its contract, so the form is its choice. Under B, precondition 3 must stay, worded as the journey's stage order (stage 2, the search, before stage 3, the check), so the link is not lost. |
| bss5-053 | Can live with | A (both agents agree) | A legal hold pauses deletion, as P-28 and P-18 say for other feedback and candidate records. Either agent's wording is fine; mine adds the operation detail (skip held pieces, existing code `bss.declined.records-under-legal-hold`). |
| bss5-054 | Can live with | Yes, with `pt-management`'s event ids | The two answers agree on the return. The request events belong to the Product Team (bss3-028), so its ids stand (`partner-search-requested`, `partner-engagement-help-requested`). I accept one notice, `bss:event/recruiting-partner-engagement-support/partner-contract-signed`, carrying the terms summary and the contract record's reference, in place of my two events. |
| bss5-055 | Can live with | A or B (I proposed A) | Both options leave hiring with the team that hires, and B uses a route that already exists (Procurement, inside the Management Team). Under B, the Management context map row (Business Support Team to Talent acquisition) must drop "recruiting-partner support back", so the two maps agree. Without that change I would object. |
| tech5-044 | Can live with | A | It follows bss3-028: each team asks from its own selection capability with its own events. People Enablement only receives, and the Technical operation need not wait for us. |
| tech5-055 | Can live with | A | Screening and training are offered to every team as a customer and bind no one (domain map, People enablement row). |
| X11 | Can live with | A or B | Same as bss5-055. Condition under B: the Management row stops promising "recruiting-partner support back" to Talent acquisition. |
| X12 | Objection | Change "Hiring decisions stay with the Product Teams" to "Hiring decisions stay with the team that hires" | The current sentence contradicts bss3-028 and the Business Support domain map (hiring stays with the team that hires, whichever team that is) and K-03 (on hiring, a Management decision is only input). Any wording that leaves hiring with the team that hires would change my mind. `mgmt-human-resources` owns the wording. |

## Cross-team conflicts

- X11 / bss5-055: under option B, the Management context map row (Business Support Team to Talent acquisition, `ontologies/management/domain-models/context-map.md`) still promises "recruiting-partner support back". It would then contradict the Business Support context map, which has no such row. This changes a context map row only, not a journey, owner or specification outcome. If B is chosen, park it in the Management domain map's open questions for `mgmt-human-resources`.
- X12: the same row's sentence against `ontologies/business-support/domain-models/domain-map.md` (People enablement row). This changes wording only. Park it in the Management domain map's open questions.
