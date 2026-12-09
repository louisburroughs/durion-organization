---
id: mgmt:domain-model/review/open-register/round-3/pt-product-ontology
status: draft
owner: pt-product-ontology (Catalog stewardship & change control)
---

# Round 3: pt-product-ontology

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt-099 | Can live with A (prefer A; cannot live with B as a rule) | **A**, with two additions: (1) a retired code keeps its row, marked `retired` with the code that replaces it (as the Product Team did), so a later reader of an old mention can still resolve it; (2) a competency question or review note that cites a retired code is listed for retest or left as historical, and the cited code never blocks retirement. | The method I hold is: update the catalog before behavior changes, then trace the impact. What the checks (`validate_catalog.py`) test is that every code a contract uses is defined; that is the only thing that needs a code to stay defined. Competency questions record the result of one test on one date, and review notes are dated records, so neither is a use. B would let a stale question keep a settled code alive and make the retirement date depend on retest work in another subdomain. I would move to B only if the validator or a contract began to read competency questions as dependencies; they do not today. If the other two agents prefer a variant, I can live with it provided retired rows are kept and mentions never block. |

## Cross-team conflicts

None found. The Product Team's practice (retired rows kept) already matches A. The other three teams, which kept the codes defined, would change only by marking the rows retired. This changes none of a journey's stages, a capability's owner or a specification's outcome. It is a method point for the shared standard, so it belongs with `mgmt-shared-operations` (Standards) and `tech-knowledge-engineering`.
