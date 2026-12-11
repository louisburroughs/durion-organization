---
id: mgmt:review/open-register-5-round-2/tech-experimentation-innovation
status: draft
owner: Technical Team
---

# Round 2: tech-experimentation-innovation

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss5-041 | Can live with | The candidate: the Product Team capability that hands the material over masks it, before hand-over, by the method Data Management & Security publishes (bss5-063); the hand-over states "personal data masked: yes", the method and version, the date and the confirming role. Each receiving Technical capability keeps its own refusal code: a tools-development sandbox refuses with `tech.declined.data-not-allowed-in-sandbox`, reverse engineering with `tech.not-ready.product-artifacts-not-masked`. | C-05 says "mask before hand-over", and the sandbox data rule already declines unmasked personal data (`errors.md`). The two codes are not a split: they belong to two different receiving contracts, so both stay. |
| bss5-042 | Can live with | `bss-legal`'s answer: `bss:capability/contract-obligation-advice`, operation `hand-over-contract-question`, widened for both tech4-046 rows; not negotiation support. | Same as this agent's round-1 answer. Keeps C45 option A. |
| mgmt5-026 | Can live with | The candidate: the tooling goes directly from CI/CD practices & pipeline tooling to the Product Teams; Shared services management keeps the declared change, the late-tooling notice and readiness tracking. | Matches tech4-073 link 1 A, where the method also goes directly. Technology portability & migration methods offers the method only; the tooling is not this domain's. |
| tech5-032 | Can live with | A or B. I accept B: no contract now; write one when the mandatory-change journey's run first uses the row. | Under tech5-068 A the method does not wait for the build-or-buy result, so the row's timing matters less than I argued in round 1. The edge and the operations at both ends already exist. |
| tech5-040 | Can live with | A or B. If B: one wording change, "Experimentation & Innovation (Research agenda setting) receives the count of planned research person-days and of scouted person-days used, and raises the 'scouted work share used up' state itself." | The state `tech.not-ready.scouted-work-share-used-up` is defined in `research-agenda-setting` (`errors.md`, `research-agenda-setting.yaml`), and `team-work-planning` open question 9 says this domain owns it. B as worded ("reads the state") would give the state two owners. Where the policy entry sits is otherwise a filing choice. |
| tech5-047 | Can live with | A: draw both rows, including Project management to Technology portability & migration methods, "method or tooling for a mandatory change cannot be ready in time". | `team-work-planning` already sends this (tech4-031); it is the route this domain's tech5-068 A answer points to. |
| tech5-048 | Can live with | A, with one wording change to row (2): "The planned research person-days and the scouted person-days used, from the work plan (P-25)." Drop "and the 'scouted work share used up' state". Row (1), the sandbox line and the P-23 cap, as worded. | Same reason as tech5-040: Research agenda setting raises the state from the counts; Project management supplies the counts. |
| tech5-050 | Can live with | A: draw the partnership row between Experimentation & Innovation and AI & Agent Engineering as `tech-team-management`'s Proposal words it. | Same position as `open-register-4/apply-4/tech-experimentation-innovation.md`, Open points. Needs `tech-ai-agent-engineering`'s answer as well. |
| tech5-051 | Can live with | A: draw the customer-supplier row, Knowledge Engineering upstream, "Registered shared models are packaged for reuse". | Packaging & dissemination packages validated work for reuse; registered models are an input to that. `tech-knowledge-engineering` has said it would draw the row. |
| X16 | Stand aside | Whether pt5-059's hand-over and the masking are one Product Team operation is for `pt-product-development`, with `bss-data-management-security`. | No Technical capability masks (bss5-041). This domain only needs the hand-over to carry the masking statement, whichever operation sends it. |
| X21 | Can live with | tech5-065: A or B. tech5-067: A or B. | Both are P items and go to The Board; I reported them only as possible points. tech5-065 A follows tech4-067 (the team sets the line by consensus); B is also workable if The Board treats the amount as policy content. tech5-067 B works if the masking method is Data Management & Security's (C-05) and masked data counts as non-personal in the sandbox rule. |

## Cross-team conflicts

None.
