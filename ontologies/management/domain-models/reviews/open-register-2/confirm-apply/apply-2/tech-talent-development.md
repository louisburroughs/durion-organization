---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/tech-talent-development
status: draft
owner: Management Team (Governance)
---

# Second confirmation cycle, Step 1: notes of `tech-talent-development`

Step 1 of [`../APPLY-2.md`](../APPLY-2.md), for the Technical Team's Talent Development domain only (Onboarding & capability assessment, Mentoring & skill growth, Advancement & transfer pathways). Sources: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md), read with [`../CHOICES.md`](../CHOICES.md).

These items touch this domain:

- **C-29 / Q-126** (ROUND-3-OUTCOME, "Availability" and "Hand-over"). The Board chose A: both Proposals are confirmed and the two codes retire.
- **Q-043** (ROUND-2-OUTCOME). Both Management codes retire. The retirement is the Management steward's. This domain's files only needed their wording brought into line.

These items were read and need nothing in this domain's files:

- **C-04 / Q-117:** AI agents are not allowed readers of TMLU content. The code stays retired. The files are `tech-team-management`'s.
- **Q-126:** this domain's other codes. `mentor-sufficiency-not-defined` and `long-unselected-not-defined` stay open as policy content (P), and `readiness-review-conduct-not-defined` stays open. The narrowing of `readiness-review-conduct-not-defined` that I proposed in round 1 is not among the agreed wording of ROUND-2-OUTCOME Q-126, so it is not applied (Open points 6).
- **C-06, C-14, C-15:** no new capability or command in this domain.
- **ROUND-2-OUTCOME section 3:** no row names this domain's capabilities or subdomains.

No checks were run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| C-29 (availability) | `ontologies/technical/knowledge-catalog/contracts/transfer-candidate-availability.md` | **Sources:** added Human Resources 10, ROUND-3-OUTCOME (Q-126) and BOARD-ANSWERS (C-29).<br>**Input "That first members are being formed, or a team is being rebuilt":** comes from Product portfolio management on the new row; needed only when Product portfolio management forms or rebuilds a team.<br>**Output "Members available, for forming or rebuilding a team":** goes to Product portfolio management and gives the same counts-and-consent view a selecting team gets.<br>**New guarantee 7:** the view is given only for forming or rebuilding a team. Product portfolio management selects and the member must agree. The view never replaces a running Product Team's own selection, which sits in Membership & hiring (`pt-management`'s condition).<br>**Error row:** the `tech.undecided.availability-outside-receiving-teams` row is removed and a line says the code is no longer raised.<br>**Rules enforced:** extended.<br>**Related capabilities:** the note on the Venture establishment edge is updated.<br>**Open questions:** 1 is closed (the role question stays). New open question 8: cover and redeployment are not covered by C-29. |
| C-29 | `ontologies/technical/knowledge-catalog/specifications/transfer-candidate-availability.feature` | Header sources and "not covered" list updated. Two scenarios added: "Product portfolio management is shown the members available when it forms a new team" and "The view to Product portfolio management does not replace a running team's selection". |
| C-29 | `ontologies/technical/tools/operations/transfer-candidate-availability.yaml` | In `list-available-members`:<br>- the input now comes from `mgmt:subdomain/product-portfolio-management` (conditional, was `open`);<br>- new output "Members available, for forming or rebuilding a team" to `mgmt:subdomain/product-portfolio-management`;<br>- guarantees `[2, 3, 4, 5, 7]`;<br>- `tech.undecided.availability-outside-receiving-teams` is removed from `errors`;<br>- the open note is reworded.<br>The first `open_questions` entry is reworded. No caller role was added for Product portfolio management (Open points 1), and no event was written (no cross-domain contract yet). |
| C-29 | `ontologies/technical/knowledge-catalog/capabilities/transfer-candidate-availability.md` | Sources added. "Where it sits", "Starts when" and Exceptions now carry the decision, with a new settled exception "Forming or rebuilding a team". Open question 1 is closed (the role question stays). Open question 2 now says the row is decided but not yet drawn. Open question 7 is narrowed. |
| C-29 | `ontologies/technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md` | Under "Not settled by this rule", the bullet on forming and rebuilding is marked *settled since* C-29. The Statement is not reworded (Open points 5). |
| C-29 (hand-over) | `ontologies/technical/knowledge-catalog/contracts/member-transfer-handover.md` | **Summary:** the hand-over runs for every agreed move the member consents to, and its receiver is the team the member joins.<br>**Input "The receiving team's selection":** widened to any agreed move. The source is named for a team Product portfolio management forms or rebuilds; for Business Support, an exchange and a move to the Management Team it is open.<br>**Input "The member's part":** now includes consent to the move.<br>**Output:** goes to the team the member joins. No subdomain is named for a move to the Management Team.<br>**Precondition 1 and guarantee 2:** widened.<br>**First error row:** reworded to "no agreed move".<br>**Error row `tech.undecided.hand-over-outside-receiving-teams`:** removed, and a line says the code is no longer raised.<br>**Rules enforced:** C-29 added.<br>**Note on `member-exchange`:** reworded.<br>**Open questions:** 5 is closed (what is still open is listed with it); 3 is narrowed. |
| C-29 | `ontologies/technical/knowledge-catalog/specifications/member-transfer-handover.feature` | Header updated. Two scenarios added: "A hand-over is made for every agreed move the member consents to" and "Nothing is handed over for a move the member has not consented to". |
| C-29 | `ontologies/technical/tools/operations/member-transfer-handover.yaml` | `tech.undecided.hand-over-outside-receiving-teams` is removed from the `errors` of `propose-hand-over-summary` and `hand-over-skills-and-development-needs`. Input notes widened. The open note is reworded. An `open_questions` entry is added: no output is written for a move to the Management Team because no subdomain is named. |
| C-29 | `ontologies/technical/knowledge-catalog/capabilities/member-transfer-handover.md` | Sources added. New settled exception "Every agreed move the member consents to". The unsettled list and open questions 3 and 5 are reworded. |
| Q-043 | `ontologies/technical/knowledge-catalog/capabilities/technical-skills-framework.md` (Exceptions) and `contracts/technical-skills-framework.md` (open question 1) | Both now say that `mgmt.undecided.competencies-and-technical-skills-framework` is retired with no replacement (Q-043). Whether the Management Team must agree the framework stays open, with `tech.undecided.skills-framework-agreement-not-defined` kept. |

