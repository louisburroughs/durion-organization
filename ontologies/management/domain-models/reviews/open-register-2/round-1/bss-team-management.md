---
id: mgmt:domain-model/review/open-register-2/round-1/bss-team-management
status: draft
owner: Business Support Team
---

# Round 1: bss-team-management

Items answered: 1 (bss2-060, from the table "Agent to T item ids for round 1" in `README.md`).

| Id | Response (Answer / Already settled / Not a team question / Stand aside) | The answer, the decision, or the kind | Reason and sources |
| --- | --- | --- | --- |
| bss2-060 | Answer | A) Agreed, for Team Management's side: an AI agent proposing a match in `bss:capability/work-to-commitment-matching` reads only commitment facts through the `read-commitment-facts` operation of `bss:capability/tmlu-record-keeping` (capacity and availability), never TMLU content. Record it as Business Support's decision once `bss-data-management-security` raises no objection, and replace the "agreement not recorded" notes in both contracts (open question 1 of `contracts/work-to-commitment-matching.md`), in the catalog entry (open question 1 of `capabilities/work-to-commitment-matching.md`) and in the `open_note` of `read-commitment-facts` in `tools/operations/tmlu-record-keeping.yaml` with that decision. | The rule itself is already decided (`ontologies/business-support/domain-models/decisions-steward-survey.md`, Team Management 8); only Data Management & Security's agreement, which the survey's recommendation required, is unrecorded (`../open-register/LEFT-OPEN.md`, bss-092; `../open-register/apply/bss-team-management.md`, bss-092). Data Management & Security's knock-on notes left the rule in Team Management's files and raised no objection (`../survey-knock-on/bss-data-management-security.md`, TM8 row), but that is not a recorded agreement, so its consent is needed in this round. The guarantee is already enforced by `bss.not-permitted.own-tmlu-content-stays-in-team-records`. Which facts beyond capacity and availability count stays out of this answer (bss2-059, kind P). |

## Cross-team conflicts

None. (Within Business Support, the answer needs agreement from `bss-data-management-security`.)
