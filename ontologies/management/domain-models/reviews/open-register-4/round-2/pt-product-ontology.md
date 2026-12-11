---
id: mgmt:review/open-register-4-round-2/pt-product-ontology
status: draft
owner: Product Team
---

# Round 2: pt-product-ontology

Seven T items name this agent, and one conflict (C44). The P and R rows that name it (tech4-082, pt4-080, pt4-084, pt4-089) are not in this round. "Row 130" and "row 134" are the Product Team context-map rows defined in `round-1/pt-product-ontology.md`.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| tech4-062 | Can live with | A | `permissions.yaml` and the pre-release report sit in this domain (Contracts & MCP tool catalog; Catalog stewardship & change control). Under A no tool is made from a stale entry, the entry is named in the pre-release report, and the step never edits it, so it is as safe as B. A does not stop delivery unless an approved standard or a check the team has adopted says so, so the Technical Team's tooling does not become a gate (it "demonstrates rather than polices"). B is acceptable only as a blocking check that a team adopts for itself. |
| tech4-063 | Can live with | (a) | This domain's side is already in `shared-model-registration` guarantee 9: adopters hear of a proposed version through the registry, and their comments are advice. A single fan-out from the adoption record fits that guarantee. This domain adds the matching `consumes` entry on its side when the item is applied. |
| tech4-065 | Can live with | Split the cases, as written | A steward is a role, so it gets a role id; who holds the role stays in the team's own records (pt3-045 oq 2, R2-4.4). This domain's contracts already work this way. A verification records that a person checked an entry, so an opaque `human:<id>` is right for it. This is separate from approval: an entry is approved by the team's consensus and recorded as "the team" with the decision record id (R-39). Guide 8 is not edited until Standards approves. |
| pt4-062 | Can live with | (b) | This was this domain's round-1 answer. A suspected catalog error and an unanswered question come from Customer support, go to Catalog stewardship & change control and lead to the same review, so one widened row 134 is enough and the code can retire. |
| pt4-063 | Can live with | (b), with the replacement code and the second (licensing) row, as in round 1 | This was this domain's round-1 answer. pt3-045 oq 7 settles that the team decides publication by consensus on row 130 and that licensing stays reserved. For the other domains' files, which still ask where describing the product ends and publication begins, the old code stays, narrowed. |
| pt4-064 | Can live with | (a), with label A or label B | Both labels say the same thing: the team checks the prefix and records it, and the registry approves nothing. This domain prefers A but does not need it; B is fine if `tech-knowledge-engineering` prefers it. |
| pt4-065 | Can live with | B; A only with one wording change | Practitioner sessions in the restricted research store can be recorded (consent with a separate yes to recording, guarantee 14). Under K-20, P-52 governs recordings (90 days) and masked notes (2 years). If `research-privacy-safeguards` stated only P-12, as A reads, recordings in the store would be kept 12 months, against K-20. I can live with A if `research-privacy-safeguards` also states that recordings and masked notes in the restricted store follow P-52 (cited, not set). Both P-12 and P-52 are draft and need evidence. |
| C44 | Can live with | Leave it as an open question in all three files | P-12 keeps consent records for as long as the material plus 12 months; P-52 keeps them only as long as the material. Choosing between them is policy content for The Board (P), not a team choice, so no team should pick one. |

## Cross-team conflicts

None. tech4-062, tech4-063 and tech4-065 agree with `tech-ai-agent-engineering` and `tech-knowledge-engineering`, the agents on this domain's topic ("Product ontologies, knowledge engineering and agents"). On pt4-065 this domain differs only with `pt-customer-experience` and `pt-product-development`, which are in the same team, so it is not a cross-team conflict.
