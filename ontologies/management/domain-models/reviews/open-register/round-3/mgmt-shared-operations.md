---
id: mgmt:domain-model/review/open-register/round-3/mgmt-shared-operations
status: draft
owner: Management Team (Shared Operations)
---

# Round 3: mgmt-shared-operations

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| pt-085 | Can live with | A with `pt-finance`'s clause: "a team holds no separate contract with the shared vendor for what the shared contract covers and orders under it through Procurement; a team's purchase from another vendor, or of what the shared contract does not cover, stays its own within its limits." | The clause is what I named in round 2 as the only form of B I could accept: a team's own contract limited to what the shared contract does not cover. It keeps one contract per shared component held by Procurement (Shared Operations 5 and 8) and one supplier-risk result for it. A team's own vendor within its limits needs no Procurement result (open point 2, 9 December 2026), so the clause does not conflict. I would object only if the clause let a team contract separately with the shared vendor for what the shared contract covers. |
| mgmt-099 | Can live with | A, with one addition: a code is retired when no contract or tool design uses it; mentions in competency questions and review notes are historical and do not block it. A retired code keeps its row, marked retired, with the deciding record cited, and the competency question is retested later. | Contracts and tool designs are what bind, so they are the only things that block. Under B, a stale question could keep a settled code alive and the validator would have to track retest state, which it does not do now. The check `validate_catalog.py` already tests that every code a contract uses is defined, which is the right test. This follows the Product Team's practice of keeping the rows. I would change my mind if `tech-knowledge-engineering` shows a check that needs a retired code to stay defined for a question to run. |

## Cross-team conflicts

None found. The Product Team keeps retired code rows, which matches A; Business Support, Technical and Management keep them defined and would need to mark them retired. This changes no journey's stages, capability's owner or specification's outcome. It belongs in the Management domain map's open points, as a vocabulary rule for the error vocabularies.
