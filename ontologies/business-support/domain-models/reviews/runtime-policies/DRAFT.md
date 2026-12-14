---
id: bss:review/runtime-policies-draft
status: draft
owner: bss-data-management-security
date: 2026-12-14
---

# Three runtime policies: draft for The Board

Guide 5 ("Runtime decisions over the ontology") and rule 26 point to three Business Support policies that are not written: the access policy, a data-handling policy for hosted AI providers, and how long AI agent logs are kept (Technical domain map, Decisions from review, 14 December 2026). This file drafts all three. **Every numbered rule below is a Proposal** from the Data Management & Security agent. None is a decision until The Board records it in a "Decisions from review" table. Each would bind every team and every product runtime, SilverGraph included, as a security or privacy policy a team accepts as it is, with help to meet it.

Jurisdiction: US first. Which US states' privacy laws apply depends on where customers and staff are, and the states are not listed (parked, E-02 and E-03). Canada is noted where it differs. EU or UK customers would add transfer rules for hosted providers; not researched.

---

## 1. Access to a published ontology at run time

### What it rests on

- A grant of access rests on an access policy set in Security policy & risk; Identity & access management applies it and does not set it. The policy itself is not written (`ontologies/business-support/knowledge-catalog/policies/access-follows-access-policy.md`, open question 1).
- Identity & access management covers Durion people's access only; a customer's own user accounts are created in the Product Team's environment under the security policy (`security-policies-published-once-for-every-team.md`, point 7).
- A runtime reads only a published, validated, generated revision, through read-only views, and never writes to it; a model's choice grants no permission (rule 26, `guidelines/product-ontology/README.md`). Authorization and tenant scope are checked when data is retrieved and again when the tool runs; whether a tool is available and who may call it is checked live, never inferred from the graph (guide 5, items 4 and 11).
- Operation and permission nodes name permissions, never their holders (Technical domain map, Decisions from review, 14 December 2026).
- In this repository the tool facts and catalog facts are private graphs, built in memory, never in the RDF export and never read by the graph tool (`CLAUDE.md`, `scripts/tool_facts.py`, `scripts/catalog_facts.py`).

### Proposed policy

1. *Proposal.* **What may be read.** A runtime and its users may read only a published revision, through the read-only views built from it. No runtime reads the authored sources, a staged revision or a working branch.
2. *Proposal.* **Read-only.** No runtime credential carries write access to a published revision, its store or its index. Publishing is done by the product's delivery pipeline, under its own credential.
3. *Proposal.* **Permission nodes.** Operation and permission nodes may be in a view a runtime reads. They name a permission, never a person, a role holder or a grant. Who holds a permission lives only in access records, outside the ontology.
4. *Proposal.* **Private facts stay private.** Private tool and catalog facts (the facts the checks build in memory) are not loaded into a runtime view or a shared store. A product that needs one of them at run time asks Security policy & risk for a risk assessment first.
5. *Proposal.* **Tenant scope.** Every query a runtime makes on a customer's behalf carries that customer's tenant scope, and a view that holds customer content enforces it. A view that holds no customer or personal data (the generic graph) may be shared across tenants.
6. *Proposal.* **Check at each boundary.** Authorization is checked against `permissions.yaml` and the caller's grants (a) when the runtime retrieves data and (b) again when it runs a tool, with the caller's identity, never the runtime's own. A model's score, a mode or a match in the graph never stands in for that check.
7. *Proposal.* **Least privilege for agents.** An AI agent acting for a person gets no more than that person's grants, and only the operations its tool design marks as callable by an AI agent.
8. *Proposal.* **Where it sits.** The content of rules 1 to 7, and any exception, is set in **Security policy & risk**. Granting, reviewing and revoking Durion people's access to runtime tools and stores sits in **Identity & access management**, which applies these rules. Customer user accounts stay with the Product Team (point 7 above).

### Choices for The Board

