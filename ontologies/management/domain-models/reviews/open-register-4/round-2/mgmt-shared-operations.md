---
id: mgmt:review/open-register-4-round-2/mgmt-shared-operations
status: draft
owner: Management Team
---

# Round 2: mgmt-shared-operations

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt4-036 | Can live with | A or B (not C) | The capability is mine (`service-agreement-management`). I lean to A because the Management Team is itself a party to the agreement, so its own route (E-1) avoids it deciding its own dispute. B is also acceptable, because P-40 takes the agreement owner out of the discussion and the decision closes the matter. C applies E-2 as if this were one team's matter, which it is not. |
| mgmt4-037 | Can live with | Candidate wording, with `mgmt-strategy-governance`'s addition | I accept the addition. My note under precondition 4 of the corporate-purchasing contract becomes: "The team limits of P-31 do not apply to purchases for the corporation; P-39 sets when such a purchase goes to the board. A purchase the Management Team makes as a team, from its own team budget, is bound by P-31 as for every team (P-05)." This also settles C22. |
| mgmt4-038 | Can live with | (a), as worded | My own answer. The capital decision allows the spending; the Corporate buyer's approval accepts the order and the supplier. |
| mgmt4-039 | Can live with | (a), as worded | My own answer. Both operations sit in this domain, so no context-map row is needed, and the realignment never waits on the check (mgmt3-036). |
| mgmt4-044 | Can live with | (a), as worded | Procurement reads P-39's 5% against the same board-approved annual operating budget, and that budget includes the corporation's own capital spending. This matches precondition 4 of `corporate-purchasing`. |
| mgmt4-053 | Can live with | (a), as worded | I own both capabilities. A reverse `precedes` edge would create a loop and would contradict mgmt3-036. |
| mgmt4-055 | Can live with | (a), as worded | My own answer, resting on R-28. The receiving side is `tech-architecture-standards` (see C23). |
| mgmt4-056 | Can live with | Row 1: A or B; rows 2 and 3 as agreed | B is my round-1 wording. A, a separate row from Standards to Enterprise risk for the approved requirements, is clearer, because the existing row carries risk from exceptions and shortfalls. Either way the sender is `backup-and-recovery-requirements-approval`. Row 2 says the same thing in both versions: which critical accounts are held for emergency access, never the credentials. |
| mgmt4-058 | Can live with | Six pairs as proposed | Pair 6 (Human Resources to Shared Operations: published language, with the anti-corruption layer in Shared Operations) matches what crosses: only the joiner or leaver notice and the device status (mgmt3-042). Personal data stays in HR. |
| mgmt4-059 | Can live with (agree it is not a team question) | Agree with the re-kinding | It is a Standards decision: Management Team consensus with the CTO's agreement (Shared Operations 1, mgmt3-063). My round-1 position stands as input. Approve the contract template and the error scheme unchanged. Approve the 11 node and 11 edge types but not the `props` conventions. Each item stays `Proposed` until the security check, the Compliance check and the CTO's agreement are all recorded. |
| tech4-048 | Can live with | (a), as worded | For a corporate adoption, the Workplace technology administrator enters it directly, because no shipped-component record exists. The row for it is mgmt4-055. |
| tech4-059 | Can live with | (a), as worded | One cross-domain contract for the late-notice row suits Shared services management. "What gives way" stays a Management Team consensus decision (C-16) and is carried as an input fact. |
| tech4-060 | Can live with | Parts 1 to 3; part 2 as worded | Shared services management declares the mandatory change and receives the tooling on the same two-way row. I accept the matching change to the Management mirror row. |
| tech4-065 | Can live with | Split the cases, as worded | Standards view (I decide jointly here): stewardship by role id and verification by `human:<id>` are consistent with "subdomains are not roles" and with keeping personal data in the teams' own records. One condition: the reworded guide 8 lines stay marked `Proposed` until Standards approves them with the CTO's agreement. |
| tech4-073 | Can live with | Link 1: A preferred; B acceptable; links 2 and 3 as agreed | A gives Product Teams the method directly, as help to meet a published constraint (context-map design rule). B is acceptable only if Shared services management does not become a relay for the Technical Team's method. It declares the change; it does not distribute methods. Vendor checks and the contract stay with Procurement (link 2), as written. |
| pt4-039 | Can live with | As worded; event id `pt:event/responsibility-allocation/emergency-access-requested` | This matches `break-glass-access-custody.yaml`. `request-emergency-access-use` already lists `pt:role/tmlu-steward`, and `approve-emergency-access-use` lists `pt:role/consensus-facilitator`. I confirm the proposed event id, which carries the emitter's prefix as the template asks. Work for later: set the request input's `from: open` to `pt:subdomain/responsibilities-tmlus` and add the `consumes` entry (mgmt4-018). |
| C13 | Can live with (change in disposition) | Do not park; send it with bss4-070 | bss4-070 is a P row and goes to The Board, so it needs no park. Whichever option The Board takes, Procurement keeps and publishes any list of shared vendors (open point 2, 9 December 2026). |
| C22 | Can live with | Resolved by mgmt4-037 with the addition | P-05's "every team" covers the Management Team when it buys as a team, but not the corporation's purchases through Procurement (P-39). `bss-procurement-advisory` should confirm that reading. Once it does, no specification outcome is in conflict. |
| C23 | Can live with | Park, as stated | No journey stage, capability owner or specification outcome depends on it. When mgmt4-055 is applied, correct the "takes part" agent to `tech-architecture-standards`. |
| C46 | Can live with | To the steward with mgmt4-055 | Both sides chose (a) (mgmt4-055 and tech4-048), so the dependency is met. Nothing is left to settle once both rows are confirmed together. |

## Cross-team conflicts

None new. C22 depends on `bss-procurement-advisory` reading P-05 the same way (see `.claude/agents/bss-procurement-advisory.md`). If it reads "every team" as including the corporation's own purchases, the conflict stands. That would change a specification's outcome: which threshold applies in the corporate-purchasing precondition. It would then go to the steward.
