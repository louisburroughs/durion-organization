---
id: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/disclosure-policy, mgmt:capability/outbound-disclosure-compliance-check, mgmt:subdomain/governance, mgmt:subdomain/compliance]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# What leaves the company passes the disclosure gate

Points 2 and 5 touch Compliance and Finance & Investor Relations: needs agreement from `mgmt-risk-compliance` and `mgmt-finance-investor-relations`.

1. **The disclosure policy sits in Governance.** The disclosure policy is one of the operating rules kept in Governance.[^1]
2. **One gate, two halves.** Anything leaving the company passes one disclosure gate in Governance, which gives one decision with Compliance's check as an input and tells the submitter.[^2]
3. **Only what is approved under the policy leaves.** Only information approved under the disclosure policy leaves the company.[^3]
4. **Internal models stay inside.** Internal plans and the portfolio model are never exposed directly.[^3]
5. **Investors.** Reporting to investors and shareholders is done under the disclosure policy, which controls what may be said to investors.[^4]

## Classification

`application-policy`: a design rule of the Management context map and a responsibility recorded in the domain map. The content of the disclosure policy itself (what may leave, and to whom) would be a `configurable-policy`; it is not recorded, so no entry states it.

## Open questions

- The content of the disclosure policy is not recorded anywhere.
- Which material must pass the gate is not defined (gap in `mgmt:journey/outbound-disclosure-check`, stage 1): whether "anything leaving the company" reaches a contract sent to a counterparty, a board pack, a covenant report or a Product Team's own messages to its customers. *Partly settled* (S&G 10): deal material passes before it leaves; a briefing or media answer a person gives needs nothing more.
- Point 3 is recorded for Finance & Investor Relations towards investors and regulators; that it holds for every domain rests on point 2.
- No law is stated. Which US federal or state rules, or Canadian rules, bind what a company may or must disclose is not in the RAG.

[^1]: `ontologies/management/domain-models/domain-map.md`, Governance row ("the disclosure policy").
[^2]: `ontologies/management/domain-models/context-map.md`, section 3, External parties ("Anything leaving the company passes the disclosure gate in Governance and Compliance"); `ontologies/management/domain-models/decisions-steward-survey.md`, Strategy & Governance 10 (one decision in Governance, with Compliance's check as an input).
[^3]: `ontologies/management/domain-models/context-map.md`, section 2, "Finance & Investor Relations → investors and regulators" ("Only information approved under the disclosure policy leaves the company. Internal plans and the portfolio model are never exposed directly.").
[^4]: `ontologies/management/domain-models/domain-map.md`, Existing investor relations row; `ontologies/management/domain-models/context-map.md`, section 1, Governance to Existing investor relations ("Disclosure policy"; "Controls what may be said to investors").
