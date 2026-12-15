---
id: bss:catalog/policy/runtime-access-to-a-published-ontology
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/security-policy-risk, bss:subdomain/identity-access-management, bss:capability/security-policy-and-standards, bss:capability/access-provisioning, bss:capability/security-risk-assessment]
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (A1, A2, unattended operations)
  - ontologies/business-support/domain-models/reviews/runtime-policies/DRAFT.md (policy 1)
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, 14 December 2026)
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/business-support/domain-models/domain-map.md
---

# Access to a published ontology at run time

A runtime (a product, an AI agent or a tool that answers questions from an ontology while it runs) reads only a published revision of that ontology, through read-only views, and never writes to it. Every request is checked against the caller's own grants, at each boundary, and an AI agent never gets more than the person it acts for. The rules are set in Security policy & risk; Identity & access management applies them to Durion people's access. They bind every team and every product runtime, SilverGraph included, as a security policy a team accepts as it is, with help to meet it (The Board, 14 December 2026).

## Rules

1. **What may be read.** A runtime and its users read only a published revision, through the read-only views built from it. No runtime reads the authored sources, a staged revision or a working branch.
2. **Read-only.** No runtime credential carries write access to a published revision, its store or its index. Publishing is done by the product's delivery pipeline, under its own credential.
3. **Permission nodes.** Operation and permission nodes may be in a view a runtime reads (A1). They name a permission, never a person, a role holder or a grant. Who holds a permission lives only in access records, outside the ontology.
4. **Private facts stay private.** Private tool and catalog facts (the facts the checks build in memory) are not loaded into a runtime view or a shared store. A product that needs one of them at run time asks Security policy & risk for a risk assessment first.
5. **Tenant scope.** Every query a runtime makes for a customer carries that customer's tenant scope, and a view that holds customer content enforces it. A view that holds no customer or personal data (the generic graph) may be shared across tenants.
6. **Check at each boundary.** Authorization is checked against the permissions and the caller's grants (a) when the runtime retrieves data and (b) again when it runs a tool, with the caller's identity, never the runtime's own. A model's score, a mode or a match in the graph never stands in for that check.
7. **Least privilege for agents.** An AI agent acting for a person gets no more than that person's grants, and only the operations its tool design marks as callable by an AI agent.
8. **Unattended operations act for a named person.** An operation with no person behind it at the time acts for a named accountable person and uses that person's grants. The noted exceptions are automated system processes, such as scheduled jobs (cron) or system services (systemd): each one is listed as an exception under rule 9, with the grants it needs.
9. **Exceptions.** Only Security policy & risk grants an exception to rules 1 to 8 (A2). An exception is for a limited time and rests on a recorded security risk assessment. Each granted exception is reported to Enterprise risk (Management Team) on the existing security-risk link.

## Where it sits

- The content of rules 1 to 9, and every exception, is set in **Security policy & risk**.
- Granting, reviewing and revoking Durion people's access to runtime tools and stores sits in **Identity & access management**, which applies these rules and does not set them.
- A customer's own user accounts stay with the Product Team, under the security policy ([Security policies are published once](security-policies-published-once-for-every-team.md), point 7).
- Product Teams build rules 2, 5 and 6 into their runtimes; the Technical Team's tooling carries the caller's identity through a decision.

## Where the rule is recorded

- The Board's answers, 14 December 2026: A1 (permission nodes), A2 (exceptions) and unattended operations (`ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md`), on the draft policy 1 (`DRAFT.md` beside it).
- Rule 26 and guide 5, items 4 and 11: a runtime reads a published, generated revision, and authorization is checked at retrieval and again when a tool runs (`guidelines/product-ontology/05-contracts-and-tools.md`).
- Technical domain map, Decisions from review, 14 December 2026: operation and permission nodes name permissions, never their holders.

## Related rules

- [Access follows access policy](access-follows-access-policy.md) (Business Support Team): this entry is part of the access policy that grants follow.
- [Security policies are published once, for every team](security-policies-published-once-for-every-team.md) (Business Support Team).
- [Data sent to a hosted AI provider](data-sent-to-a-hosted-ai-provider.md) (Business Support Team).
- [AI agent log retention](ai-agent-log-retention.md) (Business Support Team).

## Open questions

None. Where an exception touches an approved standard, Standards is told (Business Support domain map, Decisions from review, "How are data classified, and do security policies other than runtime access have an exception route?", 15 December 2026, point 2). Where granting a new employee's access sits is settled (Business Support domain map, Decisions from review, "Where does granting a new employee's access to company systems sit", 4 December 2026: split).
