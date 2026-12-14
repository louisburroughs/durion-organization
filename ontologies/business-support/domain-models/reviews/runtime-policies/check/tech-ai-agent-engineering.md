---
agent: tech-ai-agent-engineering
date: 2026-12-14
status: draft
---

# Check of the runtime policies draft: AI & Agent Engineering

## Answers

**Register (policy 2, rule 5).** No. The register sits in Reusable frameworks & components and holds each released model integration and the teams that adopted it (Technical `decisions-steward-survey.md:22`). Which products depend on which model is not kept there. Model provider watch reads it from each product's shipped-component record (`knowledge-catalog/capabilities/recommendation-and-adoption-register.md:80`, `model-provider-watch.md:68`). Nothing records the data-handling entry a model use relies on. See the conflict below.

**TypeSafe reading.** It matches findings 51 to 59, with three corrections:
- 4c: the MCA says "not without prior consent" (finding 52). It does not say the consent must be *written*. So Durion does not have to refuse anything. The gap is that the contract does not require written consent, and the DPA is silent.
- 4a and 4b: the DPA also carries the EU standard contractual clauses and the UK addendum (finding 53). That matters only beyond the US and Canada.
- Zero retention: the note finds it only on the docs' legal page (finding 52). None of the findings on the MCA, the DPA or the privacy policy mentions it. It is **not shown in any contract text read**, and that is not the same as shown to be absent.

**Callable by an AI agent (policy 1, rule 7).** Each operation has `callers.ai_agent`, set to `none`, `with_person` or `unattended` (`ontologies/_templates/tool-operations.yaml:94-97`). Across the four `permissions.yaml` files, 844 of 3,006 permissions are `unattended`. The other 2,162 are `with_person` or `none`. These are designs for this organization ontology only. No product has tool designs yet.

## Agreement with recommendations

- **A1 (a): agree.** It matches the 14 December decision that operation and permission nodes name permissions, never holders (Technical domain map, line 156).
- **A2 (a): agree.**
- **B1 (a): agree.**
- **B2 (a):** not my domain. I can live with it.
- **B3 (a): agree.** Zero retention needs a contract term, not a docs page.
- **C1 (a): agree.** Rule 1 keeps the provider and model version, which model provider watch needs to tell teams when a model changes.
- **C2 (a): agree.**
- **C3 (a):** not my domain. I can live with it.

## Cross-team conflicts

1. **Where model dependencies are recorded.** The draft (`DRAFT.md:62`, `:113`) and Business Support's `decisions-steward-survey.md:40` (Coaching & Advice 19) place them in the register. Technical `decisions-steward-survey.md:50` (Architecture & Standards 9) and the two catalog entries above place them in shipped-component records. This would change a specification's outcome: where model provider watch, and an entry review, read from. Needs agreement from `tech-architecture-standards`.
2. **Unattended agents and rule 7.** Rule 7 bounds an agent by "that person's grants". An `unattended` operation has no person present (template, line 97). The rule as written either forbids all 844 such operations or leaves them unbounded. This would change a specification's outcome.

## Proposals

- *Proposal.* Each model integration release names the data-handling entry it relies on. Model provider watch also tells adopting teams when a provider's terms change, which triggers the entry review in rule 5. This builds on `model-integration` and `model-provider-watch`. Adopting it needs a decision on conflict 1 and on whether "model changes" covers changes to terms.
- *Proposal.* For rule 7, an unattended agent runs under a service grant that Identity & access management issues. That grant is limited to the operations marked `unattended`. Needs agreement from `bss-data-management-security`.
- *Proposal.* The MCP generator carries `ai_agent` into the tool catalog and leaves `none` operations out of any agent catalog. Product `permissions.yaml` files would need that field.
