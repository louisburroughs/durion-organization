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
---

# Tools-development sandboxes are non-production and are for the Technical Team's tools development

The Technical Team's sandboxes are non-production environments for developing and testing its tools. The Technical Team runs nothing in production, and Product Teams keep their own sandboxes for product development.

## Statement

1. The Technical Team's tools-development sandboxes are **non-production** environments. The Technical Team runs nothing in production; its sandboxes are the only environments it runs.
2. They are for the Technical Team's **tools development**: developing and testing its tools. **Product Teams keep their own sandboxes** for product development.
3. A tools-development sandbox holds **no customer or personal data** (point 4). A sandbox found holding data it may not hold is in **breach**, and tools tested in a breached sandbox are **tested again** before they are relied on. Records still to be kept from a sandbox **move before it is retired**, to the record store in Tools-development sandboxes, under the retention schedule of Records management & retention, as a restricted store (point 6) (steward survey decisions, AI & Agent Engineering 12 and Experimentation & Innovation 1; open register, tech-047).
4. **What data may enter.** Only **synthetic or made-up data and the Technical Team's own test accounts** enter a tools-development sandbox; **no customer data and no personal data** (The Board, P-78, tech3-061, 10 December 2026; Business Support's Data Management & Security agreed this option, FINAL-SET A6). *Point to confirm:* whether public data and Durion's own non-personal artifacts (ontologies, contracts, specifications) are also allowed. FINAL-SET A6 records them as allowed; P-78's wording names only synthetic data and test accounts. Until it is confirmed, such data does not enter.
5. **What AI may do with no person present** (unattended upkeep). Without a person, AI may (a) apply security patches and minor updates to a sandbox's tooling, (b) rebuild a sandbox from its recorded definition, and (c) retire a sandbox that has been idle for 30 days with nothing linked to it. All of this stays within a **monthly spending cap**, and a person reviews the unattended work afterwards. Anything else is done only by a person (The Board, P-76, tech3-059, 10 December 2026; the limits are the ones Experimentation & Innovation 1 left to be agreed). No figure for the cap is decided.
6. **Records of a retired sandbox.** The record store is **read-only**, readable only by the Sandbox steward and the role that made the record, and **every read is logged**. Write-ups are kept while their item is in the register, plus one year; agent logs are kept for 90 days. **A legal hold overrides** both periods (The Board, P-71, tech3-054, 10 December 2026). *Needs evidence:* no research note covers disposing of a non-production environment's contents under US federal or state law (states unknown) or Canadian federal or provincial law.

## Where it comes from

- Technical Team domain map, purpose: "Practices and tooling, not execution. The Technical Team runs nothing in production. Product Teams build, deploy and run their own products with what the Technical Team provides. Both keep their own sandboxes: Product Teams for product development, the Technical Team for tools development." (`ontologies/technical/domain-models/domain-map.md`).
- Technical Team domain map, Experimentation & Innovation, subdomain *Tools-development sandboxes*: "The non-production environments where the Technical Team develops and tests tools. Product Teams keep their own sandboxes for product development."
- Technical Team domain map, scope decision "Production operations": "None. The Technical Team runs only its own tools-development sandboxes."
- Technical Team domain map, Decisions from review, "Lab environments": "Both keep sandboxes: Product Teams for product development, the Technical Team for tools development."
- Technical Team context map, design principle 1 and the subdomain link Tools-development sandboxes to Technology research & experiments: "Tools are developed and tested in the Technical Team's own sandboxes, not in production" (`ontologies/technical/domain-models/context-map.md`).
- Steward survey, AI & Agent Engineering 12 (confirmed by The Board, 7 December 2026; `ontologies/technical/domain-models/decisions-steward-survey.md`): "A tools-development sandbox holds no customer or personal data unless Business Support's policy allows; holding forbidden data is a breach; tools tested in a breached sandbox are retested; kept records move to a store Records management & retention names before retirement." Point 3. Needs agreement from `bss-data-management-security`.
- Steward survey, Experimentation & Innovation 1: records still to be kept move to a Technical Team record store under Records management & retention's rules before a sandbox is retired. Point 3.
- Third open register, The Board's answers on policy content (`ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4, P-71, P-76 and P-78; The Board accepted the recommended option on each, `BOARD-ANSWERS.md`). Points 4 to 6. P-71 needs evidence.

## Standing of this entry

Draft. A policy, not an invariant: a choice about how Durion divides the work between the Technical Team and the Product Teams, which a recorded decision could change. The domain map it cites is itself `status: draft`. The first half of point 1 ("runs nothing in production") is a rule of the whole Technical Team; it is restated here only as far as it bears on the sandboxes, and no team-wide entry exists for it yet. Points 4 to 6 are The Board's answers of 10 December 2026 and stay draft until carried into the catalog as accepted.

## Not settled by this rule

- Whether public data and Durion's own non-personal artifacts may enter a sandbox (point 4, point to confirm).
- The figure of the monthly spending cap for unattended upkeep (point 5).
- Which contents of a sandbox other than write-ups and agent logs are records (point 6).
- How a sandbox is kept separate from production systems and from Product Teams' sandboxes. That sits in the candidate capability Non-production isolation (`tech:capability/non-production-isolation`).
- Settled (Q-126, confirmed by The Board, 10 December 2026): a validation may run in a willing Product Team's own product-development sandbox, at that team's choice, under that team's own data rule (`tech:catalog/contract/cross-context-validation`, guarantee 10). This rule does not govern that sandbox.
- Whether joint experiments with a Product Team or a research partner run in the Technical Team's sandboxes on the same terms as the team's own work (the journey map uses Sandbox provisioning in those journeys; no rule is recorded).

## Governs

- [`../capabilities/sandbox-provisioning.md`](../capabilities/sandbox-provisioning.md)
