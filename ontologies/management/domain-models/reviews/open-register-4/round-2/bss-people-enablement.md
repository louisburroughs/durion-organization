---
id: mgmt:review/open-register-4-round-2/bss-people-enablement
status: draft
owner: Business Support Team
---

# Round 2: bss-people-enablement

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss4-054 | Can live with | Yes, as worded | It is my round-1 answer. Without the event, Recruiting partner sourcing cannot give the team the privacy result in the same hand-back, as bss3-025 and guarantee 7 of `recruiting-partner-search` require. |
| bss4-055 | Can live with | A | It is my round-1 answer. bss3-024 names this contract for read-only use of the event, and a second contract for one event would repeat the first. |
| mgmt4-043 | Can live with | (a), as worded | It follows bss3-028: each team asks from its own selection capability, with its own events. People Enablement adds the two `consumes` entries (screening and training) once the bss4-014 contracts are written. |
| pt4-041 | Can live with | (a), with one wording change. Also (b) | Change: the query reads the hand-back from `recruiting-partner-search.yaml`. It carries the fitting partners, the sourcing advice and **both** check results, vendor and privacy, each passed, not passed or not yet done (bss3-025; privacy event from bss4-054). `vendor-assessment-result-approved` is Security's event to People Enablement, not the hand-back. No hand-back event exists until the cross-domain contract for "Recruiting partner sourcing to Membership & hiring" is written. **Proposal** (my domain only): `bss:event/recruiting-partner-search/partner-recommendation-approved`, emitted by `approve-partner-recommendation`. Where the query sits, (a) or (b), is `pt-management`'s choice. |
| C11 | Can live with | Park with tech4-023 and bss4-014 (W rows) | bss3-028 settles it: each requesting team names its own events, so this only orders the work. It changes no journey stage, capability owner or specification outcome. |
| C12 | Can live with | Park in the Product Team domain map's open questions, if this round does not settle pt4-041 | It is for information only, and my wording change to pt4-041 covers it. It changes no journey stage, capability owner or specification outcome. |

## Cross-team conflicts

None new. One point for `pt-management` and `pt-finance` on pt4-041: as the candidate wording stands, it names Security's vendor-check event as the event the Product Team consumes. That event goes to People Enablement, not to the Product Team, and the wording leaves out the privacy check status. This is a wording point inside the item, not a conflict between recorded decisions. It changes no journey stage, capability owner or specification outcome.
