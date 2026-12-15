---
id: mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
status: accepted
steward: mgmt:role/trade-compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:subdomain/compliance, mgmt:capability/trade-compliance-programme, mgmt:capability/sanctions-and-export-screening]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-051)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-023)
---

# The trade-compliance programme and the screening sit in Compliance; each Product Team classifies its own product

Sanctions screening and export control are one programme of the corporation, kept in Compliance. A Product Team classifies its own product under it. Advice on it is advice.

1. **The programme and the screening.** The trade-compliance programme (sanctions screening and export control) and the screening sit in Compliance (Risk & Compliance, Management Team).[^1]
2. **Classification.** Each Product Team classifies its own product under the programme and passes the classification back. Compliance does not classify a product for a team.[^2]
3. **Advice.** Business Support's Legal domain advises. Its advice screens nobody and decides no screening result.[^3]

This entry states no law. Which sanctions and export rules bind the corporation, in the US first and then in Canada, is not in the RAG (see Open questions).

## Classification

`application-policy`: a choice recorded in the Management domain map's "Decisions from review" table, which a later decision could change. The legal obligations the programme meets would be external constraints; none is written, because the repository holds no source for them.

## Open questions

- Which sanctions and export restrictions the programme covers, and which parties and transactions are screened under it. No source records them (US federal first; then Canada; other countries where Durion sells).
- *Decided 7 December 2026 (steward survey, Business Support, Legal 15):* Compliance records a team's classification as given, naming the product and the programme version; a team member's classification question enters advice at stage 1.
- The Product Team end of the link: the Product Team context map places the row in Product engineering, while the graph has customers referred for screening from Sales & customer contracts. Needs agreement from `pt-go-to-market` and `pt-product-development`.
- *Decided (steward survey, Risk & Compliance 12 and Shared Operations 6; carried through 9 December 2026, open register mgmt-051):* contract drafting waits for the party's screening result, and a team's own vendor is screened at selection on request; the supplier checks for a purchase are conditions of signature held in Procurement. The row "supplier checks before choice" is no longer open, and the undecided code for it is no longer raised by this policy.
- *Decided 9 December 2026 (open register, pt-023):* when screening blocks a prospect, Sales & customer contracts gives the prospect one fixed message (Durion cannot go ahead with the sale) with no reason, screening detail or result, and refers any question to Compliance. Compliance approves the wording once, and Business Support's Legal advises on it; the Product Team does not set it alone. What may be disclosed to a blocked party is a legal question that needs outside evidence (E), so the wording is not fixed here.

[^1]: `ontologies/management/domain-models/domain-map.md`, Risk & Compliance, Compliance row; Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?" ("**Compliance** owns the programme and the screening").
[^2]: Same decision ("each **Product Team** classifies its own product"); `ontologies/management/domain-models/context-map.md`, team interfaces, row Product Teams and Compliance ("Trade-compliance programme and screening out; each product's classification back"); `ontologies/product-team/domain-models/context-map.md`, Management Team, Product engineering row.
[^3]: Same decision ("Business Support's Legal domain advises"); Business Support glossary, "Trade-compliance advice".
