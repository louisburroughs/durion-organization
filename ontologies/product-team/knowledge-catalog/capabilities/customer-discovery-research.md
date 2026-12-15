---
id: pt:catalog/capability/customer-discovery-research
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-discovery-research]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - pt:rag/research-note-research-participants-consent-and-payments
  - pt:catalog/capability/opportunity-assessment
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 9)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-42, C-03)
---

# Customer discovery research

Actively explores customer problems through interviews, surveys and observation, beyond what arrives as feedback. It produces findings on a customer problem; it states no need for the roadmap and decides nothing.

## Where it sits

Customer feedback & discovery subdomain, Customer Experience domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The graph marks the capability `basis: proposal`: the domain map describes the subdomain as "Turning questions, complaints and signals into needs for the roadmap" and does not mention research the team starts itself (open question 1).

## Roles

- Accountable: Customer insight steward (`pt:role/customer-insight-steward`).
- Contributing: Product designer (`pt:role/product-designer`: use of discovery findings as design input); Practitioner researcher (`pt:role/practitioner-researcher`: turning of discovery findings into ontology evidence).
- In `pt:journey/new-product-proposal`, stage 2, the Customer insight steward works beside the Venture proposer and the Product marketer; the graph gives neither of those two roles an edge to this capability.
- In `pt:journey/customer-discovery-research`, stage 2, Business Support's Privacy officer (`bss:role/privacy-officer`) is named; the graph gives that role no edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: interviews and observation depend on rapport and on probing what customers leave unsaid; AI helps plan, run surveys and analyse.

## Starts when

Either of these, both from the journey map:

- The team needs to understand a customer problem that feedback alone does not explain (trigger of `pt:journey/customer-discovery-research`), and a research question is framed (its stage 1).
- A new product idea is being assessed and the problems of the customers it would serve are to be explored (`pt:journey/new-product-proposal`, stage 2, "Assessment of the opportunity"). How the question reaches Customer feedback & discovery from New product & ontology proposals is open: no context-map row carries it (open question 3).

## Ends when

Findings on the customer problem are recorded against the research question and are available to product design (outcome of `pt:journey/customer-discovery-research`; graph edge to Product design & UX, "use of discovery findings in product design"). Stating the findings as needs for the roadmap is not part of this capability: it is Customer need synthesis (`pt:capability/customer-need-synthesis`, same subdomain; stage 4 of the same journey).

In `pt:journey/new-product-proposal` the findings are available to the Customer insight steward as evidence of customer needs for the [opportunity assessment](opportunity-assessment.md), which names that role as contributing "evidenced customer needs beyond the existing product's scope".

## Exceptions

Settled by the sources:

- Findings are asked for as a need for the roadmap. They are not one: "feedback & needs" reach Product roadmap & improvement from this subdomain (context map), and needs are stated in Customer need synthesis.
- Findings are treated as deciding a venture. They decide nothing: "The Management Team decides whether to authorize a new venture" (domain map, Product Evolution).

- **Research into a new product idea sits here, including among non-customers.** Customer feedback & discovery applies the Research privacy safeguards (Knowledge acquisition & practitioner research), widened to cover it; Marketing studies the new market (steward survey, Product Evolution 9). The findings are the evidence of customer needs that New product & ontology proposals draws on.

Not settled; each is an open question:

