---
id: bss:catalog/policy/ai-agent-log-retention
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/records-management-retention, bss:subdomain/privacy-data-protection, bss:subdomain/security-operations-incident-response, bss:capability/retention-schedule-management, pt:capability/production-ai-agent-oversight]
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (C1, C2, C3, action trail, fix 5)
  - ontologies/business-support/domain-models/reviews/runtime-policies/DRAFT.md (policy 3)
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-67)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-19)
  - ontologies/business-support/domain-models/domain-map.md
---

# AI agent log retention

An AI agent's decision log records ids, versions and outcomes, never what a person wrote, and is kept for 13 months. Request text, where a product is allowed to keep it, is kept for 30 days. Logs tied to a security incident have their own, longer period. The team that runs the runtime keeps the logs, deletes them by age, pauses deletion for a legal hold and records each disposal. The periods are set in Records management & retention, under the rule that the retention schedule and legal holds reach everything Durion holds (The Board, 14 December 2026).

## Rules

1. **What a decision log records:** the decision id and version, the ontology revision, the provider and model version, the candidate ids, the outcome (*resolved*, *ambiguous*, *unknown*, *error*), the chosen capability or tool id, timing and cost, a pseudonymous caller id and the tenant id.
2. **What it does not record:** request or response text, arguments' values, personal data, secrets or payment card data (P-19). A product may record request text only where its decision definition says why, Privacy & data protection agrees, and the text is masked.
3. **A production agent's action trail holds record ids only:** never names, contacts or request text. The trail falls under the access policy, the periods below and de-identification before review.
4. **Decision logs are kept 13 months** (C1), then deleted.
5. **Allowed request text is kept 30 days** (C2), then deleted.
6. **Security-incident logs** (C3): logs tied to a security incident are kept by Security operations & incident response for their own period, set by Records management & retention and never less than 2 years (Canada, federal: under PIPEDA a record of every breach of security safeguards is kept 2 years ([OPC](https://www.priv.gc.ca/en/privacy-topics/business-privacy/breaches-and-safeguards/privacy-breaches-at-your-business/gd_pb_201810/)); The Board, C3).
7. **Before review,** telemetry used to improve the ontology is de-identified first (P-67): names, contacts and account ids removed; where that is impossible, a data protection impact check is made and access is restricted to the review. Telemetry never changes the catalog or the graph by itself.
8. **Legal holds.** A hold placed through Records management & retention pauses disposal of the logs it names, including any copy a provider keeps, until the hold is lifted.
9. **Who keeps and disposes:** the team that runs the runtime. It deletes by age, pauses deletion for a legal hold, records each disposal, and tells Records management & retention on request. In a Product Team this sits in **SRE** (`pt:capability/production-ai-agent-oversight`); for SilverGraph, the Durion Product Team.
10. **A longer period wins.** Where a log is also a record that federal or state law, or Canadian law, requires to be kept longer (for example an employment record), the longer period applies.

## Where it sits

- The periods, and holds, are set in **Records management & retention**; the holder carries them out ([The retention schedule and legal holds reach everything](retention-schedule-and-legal-holds-reach-everything.md)).
- What a log may contain, and de-identification before review, sit in **Privacy & data protection**.
- Incident logs are kept in **Security operations & incident response**.
- Product Teams (SRE) and the Durion Product Team build rules 1 to 9 into their runtimes; the Technical Team's observability tooling lets a holder delete by age, pause for a hold and record a disposal.

## Jurisdiction

US first: US state rules on keeping personal data are not researched, and the states are not listed (E-02, parked). Canada: the 2-year floor in rule 6 follows Canada's federal rule on breach records (PIPEDA; OPC page above; The Board, C3). The floor rests on Canadian federal law only; no US source for it is held; PIPEDA's principle that personal information is kept only as long as needed points the same way as rule 4, not separately researched here.

## Where the rule is recorded

- The Board's answers, 14 December 2026: C1, C2, C3, personal data in an action trail, and fix 5 (SRE keeps and disposes) (`ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md`), on the draft policy 3 (`DRAFT.md` beside it).
- Guide 5, item 10: a runtime records ids, versions and outcomes, not the request text (`guidelines/product-ontology/05-contracts-and-tools.md`).
- P-67 (de-identification before review; [privacy requirements](privacy-requirements-published-once-for-every-team.md), point 9) and P-19 (no card data).

## Related rules

- [The retention schedule and legal holds reach everything Durion holds](retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team).
- [Privacy requirements are published once, for every team](privacy-requirements-published-once-for-every-team.md) (Business Support Team).
- [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) (Business Support Team): the action trail stays under the access policy.
- [Data sent to a hosted AI provider](data-sent-to-a-hosted-ai-provider.md) (Business Support Team).

## Open questions

1. The exact period for security-incident logs above the 2-year floor is not set.
2. No context-map row carries the retention schedule to SRE or to the Technical Team (parked by Product Development and Delivery Practices & Tooling).
3. **Evidence still needed.** The 2-year floor in rule 6 rests on Canadian federal law only. A US source (federal or state) for keeping records of security breaches is not held.
