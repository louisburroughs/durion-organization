---
id: mgmt:review/open-register-3-round-2/bss-service-management
status: draft
owner: Business Support Team
---

# Round 2: bss-service-management

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-020 | Can live with | candidate (A: retire, with the replacement note citing Q-111) | Q-111 settles every case the code covered, and no contract or tool design raises it now. Who marks a level agreed is a role question (bss3-077), not a reason to keep an error code. |
| bss3-045 | Can live with | candidate (three `relates_to` edges, three copied contracts, one event id with three `emits` until mgmt3-050 sets the format) | C-11 item 5 (Q-081) already draws the three rows, and only agreed messages may cross between domains. The reports carry counts only, no named people (Q-110), and are for planning, not charging. The event format still follows whatever mgmt3-050 settles (conflict B7). |
| bss3-046 | Can live with | candidate (`mgmt:event/service-agreement-management/service-agreement-in-force`, consumed by `propose-service-level`) | Without it a first agreement never takes a level out of its provisional state (Q-111, guarantee 10) unless someone acts by hand. It adds no approval step. The event's id and emission sit with `mgmt-shared-operations`, so I can live with any id they prefer if the meaning stays. |
| bss3-047 | Can live with | candidate (No: a deal's contract request goes straight to Contract support) | A second route through Service request intake would add a step with no value and could look like a gate between a Product Team and Legal; Business Support enables rather than gates. `pt-go-to-market` says the same. The optional usage-recording Proposal stays parked for `bss-legal`, as the wording says. |
| bss3-048 | Can live with | candidate (A: narrow); I can also live with `bss-data-management-security`'s shorter wording | Both wordings say the same thing: only the small-team rule is open, and Q-110 settles the rest. The code is retired when bss3-062 sets the rule. |
| mgmt3-036 | Can live with | candidate ((a): a follow-up check after `record-agreement-realignment`, never a step the change waits on) | It keeps C-22's condition enforced without holding up the realignment. Service levels are still brought into step by the providing team as C-22 requires, so the service catalog side is unchanged. |

## Cross-team conflicts

None. Two dependencies remain, not conflicts: bss3-045 waits on the event format in mgmt3-050 (part B7), and the small-team threshold for usage reports (bss3-062) should match mgmt3-084 (part B3). If The Board sets different figures in B3, that would change a specification's outcome (the scenarios on how a usage report shows a small team).
