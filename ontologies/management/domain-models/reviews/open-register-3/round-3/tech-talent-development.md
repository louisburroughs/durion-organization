---
id: mgmt:review/open-register-3-round-3/tech-talent-development
status: draft
owner: Technical Team
---

# Round 3: tech-talent-development

One item in `ROUND-3.md` names this agent: tech3-041.

| Id | Response | Wording | Reason |
| --- | --- | --- | --- |
| tech3-041 | Can live with | `tech-team-management`'s Proposal as in `ROUND-2-OUTCOME.md` (section 4.1): in `membership-change-handling.yaml` (`record-membership-change`), keep the id `tech.not-ready.transfer-selection-not-received` and reword it to "no agreed move received (the receiving team's selection and the member's consent, C-29)"; keep `tech.declined.move-not-agreed-by-member` for the member's refusal; nothing else changes. | It matches C-29 (a hand-over is made for every agreed move the member consents to, to the team the member joins) and Human Resources 10 (the member must agree, and a move may be withdrawn before it takes effect). It also matches the `member-transfer-handover` contract on this side, where the "no agreed move" case is `tech.not-ready.member-not-selected-by-receiving-team` (`ontologies/technical/knowledge-catalog/contracts/member-transfer-handover.md`). The wording changes nothing in Advancement & transfer pathways. The transfer outcome still goes from Advancement and transfer reporting to Talent retention, not from membership change handling. A note, not a condition: the two codes now say much the same thing in two capabilities. Whether to merge them is a later work item for the error vocabulary. |