**A1. May a runtime view include operation and permission nodes?**
- (a) Yes, permissions only, never holders. *Recommended:* it matches the 14 December decision and lets an access review trace a capability to a permission.
- (b) No; the runtime reads `permissions.yaml` directly.
- (c) Yes, including grants. Not recommended: it puts who-has-what into a widely read store.

**A2. Who may grant an exception to rules 1 to 7?**
- (a) Security policy & risk, time-limited, with a recorded risk assessment. *Recommended:* the policy's author judges the risk; nobody gates routine work.
- (b) No exceptions.
- (c) The Management Team (Enterprise risk). Needs agreement from `mgmt-risk-compliance`.

### Effect on other teams

Product Teams (DevOps) build rules 2, 5 and 6 into their runtimes. The Technical Team's tooling must carry the caller's identity through a decision. Workplace technology & support (Management) works within these rules for staff tools. The open overlap on where granting a new employee's access sits (Identity & access management or Workplace technology & support) is not settled here.

---

## 2. Data sent to a hosted AI provider

### What it rests on

- The curated catalog is proprietary business intellectual capital by default (`guidelines/product-ontology/03-knowledge-authority.md`); catalog content goes to a hosted AI provider only where Business Support's policy allows (guide 5).
- No payment card data enters any Durion store, log or AI-agent context (P-19; security policy point 6, privacy requirement 13).
- Personal data is masked before product material leaves the Product Team's environment for a sandbox (privacy requirements 14 and 15).
- The Management Team (Procurement) buys an AI model provider's contract; which products depend on which model sits in the Technical Team's recommendation and adoption register (`ontologies/business-support/domain-models/decisions-steward-survey.md`, Data Management & Security 4, Procurement Advisory 4 and 5).
- A runtime records ids, versions and outcomes, not the request text (guide 5, item 10).

### Proposed policy

1. *Proposal.* **Never sent:** payment card data (P-19); secrets, keys and credentials; another tenant's data.
2. *Proposal.* **Sent only under an approved entry:** catalog content, personal data and customer data go to a provider only where that provider has an approved **data-handling entry** saying which of these kinds it may receive, for which products.
3. *Proposal.* **Minimise.** Send only what the decision needs: ids, the candidate list and the fields the question requires. Mask or remove personal data where the decision does not need it.
4. *Proposal.* **Conditions for an entry.** An entry is approved only when the provider's contract (held by Procurement) gives:
   - (a) a data processing agreement naming Durion as the business and the provider as service provider or processor, with no selling or sharing;
   - (b) where data is processed and stored, by named region;
   - (c) no training or fine-tuning on Durion's data without Durion's written consent;
   - (d) a stated retention period, and zero data retention where personal or customer data is sent;
   - (e) a list of sub-processors, notice of new ones, and a right to object;
   - (f) incident notice within a stated time, short enough for Durion to meet its own breach-notification duties.
5. *Proposal.* **How a provider is approved.** A Product Team or the Technical Team asks for an entry. Privacy & data protection makes a data protection impact check; Security policy & risk makes a security risk assessment; Legal (Contract support) reads the terms; Procurement holds the contract. Security policy & risk publishes the entry. The entry is reviewed when the terms change or yearly.
6. *Proposal.* **Without an entry,** a product may still use a provider for non-personal, non-customer, non-catalog content (synthetic or public data that relates to no person), or run the model inside its own environment, where none of these conditions applies.

### Worked example: TypeSafe (Jev), from its public terms

From `ontologies/technical/rag/sources/research-notes/runtime-orchestration-primary-sources.md`, findings 51 to 59 (vendor pages read by the Technical agents; evidence of what TypeSafe says, not of what the law requires). **This is not an approval.**