## Graph changes needed

- **None is required by the sources** for this domain. C-29 changes no journey's stages, and no capability node changes.
- **Possible, not asked for:** an edge between `tech:capability/member-transfer-handover` and `pt:capability/member-exchange`. A hand-over is now made in an exchange, but no source names the edge type, so nothing is proposed for the steward (Open points 3).
- **Possible, not asked for:** an edge between `tech:capability/transfer-candidate-availability` and `mgmt:capability/product-team-rebuilding`. Rebuilding now uses the view, but no source names the type, so it is listed only. The existing `parallel_with` to `mgmt:capability/venture-establishment` stays.

## Error codes needed (Technical `errors.md`, Technical steward)

| Action | Code | Detail |
| --- | --- | --- |
| retire | `tech.undecided.availability-outside-receiving-teams` (line 55) | **No replacement.** Deciding record: C-29 (The Board, 10 December 2026), ROUND-3-OUTCOME Q-126 "Availability", Human Resources 10.<br>**Cited by:** no contract table or tool design now. The remaining mentions are in record files: `technical/domain-models/competency-questions.md` lines 163, 173, 181 and 269. |
| retire | `tech.undecided.hand-over-outside-receiving-teams` (line 66) | **No replacement.** Deciding record: C-29, ROUND-3-OUTCOME Q-126 "Hand-over".<br>**Cited by:** no contract table or tool design now. The remaining mentions are in the record file `competency-questions.md`, as above. Flag the questions that cite either code for retest. |
| widen | `tech.not-ready.member-not-selected-by-receiving-team` (line 60) | **Meaning:** "A hand-over is asked for a member with no agreed move: no Product Team and not the Business Support Team has selected the member, and no other move the member consents to has been agreed (a member exchange; a team formed or rebuilt by Product portfolio management; a move to the Management Team); nothing is handed over and the member remains a member of the Technical Team."<br>**Caller does next:** "Leave the selection, or the agreement of the move, to those who make it."<br>**Basis:** add C-29.<br>The id is unchanged. Its wording ("not selected by receiving team") is narrower than the new meaning; ids never change. |
| no change | `tech.undecided.member-does-not-agree-to-hand-over` (line 67) | Stays. C-29 settles only that nothing is handed over without the member's consent to the move. What follows a refusal, and objecting to the content, are still undecided. A possible narrowing is listed in Open points 4, not applied. |

