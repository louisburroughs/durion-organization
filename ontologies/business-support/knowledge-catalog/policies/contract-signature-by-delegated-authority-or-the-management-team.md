---
id: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/contract-support, bss:capability/contract-drafting, bss:capability/contract-negotiation-support, bss:capability/contract-ending-and-transfer-support, bss:capability/signature-routing]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md]
---

# Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them

Draft. Not agreed until a steward approves it.

1. **Contract support prepares.** Drafting and negotiating customer, partner and vendor contracts sits in Contract support. Drafting, negotiating or preparing a document binds nobody.
2. **Within the delegated limits,** a contract is signed under the delegated authority.
3. **Above the delegated limits,** a contract goes to the Management Team for signature.
4. **The limits are the Management Team's.** The Management Team sets the limit for delegated signature; Business Support publishes it in the service catalog.

## Where the rule is recorded

- Business Support domain map, Legal: "External contracts are signed, and IP assigned, by the Management Team."; Contract support row: "Drafting and negotiating customer, partner and vendor contracts. Contracts within delegated limits are signed under that authority; those above go to the Management Team for signature." (`ontologies/business-support/domain-models/domain-map.md`)
- Same map, Scope decisions, "Contract signature": "Delegated authority within limits; above the limits, Management Team signature."
- Same map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?": "The **Management Team**. Business Support publishes them in the service catalog."
- Management domain map: "Setting limits for outside buying, delegated contract signature and team pricing | Governance". (`ontologies/management/domain-models/domain-map.md`)
- Context maps: "Contract support | contracts above delegated limits | Out to the team" (Business Support); "Business Support Team | Governance | Contracts above delegated limits, for signature | Into the Management Team" (Management).

## Why it is a policy, not an invariant

It is Durion's choice of where signing authority sits, recorded in domain maps that are themselves `status: draft`. A later decision could change it. It states no law: what makes a signature bind the corporation (Delaware, US, and the corporate documents) is not in the RAG.

## Open questions

1. The delegated signature limit has no value (`CLAUDE.md`, Known gaps).
2. Which subdomain holds the delegated authority within the limits (Contract support or the Product Team's Sales & customer contracts) is not stated in the domain map (gap in `bss:journey/contract-request-to-signature`, stage 7).
3. The signer above the limits is named only as "the Management Team"; which role signs is an open role question (same gap). Governance keeps the list of who may bind the corporation.
4. Whether notices, terminations and assignments of contracts follow the same limits as new contracts is not recorded.
5. The Management Team may record a rule of its own for signature above the limits; if it does, this entry should point to it and not restate it.
