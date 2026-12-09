---
id: mgmt:domain-model/review/open-register/round-3
status: draft
owner: Management Team (Governance)
---

# Open register: round 3 (the last consent round, on five items)

Round 2 (`ROUND-2-OUTCOME.md`) left 152 items with consent, 20 with a choice of options for The Board, and five items open. Round 3 puts only those five to the agents who hold them, each with the wording that might close it. Rules as in `ROUND-2-BRIEF.md` (can live with / objection with what would change your mind / stand aside; no policy content, role or evidence questions; Proposals only inside your own domain). This is the third and last consent round: what stays open goes to The Board.

| Item | Wording put to the agents | Agents |
| --- | --- | --- |
| tech-076 | Option A reworded by `tech-delivery-practices-tooling`: the row from Reliability & observability practices to Security operations & incident response carries **the security-event format as a published constraint from Business Support, and a practice naming where a security cause passes to Security operations**. Technical tooling forwards no security events at run time; each holder's own observability forwards them (DSS 1). | `bss-data-management-security`, `tech-delivery-practices-tooling` |
| pt-085 | Option A with `pt-finance`'s clause: **a team holds no separate contract with the shared vendor for what the shared contract covers and orders under it through Procurement; a team's purchase from another vendor, or of what the shared contract does not cover, stays its own within its limits.** | `mgmt-shared-operations`, `pt-finance`, `tech-architecture-standards`, `bss-procurement-advisory` |
| pt-014 | The combined sentence in `ROUND-2-OUTCOME.md` under pt-014 (Result: Consent). Confirm it, or give the one change you need. | `bss-data-management-security`, `pt-product-development` |
| pt-038 | Whether the proposed realization `buy` of `pt:capability/team-risk-reporting` stands, as Component sourcing's review (read its tool design `ontologies/product-team/tools/operations/team-risk-reporting.yaml` and the sourcing proposals in other review notes). `tech-architecture-standards` answers; `pt-management` says whether the Product Team can live with it. | `tech-architecture-standards`, `pt-management` |
| mgmt-099 | One rule for all four teams: whether a mention of an error code in `competency-questions.md` or in review notes blocks retiring it, once a decision settles the code (the Product Team marked such codes retired and kept the rows; the other three kept them defined). Options: **A** a code is retired when no contract or tool design uses it; mentions in competency questions and review notes are historical and do not block it (the competency question is retested later). **B** a code stays defined until every competency question that cites it is retested; review notes never block. Answer A or B or give another, from the method you own. | `mgmt-shared-operations` (Standards), `tech-knowledge-engineering` (Ontology quality & validation tooling), `pt-product-ontology` (Catalog stewardship & change control) |

## Output

Write `round-3/<your-agent-name>.md` with the same table as round 2 (`| Id | Response | Option or wording | Reason, and what would change my mind |`), one row per item you are named in, and a "Cross-team conflicts" section. Edit no other file.
