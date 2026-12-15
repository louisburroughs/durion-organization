---
id: mgmt:catalog/capability/supplier-claim-pursuit
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/supplier-claim-pursuit]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from review, who owns disputes and litigation, which subdomain holds them, every claim whoever the other party is, legal advice from a third-party expert service)
  - ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes & claims; Business Support Team and Disputes & claims)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/supplier-or-third-party-claim, stages 3 and 4)
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and journeys)
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/outside-counsel-instruction
  - mgmt:catalog/contract/dispute-settlement-and-resolution
  - bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
---

# Claim pursuit

Pursues the corporation's claims against suppliers and any other party that has failed to meet what it owes the corporation.

## Where it sits

Disputes & claims subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph links it to Procurement ("raising of the supplier failure; source of the vendor relationship and performance record"), to Business Support's Contract support ("source of the supplier contract and its history") and to a Product Team's Purchasing & outside services ("report of a failure by a supplier the team bought from"). Taking the claim in is `mgmt:capability/lawsuit-and-claim-intake`; engaging outside counsel is `mgmt:capability/outside-counsel-instruction`; bringing the claim to its end is `mgmt:capability/dispute-settlement-and-resolution`. Outside counsel is an external party that connects through Disputes & claims' anti-corruption layer (context map, section 3).

The graph's slug says "supplier", but the label and description cover any other party: the domain map's decision is that Disputes & claims covers every claim by or against the company, whoever the other party is.

## Roles

- Accountable: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`).
- Contributing: none in the graph.
- The journey names only the Disputes and claims coordinator at stages 3 and 4. The Disputes and claims lead decides within the delegated limit, the CEO above it, the board for a material matter (Risk & Compliance 13; P-24).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: third-party. Reason given in the graph: assessing a claim and pursuing it is legal work by outside counsel; a role holder decides whether and how hard to pursue. For a third-party capability the mode describes Durion's part: AI helps assemble and assess what the claim rests on; a person decides.

## Starts when

A claim by the corporation against a supplier or another party is recorded in Disputes & claims (`mgmt:journey/supplier-or-third-party-claim`, stage 2, before stage 3).

## Ends when

The claim reaches recovery, a settlement or the decision to abandon it, and the matter is passed to dispute settlement and resolution (journey stage 5; `mgmt:catalog/contract/dispute-settlement-and-resolution`, Inputs, "in other journeys, Claim pursuit").

## Exceptions

Settled by the sources:

- A claim of the corporation is pursued in Disputes & claims, whoever the other party is; Business Support's Legal domain supports and does not direct ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), points 1 to 3).
- Legal judgement on the claim comes from outside counsel; a Management role instructs them and works with the result (policy, point 6; graph provider).
- A claim is pursued only on a person's decision, never on an AI assessment alone (graph mode reason, candidate).
- Nothing is agreed with the other party here; the end of the claim is recorded in dispute settlement and resolution (that contract, guarantees 1 and 2).
- Who decides whether a claim is worth pursuing, and how hard. *Decided 10 December 2026 (third open register, P-24 and R-18):* the Disputes and claims lead (the relabelled coordinator) inside a delegated limit; the board if the matter is above the board's material figure, admits wrongdoing publicly, is a criminal or regulator action, restricts a product or involves a founder or a board member; the CEO in between. *Set 11 December 2026 (fourth open register, P-01, mgmt4-061; draft; figures not checked against a Durion number):* the lead's limit is 1% of the annual operating budget per matter and the material line 5%. Still open: the dollar values, fixed at the first operating budget; until then they have no value.

Not settled; each is an open question:

- When outside counsel is needed: the journey says "with counsel where needed" (stage 4) and records no test.
- How a team's report of a supplier failure reaches Disputes & claims (no context-map row). *Decided 10 December 2026 (The Board, second confirmation cycle, C-19):* when a vendor issue with a corporate or shared vendor becomes a claim, the Corporate buyer hands the contract facts to Disputes & claims on the row Procurement to Disputes & claims ("Contract facts for a vendor claim"), and lawsuit and claim intake confirms whether it is a claim. *Third open register (mgmt3-044):* `mgmt.undecided.vendor-issue-to-claim-handover` is raised here again, narrowed to when a vendor issue, or a finding that a supplier owes the corporation, becomes a claim; it retires when that point is set. A fraud finding arrives on the row Accounting & financial reporting to Disputes & claims (steward survey Risk & Compliance 15).
- Whether a claim on a supplier a Product Team bought from is pursued by the team or here (Business Support journey gap; see Open questions).

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft), points 1, 2, 3 and 6.
- [Legal advice comes from a third-party expert service](../../../business-support/knowledge-catalog/policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft): the same choice on the side that supports the case.
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): it bears on the vendor relationship a supplier claim rests on.
- No external constraint is linked. Limitation periods, demand and notice requirements, and the protection of legal communications (US federal law and the law of each US state involved, including Delaware for the entity; in Canada, federal and provincial law) are not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/supplier-or-third-party-claim`, stage 3, "Decision to pursue", and stage 4, "Pursuit of the claim, with counsel where needed".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/suspected-financial-fraud` (stage 5), `mgmt:journey/vendor-performance-issue` (stage 4), `bss:journey/vendor-failure-advice` (stage 5) and `pt:journey/team-vendor-dispute` (stage 5).

## Specification

[`../specifications/supplier-claim-pursuit.feature`](../specifications/supplier-claim-pursuit.feature)

## Contract

[`../contracts/supplier-claim-pursuit.md`](../contracts/supplier-claim-pursuit.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 13):* within delegated limits a Disputes and claims lead decides to pursue; above a limit the CEO, once Governance lists it; the board for material matters. Still open: the dollar values of the limits (P-24 and P-01 set what is material and the shares) (journey gap, stage 3). A fraud finding that caused a loss comes straight from Accounting & financial reporting (Risk & Compliance 15).
2. When outside counsel is needed for a pursuit ("where needed", stage 4). For the steward: it decides whether every pursuit goes through Outside counsel instruction.
3. No context-map row carries a team's report from a Product Team's Purchasing & outside services. Needs agreement from `pt-finance`. *Decided:* the contract facts for a vendor claim come from Procurement on the row "Procurement to Disputes & claims" (The Board, second confirmation cycle, C-19, 10 December 2026; the vendor relationship and performance record goes with them as the record of the issue), and a fraud finding from Accounting & financial reporting on its row (steward survey Risk & Compliance 15).
4. The Management context-map row from the Business Support Team carries legal advice and case support into Disputes & claims only; nothing carries what the claim needs to Business Support (`bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`, open question 1). The graph names Contract support as the source of the supplier contract; the row names no subdomain. Needs agreement from `bss-legal`.
5. Whether a claim on a supplier a Product Team bought from is pursued by the team or in Disputes & claims: `bss:journey/vendor-failure-advice`, stage 5, records this as a gap, while the domain map's decision says Disputes & claims covers every claim by or against the company.
6. How the outcome of a pursuit reaches Procurement for the update of supplier risk (journey stage 6): no context-map row.
7. Whether the slug should drop "supplier": the label already reads "Claim pursuit". The id is stable; only the label may change.
8. How legal privilege is kept when AI assists and when other subdomains supply material. No source; see this run's notes (`evidence_needed`).
