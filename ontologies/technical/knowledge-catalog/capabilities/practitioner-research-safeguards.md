---
id: tech:catalog/capability/practitioner-research-safeguards
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/practitioner-research-safeguards]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason, roles and relations to bss:subdomain/privacy-data-protection and bss:subdomain/records-management-retention)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Practitioner research methods; scope decision "Security, identity & compliance")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, "Practitioner research methods | Ontology engineering methods | practitioner evidence" and "Practitioner research methods | Domain agent methods | interview & observation agents"; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 3, "Domain practitioners | Practitioner research methods | method pilots"; section 4, Product Teams row "Practitioner research methods | practitioner research methods | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Knowledge acquisition & practitioner research | practitioner research methods | Into the Product Team")
  - ontologies/business-support/domain-models/context-map.md (section 4, Technical Team rows; no privacy or retention row)
  - ontologies/business-support/domain-models/journey-map.md (Setting and maintaining privacy requirements, stage 5)
  - ontologies/technical/domain-models/journey-map.md (Releasing a practitioner research method, stage 2 and its gap; Updating practitioner research safeguards after an outside change; Starting a new product's ontology, stage 5)
  - ontologies/product-team/domain-models/journey-map.md (Running a round of practitioner research, stages 3 and 7 and the gap at stage 3)
  - guidelines/product-ontology/04-practitioner-research.md (Safeguards, Proposed)
  - guidelines/product-ontology/README.md (rule 13, Proposed; Status)
  - mgmt:rag/organizational-operating-model
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/capability/privacy-requirements-publication
  - pt:catalog/capability/research-privacy-safeguards
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
---

# Practitioner research safeguards

Sets the safeguards that practitioner interviews and observation must follow (graph description).

## Where it sits

Subdomain **Practitioner research methods**, in the Technical Team's **Knowledge Engineering** domain: "Methods and safeguards for AI-assisted interviews and observation of domain practitioners" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The safeguards reach Product Teams with the practitioner research methods, on the row "Practitioner research methods | practitioner research methods | Out to the team" (Technical context map, section 4), which the Product Team map receives in **Knowledge acquisition & practitioner research** ("practitioner research methods | Into the Product Team"). The coupling is an **open host service** (section 2). A cross-domain contract for the row is written with this entry. Inside the Technical Team, the row "Practitioner research methods | Domain agent methods | interview & observation agents" carries them to the agents that conduct interviews and observation.

The graph relates the capability to two Business Support subdomains: **Privacy & data protection** ("the privacy policy applied by the safeguards") and **Records management & retention** ("the retention and legal-hold rules to be carried out by whoever holds the research records"). Business Support's privacy requirements are published once, for every team "including the Technical Team" (Business Support policy, point 2). But no context-map row carries privacy requirements or the retention schedule to the Technical Team (Business Support context map, section 4, Technical Team; Business Support privacy contract, open question 2; retention policy, open question 2).

## Roles

- **Accountable:** Practitioner research methodologist (`tech:role/practitioner-research-methodologist`).
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`): "Safeguards for agents taking part in interviews and observation".
- Named with it at stage 5 of `bss:journey/privacy-requirements-lifecycle`: the Product engineer and the Practitioner researcher (Product Team), with Secure coding and Research privacy safeguards.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Safeguards on consent and confidentiality need an accountable person; a named person may be required by law (jurisdiction to check)." An AI agent may draft or compare; a person holding the Practitioner research methodologist role sets the safeguards. Whether any law requires a named person is not in the RAG (Jurisdiction).

## Starts when

- In `bss:journey/privacy-requirements-lifecycle` (stage 5, "Building of requirements into product practice"): privacy requirements have been published and explained to teams (stage 4), and are to be built into practitioner research practice.
- In `tech:journey/practitioner-safeguard-update` (stages 2 and 3): Business Support changes a privacy or retention rule, or a change in applicable law is reported, and the effect on the safeguards is assessed.
- In `tech:journey/practitioner-research-method-release` (stage 2, "Definition of safeguards"): a new or revised interview or observation method is being designed.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: a person holding the Practitioner research methodologist role has set the safeguards, new or revised, and they are offered to Product Teams with the practitioner research methods, each stating the published privacy requirements and retention rules it follows. What follows is not this capability: applying them in a team's research sits in the Product Team's Research privacy safeguards; telling teams that a safeguard changed has no capability (gap, `tech:journey/practitioner-safeguard-update`, stage 4).

## Exceptions

Settled by a domain map, a context map, the guidelines or a catalog rule:

- **What the safeguards ask.** Informed consent and authorization before recording; minimal sensitive data; restricted access to recordings and transcripts; defined retention with deletion when it ends; personal details kept out of the catalog and the graph ([policy](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md), points 1 to 5; *Proposed* in the operating model and guide 4, not ratified).
- **They follow Business Support; they add no requirement of their own.** Privacy requirements sit in Privacy & data protection and are accepted as they are; the retention period is set in Records management & retention ([Business Support privacy policy](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md); [retention policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), point 1). The safeguards set no privacy requirement and no retention period, and choose no US state or Canadian province (policy, point 6).
- **A draft is not a safeguard.** A safeguard drafted with AI help stands only once the Practitioner research methodologist has set it (graph mode reason; candidate).
- **The Product Team runs the research and holds its records.** "The Technical Team owns the research methods and the interview-agent tooling. The Product Team runs the research" (guide 4); whoever holds a record carries out the retention rule (retention policy, point 2). The Technical Team approves or stops no team's research, obtains no consent and holds no team's research records (Technical context map, design principles 1 and 2; open host service).
- **How far they bind.** The safeguards are offered for adoption; they bind a Product Team only where Standards approves them or where they carry Business Support's privacy policy (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 1). The rest is method, adopted because it helps; rule 13 of the product-ontology guidelines is still *Proposed*.
- **The team doing the research keeps the personal data.** It records consent and keeps the personal data in its own restricted store under the retention schedule; sensitivity follows Business Support's data classification; a privacy referral to Privacy & data protection runs alongside the research and does not stop it (decided 7 December 2026, Business Support survey decisions, Data Management & Security 18; policy, point 9).
- **Evidence is pseudonymous.** Practitioner evidence is attributed to a pseudonymous research record in the RAG and names stay in the team's restricted research store; an inventory lists personal-data material by kind and passes it to the team's Research privacy safeguards (decided 7 December 2026, Product Team survey decisions, Product Ontology 4; policy, point 10).

Not settled; each is an open question:

- In what form consent is recorded (open question 1).
- Which jurisdictions' law applies (open question 2).
- The retention period's evidence and its place in the published retention schedule (draft periods set by P-12 and C-03; open question 3).
- How the Technical Team learns that a privacy or retention rule changed, and how teams learn that a safeguard changed (open questions 4 and 5).

## Rules it depends on

- [Practitioner research safeguards: consent, minimal data, restricted access, defined retention](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md) (Technical Team, draft; written with this entry).
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).

## Jurisdiction

No law is stated here. The RAG holds no source on consent to record an interview or observation, or on the privacy of research participants: not for the US (federal or any state; for Delaware, the entity, nor for the states where practitioners are, which are not recorded), and not for Canada (federal or any province). The Business Support RAG holds two Canadian federal guidance documents on employee records and on retention and disposal of personal information; they are not about research participants and are not relied on here. Each point a law might settle is listed in the run notes as evidence needed. Beyond the US and Canada (for example the EU or the UK), research with practitioners there would bring further privacy law; not researched.

## Used by

- `bss:journey/privacy-requirements-lifecycle`, "Setting and maintaining privacy requirements", stage 5, Building of requirements into product practice. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/practitioner-research-method-release` (stage 2), `tech:journey/practitioner-safeguard-update` (stages 2 and 3), `tech:journey/agent-interview-method-adaptation` (1), `tech:journey/new-product-ontology-start` (5), `pt:journey/practitioner-research-round` (3).

## Specification

[`../specifications/practitioner-research-safeguards.feature`](../specifications/practitioner-research-safeguards.feature)

## Contract

[`../contracts/practitioner-research-safeguards.md`](../contracts/practitioner-research-safeguards.md) (draft), and the cross-domain contract for the row "practitioner research methods", written with this entry: [`../contracts/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md`](../contracts/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md) (draft).

## Personal data

None in the safeguards: they describe how research treats practitioners' data, by kind, and name no person. The research records they govern (recordings, transcripts, consent) are personal data, held by the Product Team that runs the research, not here.

## Open questions

1. **Consent.** "How a practitioner's consent is obtained and recorded is not defined" (gap, `pt:journey/practitioner-research-round`, stage 3). The safeguards ask for informed consent and authorization before recording (policy, point 1). Who records it is decided (the team doing the research; Data Management & Security 18); the form of the record is not (`tech.undecided.consent-recording-not-defined`).
2. **Jurisdiction.** "Which US states' privacy and recording-consent rules apply depends on where practitioners are; the states are not listed. Canada would differ if practitioners there are interviewed" (gap, `tech:journey/practitioner-research-method-release`, stage 2). Existing code `bss.undecided.privacy-jurisdictions-in-scope`.
3. **Retention period.** Set as draft policy content (P-12, third open register): raw research material is deleted 12 months after the study ends; consent records are kept as long as the material plus 12 months (C-03); de-identified findings are kept while the product exists. Still open: the evidence P-12 marks as needed, and the period's place in the published retention schedule (retention policy, open question 1; existing code `bss.not-found.no-retention-period-published`).
4. **Notice of a changed rule.** `tech:journey/practitioner-safeguard-update` starts when Business Support changes a privacy or retention rule; no context-map row carries privacy requirements, the retention schedule or a change to them to the Technical Team (`tech.undecided.privacy-rule-change-route-not-agreed`). Needs agreement from `bss-data-management-security`.
5. **Notice of a changed safeguard.** "No capability covers notifying teams of a safeguard change, and there is no record of which teams use which research method" (gap, `tech:journey/practitioner-safeguard-update`, stage 4); `tech.undecided.safeguard-change-notice-not-defined`.
6. **A named accountable person.** The mode reason says a named person "may be required by law (jurisdiction to check)". No source in the RAG; evidence needed.
8. **Role question, parked:** who holds the Practitioner research methodologist role belongs in the Management domain map's open questions.
