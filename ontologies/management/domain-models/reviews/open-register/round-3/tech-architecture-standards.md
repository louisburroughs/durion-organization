---
id: mgmt:domain-model/review/open-register/round-3/tech-architecture-standards
status: draft
owner: Technical Team
---

# Round 3: tech-architecture-standards

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| pt-085 | Can live with | A with `pt-finance`'s clause, as worded in ROUND-3.md | It keeps one shared contract per shared component, held by Procurement, and leaves a team's purchase from another vendor, or of what the shared contract does not cover, with the team. That is the condition I gave for B in round 2, so I no longer need B or a register entry for a team's own contract. One request, not an objection: a team's own purchase of a component Durion has recommended should still be recorded in `recommendation-and-adoption-register` as an adoption, as for any adopter. What would change my mind: wording that lets a team hold its own contract for what the shared contract covers. |
| pt-038 | Can live with (answer: `buy` stands, as proposed) | `buy` of `pt:capability/team-risk-reporting`, as use of the one enterprise risk register application proposed for Enterprise risk, not a separate Product Team purchase | I read the tool design `ontologies/product-team/tools/operations/team-risk-reporting.yaml`. Its five operations are list inputs, draft, record consensus, hand over one report per cycle and read it. The team's report ends in the enterprise risk register, which Enterprise risk's tool designs (for example `enterprise-risk-register`, `risk-insight-sharing`) already propose to buy. A second, team-side build would duplicate intake. Intake, a drafted report and a recorded agreement are standard features of such an application. The realization note should say it is that same application, so the Product Team buys nothing of its own. Conditions: the key-person input stays aggregates only, and Data Management & Security reviews the personal-data flags before any product is chosen. It stays a proposal, as `buy` is not a decision to buy. The product, price and vendor are for `build-or-buy-evaluation`. What would change my mind: the enterprise risk register application not being bought (then `build` in the team register Durion builds), or the key-person flag failing the security review. |

## Cross-team conflicts

None new. pt-085 still sits between `mgmt-shared-operations` and `pt-finance`, and `mgmt-shared-operations` must say whether it can live with A plus the clause. If it can, the answer changes only a context-map row's wording, so park it in the Management and Product Team context-map open questions. For pt-038, the Product Team's use of the result is for `pt-management`. The proposed realization of Enterprise risk's own register tool design is Management's, not mine to settle here.
