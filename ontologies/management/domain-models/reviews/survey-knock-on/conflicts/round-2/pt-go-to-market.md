---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-2/pt-go-to-market
status: draft
owner: Management Team (Governance)
---

# Round 2: pt-go-to-market

## Conflict 3

- **Answer:** Consent.
- **Alternatives I can live with:** A and B. I prefer A (the result includes "not the applicable step"). Whether that notice is recorded is Coaching & Advice's call, not mine.
- **Changes in my domain if this stands:** Product Team decisions GTM 19 (reading: no content or reasons kept); the Go-to-Market and Product Team specifications that cite GTM 19, if any. The rest of GTM 19 is unchanged.

## Conflict 8

- **Answer:** Consent.
- **Alternatives I can live with:** A and B. I prefer A. Under B, my `requires` edges and the readability guarantees must stay with the Product Team's `team-decision-record`. The fate of `mgmt:capability/team-decision-recording` is Management's, so I stand aside on that choice.
- **Changes in my domain if this stands:** None. The `requires` edges from the launch and product brand capabilities to `team-decision-record` stay.

## Conflict 10

- **Answer:** Consent.
- **Alternatives I can live with:** A, B and C. I prefer B (Sales signs under delegated authority). I can live with A only if Sales receives the signed result. The edge type `requires` is fine.
- **Changes in my domain if this stands:** `pt:capability/contract-signature-routing` (entry, specification, contract, tool design) drops its own limit check. GTM 1 reads "calls the one check". The graph edge to `bss:capability/signature-routing` becomes `requires`. The Sales & customer contracts context-map row to Business Support is reworded in both teams' maps.

## Conflict 15

- **Answer:** Consent.
- **Alternatives I can live with:** The candidate wording as written. An optional cap on amounts, or a person confirming exceptions or high-value charges, is acceptable. I cannot accept a person confirming every first fee. Whether a card charge is outward belongs to `mgmt-finance-investor-relations`.
- **Changes in my domain if this stands:** Notes on `billing-service-configuration` and `billing-operations` name SO 15. The Pricing & subscriptions specifications state the approved-offering limits. A cap is added only if one is chosen.

## Conflict 24

- **Answer:** Consent.
- **Alternatives I can live with:** The candidate wording as written. Retention set under Records management & retention's schedule is fine. Only aggregates leave the store. I can live with a separate store run by Product design & UX under the same safeguards.
- **Changes in my domain if this stands:** GTM 19 and the Go-to-Market domain-map wording are changed to "product research repository, held by Product design & UX". The Business analytics entries that mention usability material point to `research-privacy-safeguards`.
