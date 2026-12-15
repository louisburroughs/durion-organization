---
id: mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/tmlu-procedure-stewardship, mgmt:subdomain/governance, mgmt:subdomain/employment-separation]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2)
---

# The TMLU procedures, and the original TMLUs for termination cases, sit in Governance

It states the Management Team's side of [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team), point 3, which asked for this agreement.

1. **The procedures.** The TMLU procedures sit in Governance (Strategy & Governance, Management Team).[^1]
2. **One framework.** The same TMLU framework applies to every team.[^2]
3. **Out to Business Support.** The TMLU procedures go from Governance to Business Support's TMLU facilitation, which facilitates TMLUs under them.[^3]
4. **Originals for termination cases only.** Governance holds the original TMLUs for cases that lead to termination. Teams keep their own TMLU records otherwise.[^4]
5. **To the termination case.** A termination case draws on the original TMLU: the original goes from Governance to Employment & separation.[^5]
6. **From the member's own team, only when the case starts.** Each team keeps its own originals, Product Teams and Business Support included; Governance receives an original only when a termination case starts, from the member's team, and it is stored in Governance.[^6]

## Classification

`application-policy`: recorded decisions on where the procedures and the originals sit. The content of the procedures would be further policy; it is not recorded, so no entry states it.

## Open questions

- The content of the TMLU procedures is not recorded. The operating model proposes parts (quarterly reviews, amendments as needed, confidential records, restricted AI access, and that acceptance procedures be ratified); it is a working draft and evidence only.
- What "a case that leads to termination" covers. When an original passes is settled (point 6); for a Management Team member the team keeps a copy (open register 2, mgmt2-065); what a Product Team or Business Support keeps then is not recorded.
- *Resolved* (Management domain map, open question 2, 7 December 2026): Management Team members have TMLUs.
- No context-map row carries the procedures to the Product, Technical or Management Teams' Responsibilities & TMLUs directly; the only row is to Business Support's TMLU facilitation.
- Which law applies to a TMLU as an employment record (US federal and the states involved, which are not listed; Canada by province) is not in the RAG; no law is stated here.

[^1]: `ontologies/management/domain-models/domain-map.md`, Governance row; Decisions from review, "Who owns the TMLU procedures?".
[^2]: `ontologies/management/domain-models/domain-map.md`, Team Management ("The same TMLU framework applies to every team").
[^3]: `ontologies/management/domain-models/context-map.md`, section 3, Business Support Team and Governance ("TMLU procedures", out to the team); `ontologies/business-support/domain-models/context-map.md`, Management Team, TMLU facilitation ("TMLU procedures", into Business Support).
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns the TMLU procedures?"; "Responsibilities confirmed in review" ("Holding original TMLUs for cases that lead to termination (teams keep their own records otherwise)"). `mgmt:rag/organizational-operating-model`, "Accountability through the TMLU" (evidence).
[^5]: `ontologies/management/domain-models/context-map.md`, section 1, Governance to Employment & separation ("Original TMLUs for termination cases"); domain map, Employment & separation row ("It draws on the original TMLUs that Governance holds").
[^6]: `ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md`, Confirmation 2 (The Board, 10 December 2026); open register 2, mgmt2-065; Technical Team Management 10.