The Q-043 retirements are in the Management `errors.md` (lines 160 and 235), for the Management steward. This domain gives its agreement (round 1 and ROUND-2-OUTCOME Q-043).

## Context-map links implied

| Item | From (subdomain, team) | To (subdomain, team) | Label |
| --- | --- | --- | --- |
| C-29 (ROUND-3-OUTCOME Q-126, Availability) | Advancement & transfer pathways, Technical Team (capability Transfer candidate availability) | Product portfolio management, Management Team | "Members available for selection, for forming a new Product Team's first members or rebuilding a team that has lost most of its people (the same counts-and-consent view a selecting team is given; never replaces a running team's own selection)" |

Draw it in both the Technical and the Management maps. The source wording is "a new context-map row (from Transfer candidate availability to Product portfolio management)". The row is drawn between subdomains, so the Technical end is Advancement & transfer pathways.

The hand-over (C-29 item 2) names no row, and none is implied beyond the existing open question that no row carries a hand-over at all (contract open question 2).

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/membership-change-handling.md` and its tool design; `errors.md` line 64 `tech.not-ready.transfer-selection-not-received` | No exact change is named by a source. Flagged only: since C-29 a hand-over is made for every agreed move the member consents to, and Membership change handling `requires` the hand-over (Team Management 6). Whether its "no receiving team has selected" condition should also read "no agreed move" is for `tech-team-management` to judge. |
| `mgmt-strategy-governance` (Product portfolio management) | `ontologies/management/knowledge-catalog/contracts/venture-establishment.md` and `product-team-rebuilding.md` (if they list inputs) | No exact change is named by a source. Flagged only: they may now name the input "Members available, for forming or rebuilding a team" from Transfer candidate availability, on the new row. |

## Open points

1. **Which Product portfolio management role asks for and reads the view** is a role question (R), parked in the Management domain map's open questions. The Management graph gives the CTO "Selection of first members with technical skills", and stage 5 of `mgmt:journey/new-venture-to-running-team` names the Portfolio steward. No caller role was added to `list-available-members`.
2. **No cross-domain contract and no event** are written for the new row until the cartographer draws it.
3. **The hand-over for a move to the Management Team:** no Management subdomain is named as the receiver, and where the fact of the move (or of a member exchange) comes from is not named. An edge to `pt:capability/member-exchange` is not typed by any source.
4. **Possible narrowing of `tech.undecided.member-does-not-agree-to-hand-over`.** The new meaning would be: "The member does not agree with what is to be handed over, or has declined the move; what follows is not decided." This is a Proposal of this agent and is not applied: no source names it.
5. **Policy statement.** `transfer-needs-selection-by-the-receiving-team` point 1 still names two receiving teams. Whether to add a point for Product portfolio management's selection when it forms or rebuilds a team (C-29) is for the Technical steward. The entry is marked "settled since" only.
6. **`tech.undecided.readiness-review-conduct-not-defined`.** The narrowing I proposed in round 1 (drop "or the judgement is to be made by more than the Capability assessor") was not in the agreed wording, so the code stays as it is.
7. **Cover and redeployment** (Management journeys `product-cover-arrangement` and `collective-separation`) had been under the retired availability code. C-29 names only forming and rebuilding, so no code covers them now (contract open question 8).
8. **Personal data.** C-29 sends members' profiles to a Management subdomain. No review of the personal-data flags by Data Management & Security has been done, and no law is stated (US federal and the states involved, not listed; Canada federal and provincial).
