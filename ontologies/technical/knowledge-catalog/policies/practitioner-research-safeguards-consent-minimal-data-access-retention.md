---
id: tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [tech:subdomain/practitioner-research-methods, tech:capability/practitioner-research-safeguards, tech:capability/research-method-piloting]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - guidelines/product-ontology/04-practitioner-research.md
  - guidelines/product-ontology/README.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1 and 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
---

# Practitioner research safeguards: consent, minimal data, restricted access, defined retention

The safeguards below are **proposed** in the operating model and in the product-ontology guidelines (guide 4 and rule 13, both tagged *Proposed*); the operating model lists "practitioner research safeguards" among the decisions to ratify before scaling. This entry records them where they sit; it does not make them ratified.

## Statement

Practitioner research (AI-assisted interviews and observation of domain practitioners) follows these safeguards:

1. **Informed consent.** Informed consent and authorization are obtained before recording.[^1]
2. **Minimal sensitive data.** Research records what the knowledge needs, not more.[^1]
3. **Restricted access.** Access to recordings and transcripts is restricted.[^1]
4. **Defined retention.** Retention for recordings and transcripts is defined, and they are deleted when it ends.[^1] The period is set in Records management & retention (Business Support), and whoever holds the records carries it out.[^2]
5. **Knowledge, not people's data.** Personal details are kept out of the knowledge catalog and the knowledge graph; they hold knowledge, not people's data.[^3]
6. **They follow Business Support's policies.** The safeguards follow Business Support's privacy and records policies.[^3] Those policies bind every team as they are; the safeguards add no privacy requirement and set no retention period of their own.[^4]
7. **Where it sits.** The safeguards are set in the Technical Team's Practitioner research methods ("Methods and safeguards for AI-assisted interviews and observation of domain practitioners"). The Technical Team owns the research methods and the interview-agent tooling; the Product Team runs the research.[^5] A pilot of a new method runs inside a willing Product Team's research, and that team holds the recordings, transcripts and consent; Practitioner research methods keeps only de-identified findings about the method.[^6]
8. **How far they bind.** The safeguards are offered for adoption. They bind a Product Team only where Standards approves them or where they carry Business Support's privacy policy.[^7]
9. **Who keeps the personal data.** The team doing the research records consent and keeps the personal data in its own restricted store under the retention schedule; its sensitivity follows Business Support's data classification. A privacy referral to Privacy & data protection (Business Support) runs alongside the research and does not stop it.[^8]
10. **Pseudonymous evidence.** Practitioner evidence is attributed to a pseudonymous research record in the RAG; practitioners' names stay in the team's restricted research store. An inventory of existing material lists personal-data material by kind and passes it to the team's Research privacy safeguards.[^9]

## Classification

`application-policy`: a choice about how Durion runs practitioner research, proposed in the operating model (a working draft, which is evidence and not policy) and in the guidelines. It states no law. Whether any of points 1 to 4 is also required by law, and in which jurisdiction, is not recorded in the repository: the RAG holds no source on consent to record an interview, or on the privacy of research participants, for the US (federal or any state) or Canada (federal or any province).

## Open questions

1. In what form informed consent is recorded (gap in `pt:journey/practitioner-research-round`, stage 3). Who records it is settled in point 9.
2. Which US states' privacy and recording-consent rules apply, which depends on where practitioners are; whether Canadian federal or provincial law applies when practitioners in Canada are interviewed (gap in `tech:journey/practitioner-research-method-release`, stage 2).
3. No retention period is set for research recordings and transcripts (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, open question 1).

[^1]: Operating model, "From evidence to approved knowledge": "Proposed safeguards: obtain informed consent and authorization, minimize sensitive data, restrict access and define retention for recordings and transcripts" (`mgmt:rag/organizational-operating-model`); guide 4, Safeguards (Proposed); guidelines rule 13 (Proposed).
[^2]: `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, points 1 and 2.
[^3]: Guide 4, Safeguards (Proposed): "They follow Business Support's privacy and records policies"; "Keep personal details out of the catalog and the graph: they hold knowledge, not people's data."
[^4]: `bss:catalog/policy/privacy-requirements-published-once-for-every-team`, points 2 to 4; Technical context map, design principle 2 ("The only binding constraints are standards the Management Team's Standards subdomain has approved, and Business Support's security and privacy policies").
[^5]: Technical domain map, Knowledge Engineering, Practitioner research methods; guide 4, last paragraph.
[^6]: Technical survey decisions, Knowledge Engineering 7 (`ontologies/technical/domain-models/decisions-steward-survey.md`), confirmed by The Board on 7 December 2026.
[^7]: Technical survey decisions, Knowledge Engineering 1; rule 13 of the product-ontology guidelines is still *Proposed*, so no safeguard is yet approved in Standards.
[^8]: Business Support survey decisions, Data Management & Security 18 (`ontologies/business-support/domain-models/decisions-steward-survey.md`), confirmed by The Board on 7 December 2026; where each team's restricted store sits still needs agreement between the teams named there.
[^9]: Product Team survey decisions, Product Ontology 4 (`ontologies/product-team/domain-models/decisions-steward-survey.md`), confirmed by The Board on 7 December 2026.
