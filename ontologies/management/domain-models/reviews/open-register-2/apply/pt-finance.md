---
id: mgmt:domain-model/review/open-register-2/apply/pt-finance
status: draft
owner: Product Team (Durion Product Team)
---

# Apply notes: pt-finance (second open register)

Items carried: FINAL-SET pt2-018, pt2-024, pt2-025, pt2-027 (named first); bss2-021, pt2-005, pt2-051 (change files of Finance's own capabilities); bss2-023 (named second; no Finance file changes); W rows pt2-004 and pt2-026 (`register-product-team.md`). For the W rows the source line added to an entry is `- ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (<id>)`, since a W row is not in `FINAL-SET.md`. All files stay `status: draft`. No file of mine said "Governance team" or touched the founder, TMLU-original, superseded-decision or TMLU-renegotiation points of "Points this register adds".

## Changed

| Item | File | Change |
| --- | --- | --- |
| pt2-004 | `ontologies/product-team/knowledge-catalog/capabilities/financial-risk-reporting.md` | "Where it sits" reworded: one other subdomain remains (Pricing, budgeting & expense advisory); the `relates_to` edge to Consensus decisions & escalation is removed (pt-028 carried through), and the Enterprise risk edges stay removed (pt-032). Consensus bullet restated; open question 3 closed with the edge removal. Source line added. Contract, specification and tool design already state pt-028 and pt-032; unchanged. |
| pt2-018 | `ontologies/product-team/tools/operations/product-purchasing.yaml` | Output "That the team bought a component Durion has recommended, as an adoption" to `tech:subdomain/component-sourcing-build-or-buy` removed from `approve-order`; its `open_note` says the adoption is read from the shipped-component record on the row Product engineering to Reusable frameworks & components. |
| pt2-018 | `ontologies/product-team/knowledge-catalog/contracts/product-purchasing.md` | Output row "The adoption of a recommended component" removed; note under Outputs and guarantee 12 reworded (adoption read from the shipped-component record; no adoption output; no new row). Source line added. |
| pt2-018 | `ontologies/product-team/knowledge-catalog/capabilities/product-purchasing.md` | Shared-vendor exception and open question 6 state pt2-018. Source line added. |
| pt2-018 | `ontologies/product-team/knowledge-catalog/specifications/product-purchasing.feature` | Header records pt2-018; scenario "A recommended component bought by a team is recorded as an adoption" gains two Then-lines (read from the shipped-component record; no adoption output of its own). |
| pt2-026 | `ontologies/product-team/tools/operations/product-purchasing.yaml` | New command `pt:operation/product-purchasing/request-order-under-shared-contract` (verb request; `ai_agent: none`; caller and approver `pt:role/team-purchasing-coordinator`; `approval.required: true`, `moment: before_effect`, the team's own approval, no gate on Procurement's side; output to `mgmt:subdomain/procurement`; preconditions 1 to 4; guarantees 3, 4, 11; errors include the new `pt.not-permitted.need-outside-shared-contract`). `approve-order` open note and the file's first open question updated. Permission `pt:permission/product-purchasing/request-order-under-shared-contract` is to be assembled by `generate_tools.py`. |
| pt2-026 | `ontologies/product-team/knowledge-catalog/contracts/product-purchasing.md` | New output row "The order under a shared contract" to Procurement; guarantee 11 states that the approved order is passed to Procurement; new error row for `pt.not-permitted.need-outside-shared-contract`. Source line added. |
| pt2-026 | `ontologies/product-team/knowledge-catalog/capabilities/product-purchasing.md`, `.../specifications/product-purchasing.feature` | Exception and open question 6 name the operation; scenario "A team orders under a shared vendor's contract through Procurement" gains "the order the Team purchasing coordinator approved is passed to Procurement to place". Source line added. |
| pt2-024 | `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md` | Guarantee 6 states Board answer 5 (the journey that gave "does not fit" ends; a later "fits" only in a new hiring journey from the need, against the agreed budget then in force) and that guarantee 6 is an invariant of the common hiring shape (Q11). Error row for `pt.declined.hire-does-not-fit-budget` updated. Open question 8 settled further; 9 settled; 10 holds the **Proposal** (Q10, stays a Proposal); 11 settled. "Rules enforced" updated. Source line added. |
| pt2-024 | `ontologies/product-team/knowledge-catalog/capabilities/operating-budget-planning.md` | Exception "does not fit" and open questions 11 to 13 updated as in the contract (13 holds the Q10 **Proposal**). Source line added. |
| pt2-024 | `ontologies/product-team/knowledge-catalog/specifications/operating-budget-planning.feature` | Header records pt2-024; new scenario 'A revised budget never opens the vacancy in the hiring journey that gave "does not fit"'. |
| pt2-024 | `ontologies/product-team/tools/operations/operating-budget-planning.yaml` | Open questions on the result and on "does not fit" restated (Q10 stays a Proposal, so no operation records the result with date and budget version). |
| pt2-025 | `ontologies/product-team/knowledge-catalog/capabilities/bonus-structure-design.md` | Stage 1 renamed "Reading of the corporate bonus rules"; it uses `corporate-bonus-rule-setting` and keeps `role-and-pay-framework-alignment`, no longer `role-and-pay-frameworks` (roles and base pay only). Open question 1 updated. Source line added. |
| pt2-025 | `ontologies/product-team/knowledge-catalog/contracts/bonus-structure-design.md` | Related-capabilities row `role-and-pay-frameworks` precedes replaced by `corporate-bonus-rule-setting` precedes (order only, pt-050); "in place of Role and pay frameworks" wording gone; a note records the removal. Source line added. |
| pt2-025 | `ontologies/product-team/knowledge-catalog/policies/bonus-structure-within-corporate-rules.md` | Open question 1 no longer says stage 1 reads the rules from Role and pay frameworks; content stays policy content (pt2-064). Source line added. |
| pt2-027 | `ontologies/product-team/knowledge-catalog/contracts/team-budget-pl-to-accounting-financial-reporting-agreed-budget.md` (new) | Cross-domain contract on the row "The team's agreed budget, registered" (PT line 217, Mgmt line 271), carrying the event `pt:event/operating-budget-planning/agreed-budget-handed-over`, consumed by `mgmt:capability/team-and-consolidated-bookkeeping`. |
| pt2-027 | `ontologies/product-team/knowledge-catalog/contracts/team-budget-pl-to-product-portfolio-management-funding-requests.md` (new) | Two-way cross-domain contract on the row "Funding requests; the decision back" (PT line 219, Mgmt line 235), carrying `pt:event/operating-budget-planning/extra-funding-requested` and `pt:event/budget-tracking-and-variance/extra-funding-requested`; the decision back is Required. The Management side `mgmt:capability/investment-case-management` is marked **Proposal** (not confirmed by `mgmt-finance-investor-relations`). |
| pt2-027 | `ontologies/product-team/tools/operations/operating-budget-planning.yaml` | Events `agreed-budget-handed-over` and `extra-funding-requested` (emits, with `cross_domain_contract`, `counterpart`, `operation`); open notes of `hand-over-agreed-budget` and `request-extra-funding` updated. |
| pt2-027 | `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml` | Event `pt:event/budget-tracking-and-variance/extra-funding-requested` (emits); open note of `request-extra-funding` and the file's first open question updated. |
| pt2-027 | `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md`, `.../capabilities/operating-budget-planning.md`, `.../contracts/budget-tracking-and-variance.md` | Output rows name the events and contracts; open question 13 (contract) and 6 (entry) settled; budget-tracking contract gains the funding-request output row and the contract link. Source lines added. |
| bss2-021 | `ontologies/product-team/knowledge-catalog/contracts/profit-share-allocation.md`, `.../capabilities/profit-share-allocation.md` | The issued profit participation itself lands in Team budget & P&L, where this capability reads it (Pricing & subscriptions too); Business Support's cross-domain contract linked; contract open question 6 and entry open question 6 settled (in part for the contract). Source lines added. |
| pt2-005, pt2-051 | `ontologies/product-team/knowledge-catalog/capabilities/team-vendor-exit-planning.md` | Procurement bullet: stage 5 of `team-vendor-exit` no longer uses `supplier-risk-and-exit-planning` (pt2-005); open question 3 settled in part: data return at stage 4 sits in `pt:capability/vendor-data-recovery` with Contract support (pt2-051). Source lines added. |
| bss2-023 | none | No Finance file states what funding-and-phasing options does when no alternative fits; the Business Support files are `bss-financial-advisory`'s. |

## Graph changes needed

| Item | Graph | Change (exact ids) |
| --- | --- | --- |
| pt2-004 | `ontologies/product-team/knowledge-graph/graph.yaml` | Remove edge `pt:capability/financial-risk-reporting` `relates_to` `pt:subdomain/consensus-decisions-escalation` (role "the team's agreement on what it reports and how it responds"). |
| pt2-004 | same | Reword node `pt:capability/financial-risk-reporting`: description "Identifying the financial risks in the product's budget, forecast and P&L and giving them, approved by the Team finance steward, as an input to the team's risk report (Team risk reporting), which goes to the Management Team's Enterprise risk."; `mode_reason` "AI can find and draft the risks, but the input to the team's risk report carries the team's accountability and needs the Team finance steward's approval." (pt-028, pt-032, L3). |
| pt2-025 | same | Remove edge `pt:journey/bonus-structure-and-payout` `uses` `mgmt:capability/role-and-pay-frameworks` (`stage: 1`). Rename stage 1 of `pt:journey/bonus-structure-and-payout` from "Reading of the corporate bonus and pay rules" to "Reading of the corporate bonus rules". Stage 1 keeps its `uses` of `mgmt:capability/corporate-bonus-rule-setting` and `bss:capability/role-and-pay-framework-alignment`. |
| pt2-025 | `ontologies/management/knowledge-graph/graph.yaml` | Remove edge `mgmt:capability/role-and-pay-frameworks` `precedes` `pt:capability/bonus-structure-design`. |
| pt2-027 | `ontologies/product-team/knowledge-graph/graph.yaml` | Add Document nodes `pt:contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget` (label "Team budget & P&L to Accounting & financial reporting, the team's agreed budget: cross-domain contract") and `pt:contract/team-budget-pl-to-product-portfolio-management-funding-requests` (label "Team budget & P&L to Product portfolio management, funding requests: cross-domain contract"), each `props: {status: draft, kind: contract, contract_kind: cross-domain}`, `sources` the matching `pt:catalog/contract/...` id; add `pt:subdomain/team-budget-pl` `documented_by` each. |
| pt2-005 | `ontologies/product-team/knowledge-graph/graph.yaml` | (journey owned in Finance; also in the owning agents' notes, apply once) Remove edge `pt:journey/team-vendor-exit` `uses` `mgmt:capability/supplier-risk-and-exit-planning` (`stage: 5`); change `props.hands_to` of `pt:journey/team-vendor-exit` from "Management: supplier risk and exit planning" to "Management: Enterprise risk, through pt:capability/team-risk-reporting". Stage 5's name and roles already match pt2-005. |
| pt2-051 | same | (as above, apply once) Replace edge `pt:journey/team-vendor-exit` `uses` `pt:capability/customer-environment-and-data-migration` (`stage: 4`) with `pt:journey/team-vendor-exit` `uses` `pt:capability/vendor-data-recovery` (`stage: 4`). |

## Error codes needed

| Item | File | Code and meaning |
| --- | --- | --- |
| pt2-026 | `ontologies/product-team/knowledge-catalog/contracts/errors.md` | `pt.not-permitted.need-outside-shared-contract`: an approved order is to be passed to Procurement under a shared contract, and that contract does not cover the need; nothing is passed to Procurement and the purchase stays the team's own within its limits. Raised by `pt:catalog/contract/product-purchasing`. Caller next: place it as the team's own order with the supplier. Retry: after change. Rule: open register pt-085; register row pt2-026. Status draft. |
| pt2-027 | same | Add to the "Raised by" column of `pt.not-ready.operating-budget-missing`: `pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget`, `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests`; and of `pt.not-ready.unplanned-need-cost-not-stated`: the funding-requests contract. |

## Context-map links implied

| Item | Maps | Row |
| --- | --- | --- |
| bss2-021 | Product Team (line 272) and Business Support, tables and `.dot` | Reword "team P&L explained (Profit participation allocation and Pricing & subscriptions read it there)" to "team P&L explained and the issued profit participation (Profit participation allocation and Pricing & subscriptions read them there)", ending in Team budget & P&L, matching the Business Support side ("team P&L explained, profit participation"). |
| pt2-026 | Product Team (line 206) and Management (line 250), tables and `.dot` | The row Purchasing & outside services / Procurement already names "a team orders under a shared vendor's contract through Procurement", but runs one way (into the Product Team). The approved order now crosses from the team to Procurement (`request-order-under-shared-contract`), so the row becomes Two-way; wording otherwise unchanged. Cartographer to confirm (pt-085 parked the remainder of this row's wording). |
| pt2-018 | Product Team and Technical | No row is drawn from Purchasing & outside services to Component sourcing (build or buy); none exists today, so nothing to remove. The existing row Product engineering to Reusable frameworks & components ("Shipped-component records, read for adoption", PT line 338, Technical line 170) carries the adoption. |
| pt2-027 | Product Team (lines 217, 219) and Management (lines 271, 235) | No new row; the two new cross-domain contracts realize the existing rows. |

## Domain map

| Item | Map | Change |
| --- | --- | --- |
| pt2-024 | `ontologies/product-team/domain-models/domain-map.md`, open question 7 | Append: "Answered further (open register 2, pt2-024, Board answer 5): the revised draft budget never opens the vacancy in the hiring journey that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check." |

## Other domains' files

| Item | Owner | File | Change |
| --- | --- | --- | --- |
| pt2-024 | Management (owner of the common hiring slots; Management steward) | `ontologies/management/knowledge-catalog/contracts/common-operating-budget-planning.md` (open questions 9 to 11) and its entry | Close 10 ("the existing budget" = the agreed budget in force at the time of the check) and 11 (the binding result is an invariant of the common hiring shape); narrow 9 as Board answer 5 states; record the Q10 **Proposal** as a Proposal. Write the invariant ("the result of the team's own budget check binds: the vacancy is opened only on a result of fits") in the Management catalog; it needs an owner and an id, which are not named here. |
| pt2-026 | `mgmt-shared-operations` | `ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml` (and contract) | No operation receives a team's order under the shared contract and places it with the shared vendor; one is needed to mirror `pt:operation/product-purchasing/request-order-under-shared-contract`, with no approval gate on the team's purchase (pt-085). |
| pt2-027 | `mgmt-finance-investor-relations` | `ontologies/management/tools/operations/team-and-consolidated-bookkeeping.yaml` | Consume `pt:event/operating-budget-planning/agreed-budget-handed-over` under `pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget`. |
| pt2-027 | `mgmt-strategy-governance` | `ontologies/management/tools/operations/investment-case-management.yaml` (Proposal side) | Consume `pt:event/operating-budget-planning/extra-funding-requested` and `pt:event/budget-tracking-and-variance/extra-funding-requested`, and define the decision-back event under `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests`, once the Proposal that this capability is the side is confirmed by `mgmt-finance-investor-relations`. |
| bss2-023 | `bss-financial-advisory` | `bss:capability/funding-and-phasing-options` entry, contract, specification | State Option A with `pt-finance`'s clause (the advice names the separate funding request to Product portfolio management; never a refusal). Finance files need no change. |

## Open points

| Item | Point |
| --- | --- |
| pt2-024 | Q10 stays a **Proposal**: how long a "fits" result stands, and recording each result with its date and agreed-budget version. Nothing is designed for it until it is adopted. |
| pt2-027 | The decision back on the funding-request contract has no event id and no Product Team operation that receives it; the Management side (`mgmt:capability/investment-case-management`, with Capital planning) is a **Proposal** not confirmed by `mgmt-finance-investor-relations`. |
| pt2-005 | `pt:capability/team-vendor-exit-planning` still `relates_to` `mgmt:subdomain/procurement` ("supplier risk and exit planning") and `mgmt:subdomain/enterprise-risk` ("destination of supplier risk the team reports"); pt2-005 names neither edge, so they are not changed. Whether they go, as pt-032 removed the like edge for financial risk, is for the steward. The roles at stage 5 stay a role question. |
| pt2-026 | The permission `pt:permission/product-purchasing/request-order-under-shared-contract` is added only when `generate_tools.py` is run; I have no shell. |
| pt2-062, pt2-063 | Owner "pt-* domain agents" names no agent first, so not taken here. |
| pt2-064, pt2-069, pt2-071 | P and R rows (corporate bonus rule content, profit definitions, who decides renewals and exits) stay open. |
