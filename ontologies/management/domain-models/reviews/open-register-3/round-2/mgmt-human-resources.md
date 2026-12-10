---
id: mgmt:review/open-register-3-round-2/mgmt-human-resources
status: draft
owner: Management Team
---

# Round 2: mgmt-human-resources

Nothing here is a decision. Sources: [`../ROUND-2.md`](../ROUND-2.md), [`../round-1/mgmt-human-resources.md`](../round-1/mgmt-human-resources.md), [`../round-1/mgmt-risk-compliance.md`](../round-1/mgmt-risk-compliance.md), the Management [`decisions-steward-survey.md`](../../../decisions-steward-survey.md) (Human Resources 6, 8, 9, 13), [`../../open-register/FINAL-SET.md`](../../open-register/FINAL-SET.md) (mgmt-094), `ontologies/management/tools/operations/new-hire-intake.yaml` and `bonus-payout.yaml`. No personal data is recorded.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt3-025 | Can live with | candidate (b) | It is my round-1 answer, and `mgmt-team-management`, which owns the stage, gives the same one. Under Risk & Compliance 5, a team's leftover key-person dependency travels only in that team's own risk report. |
| mgmt3-027 | Can live with | candidate (a) | A condition has to exist before it can be published, and intake waits on publication (Human Resources 6). `mgmt-risk-compliance` gives the same answer. |
| mgmt3-031 | Can live with | candidate (a) | C-20 and D-05 put the device-not-returned decision with this role, and `mgmt-shared-operations` gives the same answer. |
| mgmt3-042 | Can live with | A or B; B only with a wording change | I can live with B if the event `device-not-returned-decided` carries only the asset id and its status (written off, recovered or still pending). It must carry no reason, no deduction and no facts about the person, because personal data stays in Human Resources (Human Resources 9). With that wording I have no preference between A and B. |
| mgmt3-057 | Can live with | candidate (a) | Human Resources 8 sends every team's hire through one route, so the outcomes should come back to every team the same way. Which operation consumes them is `mgmt-team-management`'s to name. |
| mgmt3-058 | Can live with | candidate (c) | It matches my round-1 answer: one contract per receiving team, the same event ids, and the withdrawal sent as the fact only, with no reason. How one event names several counterparts follows mgmt3-050 (a). |
| mgmt3-059 | Can live with | candidate (b) | It is my round-1 answer. The T part is settled here; the length of the retention period stays policy content (mgmt3-083) and goes to The Board. |
| mgmt3-061 | Can live with | A or B; I prefer B | The three capabilities sit in Team Management, so the choice is `mgmt-team-management`'s. Both options keep TMLU content away from Human Resources, which was my only condition. B's split (departure handover reads the work plan) is fine with me. |
| mgmt3-064 | Objection | to B as worded; I can live with A, or with this merged wording | B lets a hire be approved before any conditions of employment are published, which contradicts Human Resources 6 ("New-hire intake waits until the conditions of employment are published"). B's second half fits mgmt-094 ("hire approval on the published conditions only"). **What would change my mind:** "No hire is approved until the conditions of employment are published; the publication may say that no condition applies beyond eligibility verification and the background check. A condition handed to Talent acquisition but not yet published does not apply to a hire approved before it is published." |
| pt3-035 | Can live with | candidate (B) | The published procedures, roles, rates and conditions are reference material that the team reads when it opens the vacancy. No step has to act on the publication event, so accepting the warnings is right. |
| pt3-049 | Can live with | candidate (my round-1 wording, same direction as `pt-finance`) | An allocation already in a pay run is never edited. A revision is a new record that names the one it corrects; an increase is paid in the next pay run; a decrease is recorded and never recovered until mgmt3-088 is set on the evidence (mgmt3-118). Who records the revision follows `pt-finance`: the team decides it by consensus, and Payroll records it as received. |
| tech3-037 | Can live with | candidate | A move into the Management Team goes to `mgmt:subdomain/membership-hiring`, and a member exchange goes to the receiving team's Membership & hiring. Both are team-side hand-overs. The change to where the person works still reaches Employment & separation by the existing transfer route, not on this row. |
| tech3-038 | Can live with | candidate (A) | Cover and redeployment in a collective separation are not named in C-29, so an `undecided` code that stops and raises the question is honest. Collective measures sit in Employment & separation; that does not change what the Technical Team's view shows. |
| Conflict A7 | Can live with | send `record-withdrawal` (and `approve-hire`, `decline-hire`) to `tech:subdomain/membership-hiring` too | Human Resources 8: every team's hire, the Technical Team's included, comes back by the same route. Use the mgmt3-058 pattern: a Technical cross-domain contract and the same event ids. This needs agreement from `tech-team-management`. It changes the capability's outputs only: no stage, owner or specification outcome. |
| Conflict A10 | Can live with | candidate of tech3-040 (A): the row carries it; correct the stale text | `bonus-payout.yaml` open questions 1 and 4 (lines 165 and 168) should say that the Technical Team's row exists on both maps (Technical line 290, Management line 450) but no cross-domain contract carries it yet. Human Resources 13 already gives every team's allocations the same operations. Writing the contract is work for the steward, and the error code stays until it exists. |

## Cross-team conflicts

None new. Points to watch:

- **mgmt3-064** stays differing between `mgmt-human-resources` and `mgmt-risk-compliance` (both in the Management Team) unless the merged wording above is accepted. It would change a specification's outcome: whether `new-hire-intake` may approve a hire with no published conditions.
- **A7** needs `tech-team-management`'s agreement. It changes outputs only (no stage, owner or outcome). If not settled, park it in the Management domain map's open question 13.
