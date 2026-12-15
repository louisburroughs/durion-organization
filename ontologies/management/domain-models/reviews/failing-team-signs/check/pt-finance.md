---
id: review/failing-team-signs/check/pt-finance
status: draft
owner: pt-finance
---

# Check of P2 and group G: Product Team Finance

**Verdict: agree, with one correction to P2's wording.** No objection.

## P2: where the results report sits

- The results report is not in Finance. In the Product Team graph, `pt:capability/product-results-reporting` is `part_of` `pt:subdomain/product-roadmap-improvement` (Product Evolution), owned by `pt:role/roadmap-steward`, and `relates_to` `mgmt:subdomain/product-portfolio-management`.
- So P2's "needs agreement from `pt-finance` on where the results report sits" should read "needs agreement from `pt-product-evolution`". Finance agrees the view travels in that report.
- Finance's part is to supply group G's figures to the view: the budget-check record against each spending or hiring decision, and above-limit purchases with whether they were sent on. Team budget & P&L and Purchasing & outside services already hold these records.

## Group G

- Agree with all three signs and their levels, and with the line that reading whether a check was done is not a gate. It matches the decision that the budget check is the team's own self-managed check, not an approval.
- Row 2 ("the detail is `pt-finance`'s"): the detail is the above-limit branch in the buying journey (D-01 to D-13 branches). The limits are Strategy & Governance's (`mgmt-strategy-governance`); Finance only records whether the branch was followed. The dollar limits wait for the first operating budget, so the sign can be read only once they exist.

## Proposals

- **G-1 (proposed).** Count a budget check as "on record" when the check's result is linked to the decision record (P1) by the decision's reference, so group G reads without a second register. Builds on P1 and the vacancy-definition `requires` budget-check edge. Needs P1 adopted (Q4) and agreement from `pt-management`.
- **G-2 (proposed).** Row 2 also counts an above-limit price set without being sent on. Prices sit in Go-to-Market. Needs agreement from `pt-go-to-market`.

## Open questions

- P2 needs `pt-product-evolution` to agree, not `pt-finance`.
- The habit threshold (three in a quarter) is for The Board.
