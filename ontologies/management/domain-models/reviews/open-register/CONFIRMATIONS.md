---
id: mgmt:domain-model/review/open-register/confirmations
status: draft
owner: Management Team (Governance)
---

# The Board's answers to the apply's points to confirm (9 December 2026)

The 29 points in the "To confirm" section of [`LEFT-OPEN.md`](LEFT-OPEN.md) were put to The Board one at a time on 9 December 2026. Answers below; each team's `decisions-steward-survey.md` records the rows that touch its files.

| # | Point | Answer |
| --- | --- | --- |
| 1 | `validate_tools.py`: an operation may name one of its capability's declared secondary modes (`mode:` on the operation) and is checked against that mode (`mgmt-082`) | Confirmed (A) |
| 2 | `validate_tools.py`: an approver may be stated in words with no role id (`pt-039`); also used on `mgmt:operation/sales-tax-oversight/record-sales-tax-difference-decision` | Confirmed (A) |
| 3 | Access for a capability with no accountable role (`mgmt:capability/calculated-allocation-confirmation`, `pt:capability/go-live-readiness-check`, `pt:capability/marketing-material-compliance-check`, `pt:capability/vendor-data-recovery`) | C: each owning domain agent proposes a candidate accountable role, a Proposal until The Board confirms it; the `callers` fallback in `generate_tools.py` stays until then |
| 4 | The per-mode approval rule of the tool design | A: stays a Technical Team proposal awaiting the Standards subdomain; the decisions resting on it (`mgmt-064`, `bss-078`, `pt-070`) stand |
| 5 | `ai-led-human-approved` added as a secondary mode of `mgmt:capability/financial-fraud-controls`, `mgmt:capability/sales-tax-oversight` and `pt:capability/usage-analysis` (pattern of `mgmt-082`) | Confirmed for all three (A) |
| 6 | `record-official-mail-item` names the deterministic secondary mode (`mgmt-083`), `issue-walk-invitation` the ai-autonomous one (`bss-047`), `approve-irreversible-or-outward-effect` the ai-led-human-approved one (`mgmt-082`) | Confirmed for all three (A) |
| 7 | `tech:operation/mandatory-change-tooling/query-tooling-check-result` renamed `read-tooling-check-result` | Confirmed (A) |
| 8 | Removal of the edge `employment-agreements precedes employment-eligibility-verification` (contradicts `mgmt-094`) | Confirmed (A) |
| 9 | `pt:capability/tmlu-negotiation precedes` re-pointed to `bss:capability/disagreement-mediation` (`bss-085`) | Confirmed (A) |
| 10 | `mgmt-074` drawn as four rows and four edges to Payables, one per named subdomain | Confirmed (A); a subdomain that later raises purchases gets its own row |
| 11 | `pt-094` (Customers with Customer onboarding & education) drawn as two-way | Confirmed (A) |
| 12 | `mgmt-065`: the branch of `mgmt:journey/suspected-financial-fraud` held as `props.branch` on an edge and in the stage gaps of stages 4 to 6 | A: kept; the Technical Team (Knowledge Engineering) is asked to propose a way to show a branch in a journey |
| 13 | `mgmt-099` read as: a code is in use only where a contract's table or a tool design's `errors` list names it; prose does not count | Confirmed (A) |
| 14 | Stages inserted with no roles (`mgmt-032`, `tech-071`, `tech-072 (b)`) | A: kept with no roles; their roles are added to the parked role questions (Management domain map open question 13) |
| 15 | The owning agents' readings for `pt-079`, `pt-077`, `pt-111`, `bss-103`, `bss-102`, `bss-049`, `bss-035` | Confirmed for all seven (A) |
| 16 | `pt:capability/customer-breach-notice-delivery`: accountable role `pt:role/customer-success-partner` | Confirmed (A); realization left to Component sourcing |
| 17 | `pt:capability/support-launch-readiness-confirmation`: mode ai-led-human-approved with deterministic, provider in-house, accountable role `pt:role/support-specialist` | Confirmed (A); realization left to Component sourcing |
| 18 | `pt:capability/sales-readiness-confirmation`: mode ai-assisted, provider in-house, accountable role `pt:role/account-executive` | Confirmed (A); realization left to Component sourcing |
| 19 | `pt:capability/plan-service-level-confirmation`: mode ai-led-human-approved with deterministic, provider in-house, accountable role `pt:role/site-reliability-engineer` | Confirmed (A); realization left to Component sourcing |
| 20 | `pt:capability/imposed-change-assessment` | No decision needed: `pt-053` fixes mode, provider and owner |
| 21 | `mgmt:capability/controller-fraud-outside-investigation`: realization manual | Confirmed (A) |
| 22 | `mgmt:capability/financing-counsel-instruction`: `mgmt:role/treasurer` as owner | A: the Treasurer stands in as the graph's owner until `mgmt-111` is answered; realization buy unconfirmed until Component sourcing reviews it |
| 23 | `mgmt:capability/risk-appetite-setting`: accountable role `mgmt:role/governance-rules-steward` | Confirmed (A); realization buy unconfirmed until Component sourcing reviews it |
| 24 | `mgmt:capability/above-limit-price-decision`: accountable role `mgmt:role/chief-executive-officer` | Confirmed (A); realization buy unconfirmed; Service Management's missing round 2 response counts as no objection |
| 25 | `mgmt:capability/corporate-bonus-rule-setting`: accountable role `mgmt:role/governance-rules-steward` | Confirmed (A); realization buy unconfirmed |
| 26 | `mgmt:capability/member-tmlu-record-keeping`: accountable role `mgmt:role/management-responsibilities-steward` | Confirmed (A); realization build unconfirmed |
| 27 | `bss:capability/delegated-contract-signing`: `bss:role/delegated-contract-signatory` as owner | A: stands in until `bss-014` is answered; realization buy unconfirmed |
| 28 | `tech:capability/ambiguity-criteria-writing` | A: kept as `tech-040` set it (role and mode marked as Proposals); realization build unconfirmed |
| 29 | `mgmt:capability/calculated-allocation-confirmation`: no accountable role | Covered by point 3 |
| 3 (roles) | Accountable roles proposed under point 3 | `mgmt:capability/calculated-allocation-confirmation`: `mgmt:role/financial-controller` (bss-028); `pt:capability/go-live-readiness-check`: `pt:role/site-reliability-engineer` (pt-044); `pt:capability/vendor-data-recovery`: `pt:role/delivery-engineer` (pt-047); `pt:capability/marketing-material-compliance-check`: `pt:role/product-marketer` (pt-049). All four confirmed (A); the roles stay candidates |
| 12 (follow-up) | How to show a branch in a journey (`ontologies/technical/domain-models/reviews/journey-branches.md`) | A: option B adopted as a Technical Team proposal (not an approved standard) and applied to `mgmt:journey/suspected-financial-fraud` only; the other candidate journeys are unchanged |