- No customer agrees to take part, or too few to answer the research question.
- A participant withdraws, or asks that what they said not be used.
- What a customer says reveals a support matter, an incident or a complaint (whether and how it passes to Customer support).
- How people who are not customers (prospects, or the customers a new product would serve who are not customers of the existing product) are approached: the context map connects Prospects to Marketing only, and Domain practitioners to Knowledge acquisition & practitioner research only.
- Draft policy content set by The Board on 10 December 2026 (open register 3, P-57 and P-52; P-52 marked "needs evidence"; P-57 narrowed, evidence for part of it: taking part voluntarily, being free to withdraw, and hearing the purpose, the recording and the use of the material first match US federal recording law and Canada's research-ethics policy (TCPS 2), which may not apply to Durion (`pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4). Still needs evidence: state law, Canadian privacy law, and whether these points meet consent rules for non-customers (pt5-083)): every discovery study follows the practitioner research safeguards, plus five points (voluntary, never affecting service; discovery use only; purpose, recording, viewers and retention explained first; non-customers approached only where agreed; findings name needs, never a person). Recordings are deleted 90 days after findings are written, masked notes and transcripts kept 2 years, consent records as long as the material plus 12 months (P-12 governs consent records: The Board, 11 December 2026, open register 4, C-03; P-52 follows P-12); masked means names, contacts, ids, faces and voices removed or pseudonymised. Contract guarantees 7 and 8.
- Draft policy content set by The Board on 11 December 2026 (open register 4, P-42; marked "needs evidence"): nobody uses research material beyond the safeguards unless the participant gives fresh, separate consent for the new use and the team agrees by consensus, recorded by the Consensus facilitator. Non-customers are approached only where the team has agreed by consensus, for that study, who is approached and how; if reached through a customer, partner or other organisation, that organisation has agreed too. The Customer insight steward brings the request and keeps the record. Contract guarantees 7 and 9.

## Rules it depends on

- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the requirements apply to every team and are accepted as given. The policy states no requirement and no law, and neither does this entry.
- No Product Team policy or invariant governs this capability yet.
- Product Team context map, design principle 5 ("What is personal stays in the team") is about TMLU records and coaching; it is not a rule about customers' personal data and is not relied on here.

Jurisdiction: research with customers handles personal data of the people who take part. Which law applies (US federal law and the law of the US states involved, which are not listed; then Canada) is not stated here, because the RAG holds no source for it. See Open questions and the run's notes (`evidence_needed`).

## Used by

- `pt:journey/new-product-proposal`, stage 2, "Assessment of the opportunity".
- `pt:journey/customer-discovery-research`, stages 1 ("Framing of the research question"), 2 ("Recruitment of customers and privacy safeguards") and 3 ("Interviews, surveys and observation"). Not taken through phase 5.
- `pt:journey/feature-delivery`, stage 3, "Design of the user experience". Not taken through phase 5.
- The journey map also names it as where a practitioner-research question goes "where the question is about customer needs rather than domain meaning" (Product Ontology journeys, "Leads to").

## Specification

[`../specifications/customer-discovery-research.feature`](../specifications/customer-discovery-research.feature)

## Contract

[`../contracts/customer-discovery-research.md`](../contracts/customer-discovery-research.md) (draft)

## Open questions

1. Settled for a new product idea (steward survey, Product Evolution 9): research into it, including among non-customers, sits in Customer feedback & discovery. Still open: whether other research the team starts itself sits here; the domain map's wording for the subdomain covers only questions, complaints and signals that arrive.
2. Privacy safeguards for customer research: settled which apply (Product Evolution 9): the Research privacy safeguards, widened to cover customer and non-customer research. Their content for discovery research is set as draft (open register 3, P-57 and P-52). Still open: no row carries the published privacy requirements to Customer feedback & discovery. No law is stated because the RAG holds no source.
3. No context-map row carries the findings to Product design & UX (the graph edge exists, the row does not) or to Knowledge acquisition & practitioner research. The rows "feedback & needs" (Product roadmap & improvement) and "Evidence of customer needs" (New product & ontology proposals) carry them to the two Product Evolution subdomains (`pt.undecided.discovery-findings-handover`, narrowed, open register 3, pt3-046 code 7).
4. No external-party row connects Customers to Customer feedback & discovery. Customers reach Customer support ("support requests") and Customer success & accounts ("renewals, reviews"); whether research participants are approached through one of those, or a row is missing, is not recorded.
5. Whether the findings may identify a customer or a person. *Proposed* (as in the opportunity assessment entry, open question 4): findings state problems by kind and name no person; what participants said stays where it is held.
6. Who may be researched for a new product idea, when the customers it would serve are not customers of the existing product. Settled in part (Product Evolution 9): non-customers may be, under the widened Research privacy safeguards. Settled as draft (open register 4, P-42): who agrees that they are approached (the team by consensus, for each study, and any organisation they are reached through). Settled (open register 5, pt5-057, option A): P-42 settles it, so `pt.undecided.research-with-non-customers` retires; an approach to a non-customer without the team's consensus for the study is declined with `pt.not-permitted.discovery-research-outside-safeguards`. Whether that meets consent law stays an evidence item (pt5-083). Still open: by which route they are approached (open question 4).
7. Whether findings are confirmed by anyone other than the Customer insight steward before they are used, and whether the Product designer's part in framing the question (journey stage 1) is a contribution or a shared accountability.
8. What happens when no or too few customers take part, when a participant withdraws, and when research reveals a support matter.
9. Settled as draft (open register 3, P-52; open register 4, C-03): recordings deleted 90 days after findings are written, masked notes and transcripts kept 2 years, consent records as long as the material plus 12 months; a legal hold stops deletion (domain map, Decisions from review, legal holds and retention). The evidence behind the periods is not yet in the RAG.
