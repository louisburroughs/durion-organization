---
id: mgmt:domain-model/review/open-register/round-3/tech-knowledge-engineering
status: draft
owner: tech-knowledge-engineering
---

# Round 3: tech-knowledge-engineering (Ontology quality & validation tooling)

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt-099 | Option A | A code is retired when no contract or tool design uses it. Mentions in competency questions and review notes are historical and do not block retiring it. When a code is retired, the competency question that cites it is flagged for retest. | Validation method: `scripts/validate_catalog.py` already checks that every error code a contract uses is defined, and `validate_tools.py` checks the codes operations use. Neither reads competency questions or review notes. Retirement therefore needs a rule on contracts and tool designs only. Option B would make a retest, which is a later and separate act, a precondition for a vocabulary change. It would also leave decided codes defined indefinitely. A competency question tests the ontology as it stands, so a stale cited code is a finding for the retest and not a reason to keep a code. Review notes are dated records and are never edited to match. Retired rows are kept with `status: retired` (the Product Team's practice), so no history is lost and older citations still resolve. I would change my mind if a competency question were shown to depend on the code's definition to be answerable at all. Even then the fix would be a retest, not keeping the code. |

## Cross-team conflicts

- None for my side. Option A needs agreement from `mgmt-shared-operations` (Standards, which approves the rule) and `pt-product-ontology` (catalog stewardship). The consequence is that the other three teams, which kept such codes defined, would mark them retired and keep the rows. This changes no journey's stages, no capability's owner and no specification's outcome. If it stays open, park it in the Technical domain map's open questions.
