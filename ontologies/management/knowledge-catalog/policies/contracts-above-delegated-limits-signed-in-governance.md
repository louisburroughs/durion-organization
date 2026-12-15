---
id: mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/above-limit-contract-signature, mgmt:capability/delegated-limit-setting, mgmt:capability/signing-authority-register, mgmt:subdomain/governance]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
---

# Contracts above a delegated signature limit are signed in Governance

1. **Within the limit, a Contract support role signs.** Within a delegated signature limit, the signer is a Contract support role on Governance's list of delegated signatories; the one limit check is made in Signature routing, and Sales receives the signed result.[^6] A team may not sign an external contract above its limit.[^1]
2. **Above the limit, Governance.** Signing contracts above delegated limits sits in Governance (Strategy & Governance, Management Team). It is a reserved decision of the Management Team.[^2]
3. **Who sets and who publishes the limit.** The limit for delegated contract signature is set in Governance and published by Business Support in its service catalog.[^3]
4. **Who may sign.** The list of who may sign for or bind the company is kept in Governance.[^4]
5. **What the signature does not move.** What Durion owes a customer after a contract is signed stays with the Product Team, within delegated limits.[^5]

## Classification

`application-policy`: a choice of the operating model, recorded in the domain map, that a later decision could change. The value of the limit would be a `configurable-policy`; none is defined, so no entry states one.

## Open questions

- The values of the delegated signature limits are not defined (operating model, "To define"; `CLAUDE.md`, Known gaps). Until they are, no contract can be tested against one.
- Who on the list signs which kind of contract, and what the review tests, are not recorded.
- *Partly settled* (S&G 1, S&G 9): a company-level transaction or a product sale is signed only on the board's resolution and any required vote. What Delaware law (US) requires beyond that is not in the RAG. Canada is not covered.
- The other limits Governance sets (outside buying, team pricing) are not stated here; this entry covers signature only.

[^1]: `mgmt:rag/organizational-operating-model`, Product Teams and decision rights (evidence, a working draft): a team may not "sign external contracts above delegated limits".
[^2]: `ontologies/management/domain-models/domain-map.md`, Governance row ("signing contracts above delegated limits"); `ontologies/product-team/domain-models/context-map.md`, design principle 4 ("The Management Team decides on ... contracts above delegated limits").
[^3]: `ontologies/management/domain-models/domain-map.md`, Governance row and "Responsibilities confirmed in review"; Decisions from review, "Is there a separate delegated limit for service credits and refunds?" ("that Governance already sets and Business Support publishes in the service catalog").
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it ...?".
[^5]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns what Durion owes a customer after a contract is signed ...?".
[^6]: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md`, conflict 10 (the Board answered on 9 December 2026: the within-limit signer is a Contract support role on Governance's list; wording as facilitated in `facilitation.md`). The limit's value stays undefined.
