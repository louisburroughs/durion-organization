---
id: mgmt:review/open-register-4-apply/steward-business-support
status: draft
owner: Business Support Team (knowledge steward)
---

# Fourth open register, apply step 2: steward for the Business Support Team

Files touched are all under `ontologies/business-support/`. Nothing was committed. Generators were not run (the main session runs them).

## Applied

**1. RAG licence (`rag/manifest.yaml`).** `bss:rag/usc-42-2000e-7` said "Government of Canada; reuse terms not checked; linked only, not stored". The other US federal sources carry "US federal government work; linked only, not stored", so that licence is now used. Seven more entries had the same fault (all Cornell LII pages of US Code or CFR text): `usc-42-12112`, `usc-42-2000ff-1`, `usc-29-623`, `usc-29-631`, `cfr-29-1602-12`, `cfr-29-1627-3`, `cfr-29-1607-4`. They now carry the same text. The three real Canadian entries (the PIPEDA and retention pages and the one at line 176) keep "Government of Canada".

**2. `contracts/errors.md`.**
- Retired (row kept, status `retired`, reason and "fourth open register, 11 December 2026" in the rule column):
  - `bss.undecided.process-history-outside-team-escalation` (bss4-042; no replacement).
  - `bss.undecided.pricing-advice-for-proposed-product` (bss4-048 B; no replacement).
  - `bss.undecided.p-l-view-readers` (replaced by `bss.not-permitted.p-l-view-reader-not-named`, R-10, C31). The Product Team's `product-p-l-review.md` already says "retired".
  - `bss.undecided.plan-against-funding-envelope` (case is now guarantee 8 of `funding-and-phasing-options`, bss4-046). The row says "to be confirmed": the decision does not name the code.
  - `bss.undecided.own-tmlu-record-retention-period` (P-20).
  - `bss.undecided.own-team-risk-not-defined` (P-22).
  - `bss.undecided.reserved-matter-referral` (bss4-049; no replacement).
  - `bss.undecided.purchase-above-outside-buying-limit` (now an output of `budget-and-limit-guidance`, guarantee 10; D-07, R-31).
  - `bss.undecided.vendor-check-required` (guarantee 13 of `vendor-security-requirements`, P-13).
