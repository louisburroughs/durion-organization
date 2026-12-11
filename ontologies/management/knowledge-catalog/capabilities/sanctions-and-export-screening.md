---
id: mgmt:catalog/capability/sanctions-and-export-screening
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/sanctions-and-export-screening]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from review, who owns trade compliance)
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, role and mode; none agreed)
  - bss:catalog/capability/trade-compliance-advice
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-023)
---

# Sanctions and export screening

Screens the parties the corporation deals with, and the transactions the trade-compliance programme covers, against sanctions and export restrictions, and decides what follows a match.

This entry states no law. The repository holds no source on sanctions or export controls (see Open questions and the run's evidence list).

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) By decision, Compliance owns the programme and the screening, each Product Team classifies its own product, and Business Support's Legal domain advises.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Trade compliance officer (`mgmt:role/trade-compliance-officer`).
- Contributing: none recorded in the graph.
- In the journeys that use it: the Account executive (Product Team) refers a prospective customer and acts on the result; the Corporate buyer proposes a vendor; the Regulatory advisor (Business Support Team) advises on a match.

## How it is done

Candidate. Mode: deterministic, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: screening against lists is programmable and takes almost no time; deciding what follows a match needs a person.

## Starts when

A Product Team refers a prospective customer, Procurement proposes a vendor, or a screening list changes (`mgmt:journey/sanctions-screening`, trigger). In `pt:journey/lead-to-signed-contract` it starts at stage 2, when the Account executive refers the prospect before terms are agreed.

## Ends when

The party is cleared or blocked, the decision is recorded, and the one who referred the party has the result to act on (`mgmt:journey/sanctions-screening`, outcome).

## Exceptions

Settled by a recorded decision:

- Someone other than Compliance is asked to decide a screening result. The screening sits in Compliance; Business Support's advice is advice and a Product Team's classification of its product is not a screening ([policy](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)).
- A counterparty in a financing or a corporate transaction is screened here, not in the diligence findings of `mgmt:capability/due-diligence-support` (a note, not a condition on the diligence; third open register, mgmt3-055). The counterparty stays behind Strategy's anti-corruption layer.
- Before a team signs its own vendor contract inside its limits, a Compliance screening result is always on record (third open register, P-11, Business Support's policy content; `bss-legal`).

Not settled; each is an open question:

- What may be disclosed to a blocked party after a match (US federal sanctions and trade first, Canada second). A research note "Dealing and communicating with sanctioned parties" is to be added once its sources' licence is known (third open register, E-07, mgmt3-114); none is in the RAG.

- A true match: whether a report or a licence application must follow is not modelled (gap, `mgmt:journey/sanctions-screening`, stage 3).
- A screening list changes: how existing customers are rescreened, and what happens to a live subscription on a match (gap, same journey, stage 5).
- A self-service sign-up: whether its screening is automated in the billing or sign-up flow (gap, `pt:journey/self-service-subscription`, stage 2).
- A vendor chosen by a team: how a team's vendor reaches screening (gap, `bss:journey/vendor-selection-advice`, stage 5).

## Rules it depends on

- [The trade-compliance programme and the screening sit in Compliance](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md) (Management Team, draft).
- [Obligations published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): where the restrictions screened against are obligations, they are published there. Whether the programme cites the obligations register is open.
- Context-map design rule: the only constraints a team must accept as they are include legal obligations (`CLAUDE.md`, context-map design rules). No catalog rule states that a screening result is such a constraint; see Open questions.

## Used by

- `pt:journey/lead-to-signed-contract`, stage 2, "Trade screening of the prospect".
- `mgmt:journey/sanctions-screening`, stages 2, 3 and 5.
- Also, per the journey maps: `pt:journey/self-service-subscription` (stage 2), `pt:journey/product-trade-classification` (stage 6), `bss:journey/trade-compliance-advice` (stage 4), `bss:journey/vendor-selection-advice` (stage 5), `mgmt:journey/corporate-purchase`, `mgmt:journey/corporate-vendor-lifecycle` and `mgmt:journey/shared-vendor-contracting` (stage 2 of each), `mgmt:journey/strategic-partnership-planning` (stage 2), `mgmt:journey/above-limit-contract-signature` (stage 4).

## Specification

[`../specifications/sanctions-and-export-screening.feature`](../specifications/sanctions-and-export-screening.feature)

## Contract

[`../contracts/sanctions-and-export-screening.md`](../contracts/sanctions-and-export-screening.md) (draft)

## Open questions

1. Which restrictions and lists are screened against, and which parties and transactions the programme covers. That is the programme's to state (`mgmt:capability/trade-compliance-programme`, no entry yet); no source records it.
2. What "blocked" means for the one who referred the party, and whether a team may go on to negotiate while a match awaits a decision. *Decided in part 7 December 2026 (steward survey Risk & Compliance 12):* where a Compliance result rests on a legal obligation, the step that relies on it waits: contract drafting requires the party's screening result, and a team's vendor is screened at selection on request to Compliance. *Decided for a prospective customer (steward survey, Product Team, Go-to-Market 2):* negotiation may go on while a match is pending; the result is a condition of signing and of activation; a blocked result binds and closes the opportunity; Sales & customer contracts receives the result; and a self-service sign-up waits for a clear result before billing. *Decided 9 December 2026 (open register, pt-023):* when screening blocks a prospect, Sales & customer contracts tells the prospect one fixed message (Durion cannot go ahead with the sale), with no reason, no screening detail and no result; any question is referred to Compliance, not answered by Sales; the opportunity is closed. Compliance approves the wording once, and Business Support's Legal advises on it; the Product Team does not set it alone. What may be disclosed to a blocked party is a legal question that needs outside evidence (E), so the wording is not fixed here. Still open: what "blocked" obliges for a vendor.
3. What must follow a true match (a report, a licence application), under US federal law first and then Canadian law. Not modelled; no source in the RAG.
4. Rescreening when a list changes, and what happens to a live subscription on a match.
5. Whether self-service sign-ups are screened automatically, and where.
6. Which Product Team subdomain is the other end of the link. The Product Team context map places the row in Product engineering; the graph has the customers to be screened come from Sales & customer contracts. Needs agreement from `pt-go-to-market` and `pt-product-development`.
7. No context-map row carries a vendor from Procurement to Compliance, or the customer billing records screening may draw on from Revenue collection & billing operations. Both are graph edges only. Needs agreement from `mgmt-shared-operations` and `mgmt-finance-investor-relations`.
8. Personal data: a screened party may be a person, or be owned or represented by persons. Where the screening record is held, for how long, and which privacy rules cover it are not recorded. Needs agreement from `bss-data-management-security`.
9. How the product's classification is used in screening (`pt:journey/product-trade-classification`, stage 6), and whether a transaction is screened apart from its party.
10. How Business Support's advice on a match reaches Compliance: no context-map row carries it (Business Support's trade compliance advice contract, open question 1).
