---
id: mgmt:domain-model/review/open-register/apply/pt-finance
status: draft
owner: Management Team (Governance)
---

# Open register apply: notes of `pt-finance`

Carries the items of `../FINAL-SET.md` that name `pt-finance` first, or that change a file the Finance domain owns, and the W rows of `../register-product-team.md` that name it first. Edited only the Product Team's Finance files (capability entries, specifications, contracts and tool designs under `ontologies/product-team/knowledge-catalog/` and `ontologies/product-team/tools/operations/`, and the review note `ontologies/product-team/domain-models/reviews/budget-revision.md` for pt-004). Source line added to every entry changed: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. P, R and E items were not answered. Items 028, 032, 050, 055, 082 to 085, 089, 123 and W rows 004 and 088 are carried; items owned first by other agents (pt-031, pt-054, pt-093 and others) appear under "Other domains' files" or "Context-map links implied".

## Changed

Paths are under `ontologies/product-team/`.

| # | Item | File | Change |
| --- | --- | --- | --- |
| 1 | pt-028 | knowledge-catalog/capabilities/financial-risk-reporting.md | The financial-risk input stands on the Team finance steward's approval alone; the team's consensus approves the whole report in Team risk reporting. Open question 3 closed; exception and "Where it sits" reworded. |
| 2 | pt-028 | knowledge-catalog/contracts/financial-risk-reporting.md | Removed the input row "The team's agreement" and the error row `pt.undecided.financial-risk-report-agreement-route`; open question 1 closed. |
| 3 | pt-028 | knowledge-catalog/specifications/financial-risk-reporting.feature | Added scenario "The financial risk input needs no separate consensus"; header comment updated. |
| 4 | pt-028 | tools/operations/financial-risk-reporting.yaml | Removed the consensus input and the error code from `approve-financial-risk-report`; operation no longer open. |
| 5 | pt-032 | knowledge-catalog/capabilities/financial-risk-reporting.md | States that the `relates_to` edge to Enterprise risk and the `precedes` edge to the enterprise risk register are removed; the only outgoing edge is `precedes` Team risk reporting. |
| 6 | pt-032 | knowledge-catalog/contracts/financial-risk-reporting.md | Removed the Related capabilities row `precedes` `mgmt:capability/enterprise-risk-register`; the `precedes` Team risk reporting row says it replaces both. |
| 7 | pt-055 | knowledge-catalog/capabilities/budget-tracking-and-variance.md | Budget tracking and variance sends the funding request for a running team's shortfall; no longer "for now". |
| 8 | pt-055 | knowledge-catalog/contracts/budget-tracking-and-variance.md | Guarantee 6 names the sending capability and the two operations. |
| 9 | pt-055 | tools/operations/budget-tracking-and-variance.yaml | Added `record-need-deferral` (record) and `request-extra-funding` (request); the open note about the missing deferral operation replaced. (The register's note that a need-deferral operation "now exists" was not borne out: none was in the file.) |
| 10 | pt-055 | knowledge-catalog/capabilities/operating-budget-planning.md | Operating budget planning sends the funding request for a new product's first budget; no longer "for now". |
| 11 | pt-055 | knowledge-catalog/contracts/operating-budget-planning.md | Open question 13 states which operations send the funding request and the agreed budget. |
| 12 | pt-055 | tools/operations/operating-budget-planning.yaml | Added `request-extra-funding` (request, approval before effect, to `mgmt:subdomain/product-portfolio-management`). |
| 13 | pt-089 | tools/operations/operating-budget-planning.yaml | Added `hand-over-agreed-budget` (hand-over, approval before effect, to `mgmt:subdomain/accounting-financial-reporting`); no event, since no cross-domain contract exists. |
| 14 | pt-089 | knowledge-catalog/capabilities/operating-budget-planning.md | Open question 3 states that the agreed budget is sent by `hand-over-agreed-budget`. |
| 15 | pt-123 | knowledge-catalog/capabilities/operating-budget-planning.md | Open question 11 closed in part: after "does not fit", Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request, and the vacancy is not opened while the hire does not fit. The rest stays open. |
| 16 | pt-123 | knowledge-catalog/contracts/operating-budget-planning.md | Open question 8 closed in part, same wording. |
| 17 | pt-082 | knowledge-catalog/contracts/team-vendor-management.md | Incident-outcome summary is a conditional input, never a precondition; "needs agreement" removed; new guarantee 9. |
| 18 | pt-082 | knowledge-catalog/specifications/team-vendor-management.feature | Added scenario "An incident summary is taken in and holds nothing up". |
| 19 | pt-082, pt-088 | tools/operations/team-vendor-management.yaml | Added `record-vendor-incident-summary` (record, approval before effect; input from Security operations & incident response and Privacy & data protection). |
| 20 | pt-083 | knowledge-catalog/contracts/product-purchasing.md | Guarantee 10 (Procurement's spend overview adds no reporting duty) marked agreed with `mgmt-shared-operations`. |
| 21 | pt-084 | knowledge-catalog/contracts/product-purchasing.md | Licence advice is an optional input, recorded on receipt, never a precondition; the licence obligation binds whether or not advice was asked; "needs agreement" removed. |
| 22 | pt-084 | knowledge-catalog/specifications/product-purchasing.feature | Added scenario "Licence advice is an optional input and never a precondition". |
| 23 | pt-084 | tools/operations/product-purchasing.yaml | Added the optional licence advice input to `propose-order`. |
| 24 | pt-085 | knowledge-catalog/capabilities/product-purchasing.md | Exception on shared vendors states the decision; open question 6 closed. |
| 25 | pt-085 | knowledge-catalog/contracts/product-purchasing.md | New guarantees 11 and 12; the error row now uses the existing `pt.not-permitted.shared-vendor-stays-with-procurement` instead of `pt.undecided.order-under-shared-vendor-contract`; new output row for the adoption. |
| 26 | pt-085 | knowledge-catalog/specifications/product-purchasing.feature | Added three scenarios (order under the shared contract through Procurement; a purchase the shared contract does not cover; a recommended component recorded as an adoption); "needs agreement" removed. |
| 27 | pt-085 | tools/operations/product-purchasing.yaml | `propose-order` uses the existing code in place of the retired one and reads the shared-vendor list; `approve-order` outputs the adoption to `tech:subdomain/component-sourcing-build-or-buy` (guarantees 11 and 12). |
| 28 | pt-088 | tools/operations/team-vendor-exit-planning.yaml | Added the vendor failure notice (from SRE) as a conditional input to `propose-vendor-exit-plan`; the published vendor services and the model change notice were already there. |
| 29 | pt-088 | tools/operations/product-purchasing.yaml | Added the quote-comparison correction notice and the shared-vendor list as inputs to `propose-order`. |
| 30 | pt-050 | knowledge-catalog/capabilities/bonus-structure-design.md | Governance sets the corporate bonus rules through `mgmt:capability/corporate-bonus-rule-setting`; used at stage 1; rule text stays policy content. |
| 31 | pt-050 | knowledge-catalog/contracts/bonus-structure-design.md | Input row, Related capabilities row and open question 1 name the capability. |
| 32 | pt-050 | tools/operations/bonus-structure-design.yaml | Input note names the capability. |
| 33 | pt-004 | domain-models/reviews/budget-revision.md | Rewrote the review notes that cite the removed stage 4 (and the old stage 5, now stage 4) to match conflict 16 (A); each affected row now says "former stage 4, removed by conflict 16". |

## Graph changes needed

| # | Item | Change (exact ids) |
| --- | --- | --- |
| 1 | pt-032 | Remove edge `pt:capability/financial-risk-reporting` `relates_to` `mgmt:subdomain/enterprise-risk` (props.role "destination of the team's financial risk, for the enterprise risk register"). |
| 2 | pt-032 | Remove edge `pt:capability/financial-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register`, if present. |
| 3 | pt-032 | Confirm edge `pt:capability/financial-risk-reporting` `precedes` `pt:capability/team-risk-reporting`; add it if missing. |
| 4 | pt-050 | Add node (owned by `mgmt-strategy-governance`, proposed by this agent for its confirmation): id `mgmt:capability/corporate-bonus-rule-setting`, label "Corporate bonus rule setting", description "Setting the corporate rules a Product Team's bonus structure must stay within; the rule text is policy content.", `props.status: candidate`, `props.mode: ai-assisted`, `props.provider: in-house`, `part_of` `mgmt:subdomain/governance`, `owned_by` an existing Governance role (candidate: `mgmt:role/governance-rules-steward`, to be confirmed by `mgmt-strategy-governance`). |
| 5 | pt-050 | In `pt:journey/bonus-structure-and-payout`, stage 1: add `uses` `mgmt:capability/corporate-bonus-rule-setting`. |
| 6 | pt-050 | Add edge `mgmt:capability/corporate-bonus-rule-setting` `precedes` `pt:capability/bonus-structure-design` (a mere order, as for `role-and-pay-frameworks`; not `requires`, since the rules' content is not recorded). |
| 7 | pt-085 | Add edge `pt:capability/product-purchasing` `relates_to` `tech:capability/recommendation-and-adoption-register`, props.role "records a team's own purchase of a recommended component as an adoption". |

## Error codes needed

| # | Item | Code | Meaning / action |
| --- | --- | --- | --- |
| 1 | pt-028 | `pt.undecided.financial-risk-report-agreement-route` | Retire by the mgmt-099 rule: no contract or tool design uses it now; keep its row, mark it retired with pt-028 cited, no replacement (the question is decided). Flag any competency question that cites it for retest. |
| 2 | pt-085 | `pt.undecided.order-under-shared-vendor-contract` | Retire by the mgmt-099 rule: no contract or tool design uses it now; keep its row, mark it retired with pt-085 cited; replaced by the existing `pt.not-permitted.shared-vendor-stays-with-procurement`. Flag any competency question that cites it. |
| 3 | pt-085 | `pt.not-permitted.shared-vendor-stays-with-procurement` | Existing. Widen its meaning to cover a team holding a separate contract, or ordering outside Procurement, for what a shared contract covers. |

## Context-map links implied

| # | Item | Row |
| --- | --- | --- |
| 1 | pt-031 | Product Team: Team budget & P&L to Project management, "financial risk report, an input to the team's risk report" (decided; owning agent is first on the item; listed here because the capability is in Finance). |
| 2 | pt-082 | From Business Support (Security operations & incident response and Privacy & data protection, in Data Management & Security) to Purchasing & outside services: summary of an incident's outcome and the notification decision, without the incident record; conditional, never a precondition. Both teams' maps. |
| 3 | pt-085 | Reword the row between Purchasing & outside services and Procurement ("Contracts with vendors every product depends on"): the team orders under the shared contract through Procurement, holds no separate contract for what it covers, and no approval gate is added. Both teams' maps. The remainder is parked in the Management and Product Team context-map open questions. |
| 4 | pt-085 | Purchasing & outside services to the Technical Team's Component sourcing: the adoption of a recommended component bought by the team (`tech:capability/recommendation-and-adoption-register`). Needs agreement from `tech-architecture-standards` (given in the item). |
| 5 | pt-055 | Team budget & P&L to Product portfolio management (Management Team): funding request, from Budget tracking and variance and from Operating budget planning. Check against any row already drawn under Finance 9 and conflict 16. |
| 6 | pt-089 | Team budget & P&L to Accounting & financial reporting: the agreed budget as an agreed message; check that the row decided under Finance 8 and conflict 6 is drawn in both maps. |
| 7 | pt-084 | Licence advice as an optional input to Purchasing & outside services (from Legal, Intellectual property support, and the licence clearance record at Component sourcing): advice only, never a gate; draw only if the cartographer finds no row. |
| 8 | pt-093 | Two source rows into Local innovation (trial funding): from Profit participation allocation (`r-d-fund-allocation`) once a profit share exists, and from Team budget & P&L until then. First owner is `pt-product-evolution`; the Finance entries already say this. |

## Domain map

| # | Item | Change |
| --- | --- | --- |
| 1 | pt-123 | Product Team domain map, open question 7b: close it by stating the decision (after "does not fit": Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, the vacancy is not opened while the hire does not fit). |
| 2 | pt-085 | Park in the Product Team and Management context-map open questions the remainder of the shared-vendor ordering row. |
| 3 | pt-028 | If the Product Team domain map lists whether the financial-risk input needs the team's consensus as open, close it (pt-028). |

## Other domains' files

| # | Item | File and agent | Change |
| --- | --- | --- | --- |
| 1 | pt-054 | `pt:capability/live-product-maintenance` entry, specification, contract, tool design (`pt-product-development`) | Drop "provisional": it is the Product engineering capability that passes the model change notice (to Purchasing & outside services, and SRE). |
| 2 | pt-055 | `tools/operations/product-results-reporting.yaml`, its open note and open question 1 ("Which Product Team capability sends it is not named") (`pt-product-evolution`) | Name Budget tracking and variance and Operating budget planning. |
| 3 | pt-050 | Management graph and Governance catalog (`mgmt-strategy-governance`) | Add `mgmt:capability/corporate-bonus-rule-setting` with entry, specification, contract and tool design (graph row 4 above). |
| 4 | pt-082 | Business Support's contract for vendor failure advice, stage 6 (`bss-data-management-security`) | The summary and notification decision go to the team; no incident record. |
| 5 | pt-085 | Technical Team (`tech-architecture-standards`) and Management Team (`mgmt-shared-operations`) | The register accepts an adoption from a team's own purchase; Procurement's side of ordering under the shared contract. |
| 6 | pt-088, pt-055, pt-089 | Permissions (assembled, not hand-edited) | Five operations were added without permissions: `operating-budget-planning/request-extra-funding`, `operating-budget-planning/hand-over-agreed-budget`, `budget-tracking-and-variance/record-need-deferral`, `budget-tracking-and-variance/request-extra-funding`, `team-vendor-management/record-vendor-incident-summary`. Run `python3 scripts/generate_tools.py` and add their permissions and access capabilities. |

## Open points

| # | Item | Point |
| --- | --- | --- |
| 1 | pt-123 | The decision says a revised draft budget goes to the team's consensus; the 5 December 2026 decision says changing the budget first so that the hire fits does not open the vacancy. Whether a later check against the revised budget may give "fits" (contract open questions 9 to 11 of the budget-planning contract) is still not recorded; left open. |
| 2 | pt-028 | The graph still has `pt:capability/financial-risk-reporting` `relates_to` `pt:subdomain/consensus-decisions-escalation` ("the team's agreement") and a description that says the capability reports to Enterprise risk. Neither is named by the decision; the steward may remove the edge and reword the description. |
| 3 | pt-050 | The decision says the new capability is "used at stage 1"; it does not say whether `mgmt:capability/role-and-pay-frameworks` stays in that stage. Kept; the contract's `precedes` row for it is unchanged. |
| 4 | pt-085 | No operation places an order under the shared contract through Procurement: Procurement's side (`mgmt-shared-operations`) holds that step; Product purchasing only draws and approves the team's own order. |
| 5 | pt-089 | Neither `hand-over-agreed-budget` nor the funding requests have an event: no cross-domain contract carries them yet. |
| 6 | pt-031, pt-054, pt-093 | First-named agents are `pt-management`, `pt-finance`/`pt-product-development` and `pt-product-evolution`; the Finance side is in "Context-map links implied" and "Other domains' files". |
| 7 | pt-086, pt-087, pt-119 | R and P items (renewal decision route, exit plan approver, profit definitions): not answered; the open notes in the team-vendor tool designs and the entries stay as they were. |