| Condition | TypeSafe's public terms | Result |
| --- | --- | --- |
| 4a DPA, service provider, no selling | DPA is part of the MCA; names CCPA only, TypeSafe as service provider, no selling or sharing (finding 53, [DPA](https://typesafe.ai/legal/data-processing)) | **Meets** for California; other states unknown |
| 4b Where processed | Hosted in the US; no other region stated; the DPA states no region (findings 52, 53) | **Falls short**: no named region in the contract |
| 4c No training | Privacy policy: not used for training; MCA: not without prior consent; DPA silent (findings 52, 53, [privacy policy](https://typesafe.ai/legal/privacy-policy), [MCA](https://typesafe.ai/legal/mca)) | **Meets in part**: the contract term allows training with consent; Durion would need to refuse consent in writing |
| 4d Retention, zero retention | No fixed period ("as long as reasonably necessary"); zero data retention for enterprise customers on request, stated on the docs' legal page only (finding 52, [docs](https://docs.typesafe.ai/introduction)) | **Falls short** on a stated period; zero retention **unknown** until it is in a signed contract |
| 4e Sub-processors | General authorization, 15 days to object; list on `trust.typesafe.ai`, not on the allow-list (finding 53) | **Meets** on notice and objection; the list itself **unknown** |
| 4f Incident notice | 72 hours (finding 53) | **Meets**, if 72 hours fits Durion's duties (open question 2) |
| Rule 1 secrets | API uses a Bearer key held by Durion (finding 54) | Durion's own duty: the key is a secret, never in a log |

Net: on its public terms TypeSafe could take non-personal, non-catalog content today (rule 6). It would need a contract term on region and retention, zero data retention, and the sub-processor list before an entry for personal or customer data. Catalog content needs choice B2.

### Choices for The Board

**B1. What may go to a provider with an approved entry?**
- (a) Catalog content and minimised customer data; personal data only masked. *Recommended:* runtime decisions need catalog content, and masking keeps the privacy risk low.
- (b) Everything rule 1 does not forbid.
- (c) Catalog content only; no customer or personal data to any hosted provider.

**B2. Is sending catalog content to a provider a privacy question or an intellectual-property question?**
- (a) Both: this policy sets the data conditions, and Product portfolio management (Management, Strategy & Governance) agrees whether a product's catalog may leave Durion. *Recommended:* the catalog is Durion's IP, which Management owns. Needs agreement from `mgmt-strategy-governance`.
- (b) This policy alone decides.

**B3. Is zero data retention required for personal or customer data?**
- (a) Yes. *Recommended:* it removes the provider's copy from the retention and legal-hold problem, and TypeSafe and others offer it.
- (b) No; a stated retention period of at most 30 days is enough.

### Effect on other teams

Procurement (Management) adds the 4a to 4f terms to provider contracts. Legal (Contract support) reads them. The Technical Team's register records which products use which provider and model, and the entry each relies on. Product Teams check their entry before sending data. US: which state laws beyond California's apply is unknown (E-02). Canada: under PIPEDA, Durion stays accountable for personal information it sends a processor, must give comparable protection by contract, and should tell people their information may be processed in another country ([OPC guidelines on processing across borders](https://www.priv.gc.ca/en/privacy-topics/airports-and-borders/gl_dab_090127/); Canada, federal). That makes 4b and a notice to Canadian customers matter more there.

---

## 3. How long AI agent logs and decision telemetry are kept

### What it rests on

- The retention schedule and legal holds reach AI agent logs; Records management & retention sets the rules and the holder carries them out. No period for agent logs is set (`retention-schedule-and-legal-holds-reach-everything.md`).
- A runtime records ids, versions and outcomes, not the request text (guide 5, item 10).
- Evidence used to review a rule is de-identified first (P-67, privacy requirement 9). No card data in any log (P-19).
- Durion has no figure in the repository for this period. The options below are Proposals.

### Proposed policy

1. *Proposal.* **What a log records:** the decision id and version, ontology revision, provider and model version, the candidate ids, the outcome (*resolved*, *ambiguous*, *unknown*, *error*), the chosen capability or tool id, timing and cost, a pseudonymous caller id and the tenant id.
2. *Proposal.* **What it does not record:** request or response text, arguments' values, personal data, secrets or card data. A product may record request text only where its decision definition says why, Privacy & data protection agrees, and the text is masked and kept under the shorter period in choice C2.
3. *Proposal.* **Before review,** telemetry used to improve the ontology is de-identified (P-67): names, contacts and account ids removed; otherwise a data protection impact check and access restricted to the review. Telemetry never changes the catalog or graph by itself.
4. *Proposal.* **Legal holds.** A hold placed through Records management & retention suspends disposal of the logs it names, including any copy a provider keeps, until the hold is lifted.
5. *Proposal.* **Who keeps and disposes:** the team that runs the runtime (for a product, its Product Team; for SilverGraph, the Durion Product Team). It disposes at the end of the period, records that it did, and tells Records management & retention on request.

### Choices for The Board

**C1. How long are decision logs (rule 1 content) kept?**
- (a) 13 months. *Recommended:* long enough to compare a full year and to investigate an incident found late; short enough that ids-only logs are low risk.
- (b) 90 days. Least risk, but too short for yearly review or threshold recalibration.
- (c) 3 years, matching the TMLU record period (P-20). More evidence, more to protect, and no reason found for that length.

**C2. How long may allowed request text (rule 2 exception) be kept?**
- (a) 30 days, then deleted. *Recommended:* enough to debug a failure; text is where personal data hides.
- (b) The same period as C1.

**C3. Does an incident's security log follow C1?**
- (a) No: logs tied to a security incident are kept by Security operations & incident response under the incident record's period, to be set. *Recommended:* an investigation can outlast C1.
- (b) Yes, C1 for all.

### Effect on other teams

Product Teams and the Durion Product Team build rules 1, 2 and 5 into their runtimes. The Technical Team's observability tooling must let a holder delete by date and suspend deletion for a hold. Federal and state rules may set minimum periods for some records (for example employment records); where a log is also such a record, the longer period wins. US state rules on retaining personal data are not researched (E-02). Canada: PIPEDA's principle that personal information is kept only as long as needed points the same way as C1 (a); not separately researched here.

---

## Questions for the topic agents

- **`pt-product-development`:** Can a Product Team's runtime carry the caller's identity and tenant scope to both checks (policy 1, rule 6)? Can it log ids only (policy 3, rules 1 and 2) and still debug? Who in DevOps keeps and disposes of logs?
- **`tech-delivery-practices-tooling`:** Can the observability tooling delete by age, pause for a hold and record disposal (policy 3, rules 4 and 5)? Does the publication pipeline keep its write credential apart from runtime credentials (policy 1, rule 2)?
- **`tech-ai-agent-engineering`:** Does the register record which entry a product's model use relies on (policy 2, rule 5)? Is the TypeSafe reading above correct, and does the zero-retention offer appear in any contract text? Which operations do tool designs mark as callable by an AI agent (policy 1, rule 7)?
- **`mgmt-risk-compliance`:** Does 72-hour incident notice fit Durion's breach-notification duties in the states involved and in Canada? Should exceptions go to Enterprise risk (A2 c)? Do any obligations in the register set a minimum period for decision logs?
- Also needs agreement from `mgmt-strategy-governance` (B2) and `bss-legal` and `bss-procurement-advisory` (policy 2, rules 4 and 5).

## Open questions

1. The US states and Canadian provinces involved (E-02, E-03, parked): they decide which privacy laws bind telemetry and provider transfers.
2. Durion's own breach-notification deadlines, by state and in Canada: not researched; they set how short 4f must be.
3. Candidate for the allow-list: `trust.typesafe.ai` (TypeSafe's sub-processor list), not read.
4. Knock-on files, if adopted: `access-follows-access-policy.md`, the two published-once policies, the retention-schedule entry and `retention-schedule-management.md`; guide 5's pointer text; Business Support and Technical context maps (a row carrying the retention schedule and provider entries to the Technical Team and Product Teams).
