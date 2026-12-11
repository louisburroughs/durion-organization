---
id: mgmt:review/open-register-3-round-2/pt-product-development
status: draft
owner: Product Team
---

# Round 2: pt-product-development

My list in `ROUND-2.md` has 11 items. "pt3-047 /" stands for the bundled per-code rows of pt3-047, so I answer each of its 14 codes in its own row under that heading. For pt3-043 I also give my consent on the bundled codes that name me (pt3-043.7, .8 and .12). Anything marked **Proposal** is my own invention, made only for that item.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-032 | Stand aside | (candidate) | Neither row touches a Product Development subdomain. Pricing & subscriptions belongs to `pt-go-to-market`, and New product & ontology proposals belongs to `pt-product-evolution`. The register names me as a decider (register-business-support line 44), but that looks like an error, and the item is theirs to answer. |
| mgmt3-046 | Can live with | candidate (narrow) | One of the three missing inputs, a Product Team's recovery results, comes from SRE. Narrowing the code until that row is drawn is right. When the row is drawn, my side is SRE (recovery tests and results), with no gate on the team (context-map design rule: Product Teams are customers). |
| pt3-020 | Can live with | candidate (A) | Central billing configures prices and plans (Billing operations specialist), so the Delivery engineer has nothing to approve at stage 6. A plan change that needs the product's own embedded billing integration or entitlements changed is a separate product change, made through DevOps's normal release path, so it does not belong at this stage. |
| pt3-034 | Can live with | candidate (B) | This is my round-1 answer. It is consistent with Q-126 and with tech3-034 (B21). |
| pt3-037 | Can live with | candidate, with one wording change | On my side, the consuming operation should be named `pt:operation/emergency-referral-and-response/record-management-answer`, not the capability id. That operation is the one that already consumes `emergency-declared-for-product-team`. Its output to `pt:role/incident-coordinator` should state that binding decisions stop prevailing over the coordinator's own decisions once the closure is received. Note: this capability sits in Consensus decisions & escalation, so `pt-management` should also consent. |
| pt3-043 | Can live with | candidate (bundled rows) | I consent to the four bundled codes that name me: .4 (row below), .7 (`permissions.yaml` travels on row 74), .8 (the new two-way row DevOps ⇄ Contracts & MCP tool catalog for the pipeline regeneration run, Product Ontology 7 and 8) and .12 (the new two-way row Catalog stewardship & change control ⇄ Product engineering for Gherkin specifications and stories). On the codes that do not name me, I stand aside. |
| pt3-047 | Can live with | candidate (per-code rows below) | These are my own round-1 answers: 6 retire, 4 replace, 4 keep. |
| tech3-032 | Can live with | candidate | On the Product Team side, the row to widen is `context-map.md` line 373, "Product engineering \| technical standards \| Into the Product Team". It becomes two-way and carries the team's request for a standard, a revision or a retirement into the single intake (Q-123). Product engineering is the right end, because the team chooses its architectures there within the approved standards. The widened row must stay a request channel and never become an approval gate on the team. |
| pt3-043.4 | Can live with | candidate (retire, no replacement) | The OpenAPI document is generated from the implementation, and a difference from the contract is a finding, not a stop. That matches how Product engineering builds to the contracts. I can also live with the new mode-reason wording for `api-documentation`. |
| Conflict A5 | Can live with more than one | My side (Proposal below), or Business Support's answer if it is written into its security policy | **Proposal (my side):** the Incident coordinator may contain a suspected security incident at once, including taking the product offline, to stop harm, and tells Security operations in the same step. Once Security operations takes part, further containment is agreed with it. Business Support's security policies are constraints a team must accept as they stand (CLAUDE.md, context-map design rules). So I can live with a rule there that gives Security operations the decision, **unless** it makes the team wait for Security operations before acting to stop harm that is happening now. That I would object to, because SRE runs the product and holds the incident (Product Development subdomain scope). I would change my mind if the policy names a response time for Security operations short enough that waiting causes no harm. `bss-data-management-security` has not yet answered (no round-1 text on containment), so this stays open. |

### pt3-047 / (bundled codes)

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| pt3-047 / `capacity-cost-tracking-source-undefined` | Can live with | candidate (retire) | This is my round-1 Proposal. It needs consent from `pt-finance` on the reconciliation half. |
| pt3-047 / `production-change-approval-scope` | Can live with | candidate (retire) | This is my round-1 Proposal, and the change stays inside DevOps. |
| pt3-047 / `failed-migration-or-unaccepted-setup` | Can live with | candidate (narrow; the remainder goes to P) | This is my round-1 answer. Retention is privacy and retention policy content. |
| pt3-047 / `customer-access-closure-scope` | Can live with | candidate (retire) | This is my round-1 Proposal. It needs consent from `bss-data-management-security`. |
| pt3-047 / `delivery-risk-content` | Can live with | candidate (keep) | Enterprise risk's policy content (mgmt3-076, P). |
| pt3-047 / `licence-advice-before-shipping` | Can live with | candidate (replace with a guarantee) | This is my round-1 Proposal. It needs consent from `bss-legal`. |
| pt3-047 / `shipped-component-inventory-handover-not-agreed` | Can live with | candidate (retire) | Both rows are already drawn (Product Team context map lines 325 and 389). |
| pt3-047 / `agent-return-to-service-approver` | Can live with | candidate (keep) | It waits on R row pt3-075, which goes to The Board. |
| pt3-047 / `agent-risk-report-content` | Can live with | candidate (keep) | Enterprise risk's policy content (mgmt3-076, P). |
| pt3-047 / `containment-decision-side` | Can live with | candidate (keep) | It stays open until Conflict A5 is settled (see above). |
| pt3-047 / `incident-referral-handover-not-agreed` | Can live with | candidate (draw the row, then retire) | It needs consent from `pt-management`. The receiving operation should be `hand-over-referral` / `propose-referral` in `emergency-referral-and-response`, whose input already comes from `pt:subdomain/sre`. |
| pt3-047 / `data-loss-security-cause-handling` | Can live with | candidate (retire) | This is my round-1 Proposal. It needs consent from `bss-data-management-security` and `mgmt-risk-compliance`. |
| pt3-047 / `test-data-from-customer-or-production` | Can live with | candidate (retire; use `pt.not-permitted.production-data-in-development-store`) | Product Development 15 already covers it. |
| pt3-047 / `integration-unbuildable-or-unaccepted` | Can live with | candidate (retire) | This is my round-1 Proposal. It needs consent from `pt-customer-experience` (Product Development 10). |

## Cross-team conflicts

1. **Conflict A5 (`containment-decision-side`)** is between my side and `bss-data-management-security` (`.claude/agents/pt-product-development.md` and `.claude/agents/bss-data-management-security.md`). I do not resolve it. **What its answer would change:** the outcome of the `incident-response` specification, and possibly stage 2 of `pt:journey/security-incident-product-side`. It goes to `bss-data-management-security` to answer, then to The Board if our positions differ.
2. **pt3-037:** this is not a conflict but a naming point. The candidate names the capability `emergency-referral-and-response` as if it were an operation. The operation is `record-management-answer`. **What it would change:** none of a journey's stages, a capability's owner or a specification's outcome, so it is a wording fix for the apply step.
3. **bss3-032:** the register names me as a decider on rows that touch no Product Development subdomain. **What it would change:** none. Park it in the Business Support domain map's open questions, if anywhere.
