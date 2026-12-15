---
id: bss:catalog/policy/data-sent-to-a-hosted-ai-provider
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/privacy-data-protection, bss:subdomain/security-policy-risk, bss:capability/privacy-requirements-publication, bss:capability/data-protection-impact-checks, bss:capability/security-risk-assessment, bss:capability/security-policy-and-standards]
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (B1, B2, B3, provider contracts, model dependency, fixes 1 to 3)
  - ontologies/business-support/domain-models/reviews/runtime-policies/DRAFT.md (policy 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 19)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-19)
---

# Data sent to a hosted AI provider

A hosted AI provider (a company that runs an AI model outside Durion and answers requests sent to it) receives Durion data only under an approved **data-handling entry**: a record saying which kinds of data that provider may receive, for which products, on which contract terms. Some data never goes to any provider. What does go is cut down to what the decision needs, and personal data goes only masked. The rules are set in Security policy & risk and Privacy & data protection, and bind every team as a security and privacy policy a team accepts as it is, with help to meet it (The Board, 14 December 2026).

## Rules

1. **Never sent:** payment card data (P-19); secrets, keys and credentials; another tenant's data.
2. **What an approved entry allows** (B1): catalog content and minimised customer data. Personal data only when masked. Each entry says which of these kinds the provider may receive, and for which products.
3. **Minimise.** Send only what the decision needs: ids, the candidate list and the fields the question requires. Mask or remove personal data where the decision does not need it.
4. **Conditions for an entry.** An entry is approved only when the provider's contract gives:
   - (a) a data processing agreement naming Durion as the business and the provider as service provider or processor, with the terms California's privacy rules require of a service provider (Cal. Code Regs. tit. 11, § 7051; US, California; read by Legal), not only "no selling or sharing". Other US states and Canada are added when the states and provinces involved are known (E-02, E-03, parked);
   - (b) where data is processed and stored, by named region;
   - (c) no training or fine-tuning on Durion's data without Durion's written consent;
   - (d) a stated retention period;
   - (e) a list of sub-processors, notice of new ones, and a right to object;
   - (f) incident notice within a stated time, short enough for Durion to meet its own breach-notification duties;
   - (g) the intellectual-property terms for catalog content, set by Product portfolio management (Management Team) once per provider, inside that provider's entry (B2). It is asked again only when a provider's terms fall short or the catalog's IP owner is undecided. There is no approval per product.
5. **Zero data retention** (B3): required wherever personal or customer data is sent, and counted only once it is in the contract. An offer on a web page is not enough.
6. **Who holds the contract.** Procurement (Management Team) holds the shared contract for a provider several teams use. A Product Team's own provider stays under that team's contract until it joins Procurement's shared list. Either way the contract must give the conditions in rule 4.
7. **How a provider is approved.** A Product Team or the Technical Team asks for an entry. Privacy & data protection makes a data protection impact check; Security policy & risk makes a security risk assessment; Legal (Contract support) drafts the provider's data terms; Product portfolio management sets the terms in 4(g); the contract holder (rule 6) signs. Security policy & risk publishes the entry. The entry is reviewed when the terms change, or yearly.
8. **A refused entry.** A refused data-handling entry counts as a failed check and returns the vendor to the Technical Team.
9. **Without an entry,** a product may still use a provider for content that is not personal, not customer data and not catalog content (synthetic data, or public data that relates to no person), or run the model inside its own environment, where none of these conditions applies.
10. **Where a model dependency is recorded.** Which provider and model a product depends on is recorded in the product's shipped-component record (Technical decision Architecture & Standards 9), which names the data-handling entry it relies on. Business Support's decision Coaching & Advice 19 is read with it.

## Where it sits

- The entry's security side, its publication and any exception sit in **Security policy & risk**; the data protection impact check and the masking rule sit in **Privacy & data protection**.
- Drafting the provider's data terms sits in Legal (Contract support, Business Support). The IP terms sit in Product portfolio management (Management Team). The shared contract sits in Procurement (Management Team).
- Product Teams check their entry before sending data.

## Jurisdiction

US first. Rule 4(a) names California's rule only; which other US states' laws apply is not known (E-02). Canada (federal): under PIPEDA, Durion stays accountable for personal information it sends a processor, must give comparable protection by contract, and should tell people their information may be processed in another country ([OPC guidelines on processing across borders](https://www.priv.gc.ca/en/privacy-topics/airports-and-borders/gl_dab_090127/)); that makes 4(b) and a notice to Canadian customers matter more there. EU or UK customers would add transfer rules; not researched.

## Where the rule is recorded

- The Board's answers, 14 December 2026: B1, B2, B3, who holds a provider's contract, where a model dependency is recorded, and fixes 1 to 3 from the checks (`ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md`), on the draft policy 2 (`DRAFT.md` beside it).
- Catalog content is proprietary business intellectual capital by default (`guidelines/product-ontology/03-knowledge-authority.md`); it goes to a hosted provider only where Business Support's policy allows (`guidelines/product-ontology/05-contracts-and-tools.md`).
- No payment card data (P-19; [Security policies are published once](security-policies-published-once-for-every-team.md), point 6).

## Related rules

- [Privacy requirements are published once, for every team](privacy-requirements-published-once-for-every-team.md) (Business Support Team): points 13 to 15 (card data, masking).
- [Security policies are published once, for every team](security-policies-published-once-for-every-team.md) (Business Support Team).
- [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) (Business Support Team).
- [AI agent log retention](ai-agent-log-retention.md) (Business Support Team): a legal hold reaches a provider's copy.

## Open questions

1. The US states and Canadian provinces involved (E-02, E-03, parked), and so Durion's own breach-notification deadlines, which decide whether a provider's incident notice in 4(f) is short enough.
2. Context-map rows for provider approvals (parked by Product Development, Delivery Practices & Tooling and Strategy & Governance).
