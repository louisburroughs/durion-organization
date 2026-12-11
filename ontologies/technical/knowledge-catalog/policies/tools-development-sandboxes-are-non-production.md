---
id: tech:catalog/policy/tools-development-sandboxes-are-non-production
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [tech:subdomain/tools-development-sandboxes, tech:capability/sandbox-provisioning]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-71, P-76, P-78; A6)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-21, P-23, P-24, C-05; tech4-067)
---

# Tools-development sandboxes are non-production and are for the Technical Team's tools development

The Technical Team's sandboxes are non-production environments for developing and testing its tools. The Technical Team runs nothing in production, and Product Teams keep their own sandboxes for product development.

## Statement

1. The Technical Team's tools-development sandboxes are **non-production** environments. The Technical Team runs nothing in production; its sandboxes are the only environments it runs.
2. They are for the Technical Team's **tools development**: developing and testing its tools. **Product Teams keep their own sandboxes** for product development.
3. A tools-development sandbox holds **no customer or personal data** (point 4). A sandbox found holding data it may not hold is in **breach**, and tools tested in a breached sandbox are **tested again** before they are relied on. Records still to be kept from a sandbox **move before it is retired**, to the record store in Tools-development sandboxes, under the retention schedule of Records management & retention, as a restricted store (point 6) (steward survey decisions, AI & Agent Engineering 12 and Experimentation & Innovation 1; open register, tech-047).
4. **What data may enter.** Only **synthetic or made-up data, the Technical Team's own test accounts, public data and Durion's own non-personal artifacts** enter a tools-development sandbox; **never customer data or personal data** (The Board, P-78, tech3-061, 10 December 2026; Business Support's Data Management & Security agreed, FINAL-SET A6; both lists are allowed, K-21, The Board, 10 December 2026, settling the difference between P-78 and A6).
   - **A copy of a product's own application** counts as one of Durion's own non-personal artifacts only when **all** of these hold: it is code, configuration and schema only, with no database copy, backup or log from a running environment; every secret, key and production address is removed; it holds no customer or personal data (seed and test data are synthetic or the team's own test accounts); and the owning Product Team agreed (The Board, P-21, bss4-075, fourth open register, 11 December 2026).
   - **Personal data is masked before hand-over.** Before any product material goes to a tools-development sandbox, personal data in it is masked. This is a rule of Business Support's privacy policy, not of this policy, and it is restated here only as it bears on the sandboxes; the masking method is not named and stays a policy item for Data Management & Security (The Board, C-05, tech4-090, 11 December 2026). P-69 (ontology tooling reads a product's artifacts only inside the Product Team's own environment) also stands; a sandbox copy is never used to get round it.
5. **What AI may do with no person present** (unattended upkeep). Without a person, AI may (a) apply security patches and minor updates to a sandbox's tooling, (b) rebuild a sandbox from its recorded definition, and (c) retire a sandbox that has been idle for 30 days with nothing linked to it. All of this stays within a **monthly spending cap**, and a person reviews the unattended work afterwards. Anything else is done only by a person (The Board, P-76, tech3-059, 10 December 2026; the limits are the ones Experimentation & Innovation 1 left to be agreed). **The cap** is 10% of the sandbox line in the Technical Team's monthly operating budget; once it is used, further upkeep in that month waits for a person (The Board, P-23, tech4-075, 11 December 2026). **The sandbox line** is a line of the Technical Team's operating budget, agreed by the team's consensus with the budget (fourth open register, tech4-067, settled by consent). The line's amount is set when the team agrees its operating budget; no amount is set yet, and no dollar figure is given here. *Agents' note:* the 10% is a Proposal figure, not checked against any cost data.
6. **Records of a retired sandbox.** The record store is **read-only**, readable only by the Sandbox steward and the role that made the record, and **every read is logged**. Write-ups are kept while their item is in the register, plus one year; agent logs are kept for 90 days. **A legal hold overrides** both periods (The Board, P-71, tech3-054, 10 December 2026). Besides write-ups and agent logs, the rule also covers: the sandbox's recorded definition and its change history; records of upkeep and isolation, including the person's later review of unattended upkeep (point 5); the access and read logs this point requires; and the sandbox's spending records. **Synthetic test data and build outputs are deleted at retirement**, not kept (The Board, P-24, tech4-076, 11 December 2026). No period is set for the record kinds P-24 adds. *Needs evidence:* no research note covers disposing of a non-production environment's contents under US federal or state law (states unknown) or Canadian federal or provincial law (evidence row tech4-091; The Board, E-01, adds notes only after a licence check). Spending records may also be books and records with their own retention under tax law; that is not checked here.

## Where it comes from

- Technical Team domain map, purpose: "Practices and tooling, not execution. The Technical Team runs nothing in production. Product Teams build, deploy and run their own products with what the Technical Team provides. Both keep their own sandboxes: Product Teams for product development, the Technical Team for tools development." (`ontologies/technical/domain-models/domain-map.md`).
- Technical Team domain map, Experimentation & Innovation, subdomain *Tools-development sandboxes*: "The non-production environments where the Technical Team develops and tests tools. Product Teams keep their own sandboxes for product development."
- Technical Team domain map, scope decision "Production operations": "None. The Technical Team runs only its own tools-development sandboxes."
- Technical Team domain map, Decisions from review, "Lab environments": "Both keep sandboxes: Product Teams for product development, the Technical Team for tools development."
- Technical Team context map, design principle 1 and the subdomain link Tools-development sandboxes to Technology research & experiments: "Tools are developed and tested in the Technical Team's own sandboxes, not in production" (`ontologies/technical/domain-models/context-map.md`).
- Steward survey, AI & Agent Engineering 12 (confirmed by The Board, 7 December 2026; `ontologies/technical/domain-models/decisions-steward-survey.md`): "A tools-development sandbox holds no customer or personal data unless Business Support's policy allows; holding forbidden data is a breach; tools tested in a breached sandbox are retested; kept records move to a store Records management & retention names before retirement." Point 3. Needs agreement from `bss-data-management-security`.
- Steward survey, Experimentation & Innovation 1: records still to be kept move to a Technical Team record store under Records management & retention's rules before a sandbox is retired. Point 3.
- Third open register, The Board's answers on policy content (`ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4, P-71, P-76 and P-78; The Board accepted the recommended option on each, `BOARD-ANSWERS.md`). Points 4 to 6. P-71 needs evidence.
- Fourth open register (`ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md` and `BOARD-ANSWERS.md`, 11 December 2026): P-21 (a copy of a product's application, point 4), C-05 (masking before hand-over, point 4; a Business Support privacy-policy rule), P-23 and tech4-067 (the cap and the sandbox line, point 5), P-24 (the records a retired sandbox leaves, point 6).

## Standing of this entry

Draft. A policy, not an invariant: a choice about how Durion divides the work between the Technical Team and the Product Teams, which a recorded decision could change. The domain map it cites is itself `status: draft`. The first half of point 1 ("runs nothing in production") is a rule of the whole Technical Team; it is restated here only as far as it bears on the sandboxes, and no team-wide entry exists for it yet. Points 4 to 6 are The Board's answers of 10 and 11 December 2026 and stay draft until carried into the catalog as accepted.

## Not settled by this rule

- Settled (The Board, P-23, 11 December 2026): the cap is 10% of the sandbox line (point 5). Still open: the line's own amount, set when the Technical Team agrees its operating budget.
- Settled (The Board, P-24, 11 December 2026): which record kinds besides write-ups and agent logs the rule covers (point 6). Still open: how long those added kinds are kept (needs evidence, tech4-091).
- How personal data is masked before product material enters a sandbox (point 4): a policy item for Business Support's Data Management & Security (C-05).
- Whether public data that relates to persons counts as personal data in a sandbox (evidence row tech4-093; US federal and state law, Canada federal; not checked).
- How a sandbox is kept separate from production systems and from Product Teams' sandboxes. That sits in the candidate capability Non-production isolation (`tech:capability/non-production-isolation`).
- Settled (Q-126, confirmed by The Board, 10 December 2026): a validation may run in a willing Product Team's own product-development sandbox, at that team's choice, under that team's own data rule (`tech:catalog/contract/cross-context-validation`, guarantee 10). This rule does not govern that sandbox.
- Whether joint experiments with a Product Team or a research partner run in the Technical Team's sandboxes on the same terms as the team's own work (the journey map uses Sandbox provisioning in those journeys; no rule is recorded).

## Governs

- [`../capabilities/sandbox-provisioning.md`](../capabilities/sandbox-provisioning.md)