- Added (marked "proposed in the fourth open register apply"): `bss.not-permitted.own-tmlu-record-disposal-not-approved` (by `bss-team-management`; P-20, tech4-043) and `bss.not-ready.finance-hold-implication-not-judged` (by `bss-legal`; R-01, mgmt4-073). Both were already cited by contracts and tool designs.
- Narrowed: `bss.undecided.signature-limit-for-contract-change-or-ending` (notices, and terminations or assignments other than a sale's; pt4-054 settles the rest).
- Widened: `bss.not-ready.required-signature-result-not-on-record` (P-13 lists; Sales & customer contracts' own approval for a customer contract; bss4-050, C-01 A); `bss.undecided.funding-for-not-yet-profitable-product` (funding rule is P-37; no figure set until the first operating budget).
- "Raised by" widened: five screening codes (`role-not-open`, `selection-stays-with-team`, `background-check-not-in-screening`, `reference-check-not-in-screening`, `screening-criteria`) to the three new screening contracts; `frameworks-not-published` and `selection-stays-with-team` to the three training contracts; `no-fitting-recruiting-partner`, `recruiting-partner-not-chosen` and `delegated-limit-values` to the recruiting-partner sourcing contract; eight escalation codes to `consensus-decisions-escalation-to-governance-escalated-matters`.
- Reworded: the "What the caller does next" cell of `bss.declined.own-escalation-outcome-not-the-teams-decision` now says "input" instead of "direction" (K-03).

Retired codes still cited only in prose or history (they do not block retirement): `competency-questions.md` (Business Support and, for two codes, Product Team), older review notes, `decisions-steward-survey.md`, capability and contract "settled" notes, and the open notes of tool designs that say "no longer raised". No contract table or tool design `errors` list cites any of the nine (`validate_catalog.py` and `validate_tools.py` report none). Product Team `contracts/errors.md` and `product-purchasing.md` mention `purchase-above-outside-buying-limit` as history only.

**3. `knowledge-graph/graph.yaml`** (`validate_graphs.py`: 0 errors in the Business Support graph).
- Journeys: `anonymised-pattern-sharing` (new stage order, re-identification check at stage 4, `hands_to` line, four `uses` stages moved; bss4-063); `tmlu-commitment-dispute` stage 7 (five roles, stage note; bss4-062, C-07); `credit-refund-financial-effect` (description and stage 3 name now say costs, stage 3 role `profit-participation-calculator` removed; bss4-065 A); `over-limit-purchase-advice` stage 3 (`uses` `mgmt:capability/above-limit-purchase-decision`, `mgmt:role/corporate-secretary` added, old gap replaced; bss4-020, D-07, R-31); `compliant-path-design` stage 6 (`uses` `mgmt:capability/obligations-register-publication`, gap reworded, the exception edge kept with a note; bss4-049).
- Edge removed: `bss:role/service-credit-financial-advisor` `relates_to` `bss:capability/profit-participation-calculation` (R-05 A). Duplicate `parallel_with` between `data-protection-impact-checks` and `vendor-security-requirements` reduced to one.
- Edge fixed: `tmlu-negotiation` to Consensus facilitation & escalation support now says "for facilitation" (bss4-018).
- Descriptions only: roles `bss-tmlu-record-keeper` and `bss-consensus-steward`; the mode reason of `tmlu-record-keeping`.
- Eleven `Document` nodes added: the seven People Enablement contracts, `product-economics-profit-participation-to-team-budget-profit-participation`, `consensus-decisions-escalation-to-governance-escalated-matters`, and the capability contracts `people-practice-materials-feedback` and `training-provider-review` (bss4-023), each with `documented_by` from its sending subdomain or capability; the two `-to-bss-` contracts also from `bss:subdomain/membership-hiring` (receiving side, bss4-024). New `Concept` `bss:term/help-has-ended`.
- `relates_to` (`shared-meaning`) edges: 14 for the four Coaching & Advice contracts and the vendor-check contract (3+3+5+3 and 5), 8 for the two pricing contracts, 6 for the three usage-report contracts, 2 for the new profit-participation contract, 8 for the screening and training contracts, 1 for the partner contract (bss4-064). Four edges from `team-usage-reporting` to each team's `membership-hiring` (bss4-056) and one from `service-usage-recording` to `bss:subdomain/contract-support` (bss4-058).

**4. Glossary.** "Team pricing limit" now says it applies to a proposed product as it would apply (Financial Advisory 10). "Steps already taken" now lists consensus facilitation as a step for every matter. New entry "Help has ended", worded from the contract's own row (bss4-041).

**5. Domain map open questions** (hand-kept file `domain-models/domain-map.md`): the three questions parked by the third register are marked settled (bss4-058 A, bss4-040, bss4-041 A); C10 and C15 parked. `generate_agents.py` must be run.

## Not applied, with reason

- Glossary "Deadlock (of the Management Team)": no source defines it; nothing guessed.
- Glossary "Vendor": the definition is a Proposal by `bss-procurement-advisory`; it needs `bss-data-management-security`'s agreement, so it was not adopted.
- `profit-participation-calculation` `relates_to` `mgmt:subdomain/team-budget`: the source names the counterpart, not the edge ("confirm").
- Edge `risk-insight-sharing` from `team-risk-reporting` (marked optional); edge `data-protection-impact-checks` `requires` `recruiting-partner-search` (the contract and the graph disagree; no source decides which is right).
- R-01 edge `mgmt:role/compliance-officer` to `bss:capability/legal-hold-requests` and R-10 edges in the Technical graph: the `from` node belongs to another team's graph; for the Management and Technical stewards.
- Receiving-side `documented_by` edges from `pt`, `tech` and `mgmt` subdomains to the new contracts (bss4-024): they live in the receiving team's graph. Missing: `mgmt:subdomain/governance` to the escalated-matters contract, `mgmt:subdomain/team-budget` to the profit-participation contract, and `pt`/`tech`/`mgmt:subdomain/membership-hiring` to the screening, training and partner contracts.
- bss4-007: both typed edges already exist (`tmlu-record-keeping` precedes `tmlu-procedure-stewardship`; `team-risk-reporting` precedes `enterprise-risk-register`).
- Generated files (`permissions.yaml`, `access-capabilities.yaml`, `index.md`, capability and journey maps): not edited by hand. One generated permission description still says "direction" for a hiring decision (`permissions.yaml` line 1617); fix at the source operation, then regenerate.
- bss4-012 (retest of flagged competency questions), bss4-019 (wording sweep) beyond the errors.md cell above: not done; `competency-questions.md` is a shared file.
- The Business Support context-map rows and diagrams: the cartographer's.

## Still open

- `validate_tools.py` reports two errors in Business Support tool designs, which are domain agents' files: `people-practice-materials-feedback.yaml` `delete-expired-feedback` (verb "delete" is not an allowed command verb; `dispose` is) and `team-risk-reporting.yaml` `receive-risk-insight` (verb, and an AI-led, human-approved command needs approval before effect). The same pair of problems appears in Technical's `team-risk-reporting.yaml`, `escalation-to-management.yaml` and `learning-effectiveness-review.yaml` and two Management files (10 errors in all). Owners: `bss-people-enablement`, `bss-team-management` and the other teams' agents.
- `validate_catalog.py` has two errors, both Management's: `engagement-measurement` and `exit-feedback-collection` lack a `governed_by` edge to `mgmt:policy/people-risk-reported-in-aggregate-only`.
- `validate_graphs.py` showed one error from the Product Team graph (`pt:journey/service-credit-or-refund`, stage 4 outside branch `above-limit-credit-or-refund`) during my work; it is gone on the last run.
- `generate_catalog_index.py --check` says the Business Support `index.md` is stale (the new Document nodes and glossary entry; contracts); run the generators. Also needed: `generate_tools.py`, `generate_agents.py`, `generate_capability_maps.py`.
- Open points from the domain notes remain with their agents: masking method (C-05), which capability holds the stage 4 pattern check, Technical request event ids, the break-glass request's capability, who gives the member count (bss4-056), P-20 revision question, evidence rows (E-01, E-02).
- The `plan-against-funding-envelope` retirement needs confirmation.
