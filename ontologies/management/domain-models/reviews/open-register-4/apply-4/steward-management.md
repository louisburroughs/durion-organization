---
id: mgmt:review/open-register-4-steward-management
status: draft
owner: mgmt:subdomain/governance
---

# Knowledge steward for the Management Team: fourth open register apply (11 December 2026)

Files touched, all under `ontologies/management/`: `knowledge-catalog/contracts/errors.md`, `knowledge-graph/graph.yaml`, `knowledge-catalog/glossary.md`, `domain-models/decisions-steward-survey.md` (one reading note), and three small rows addressed to Management files (listed under 4). No context-map table or generated file was edited. Nothing was committed.

## 1. errors.md

**Added** (status `draft`, each marked "proposed in the fourth open register apply"; all five were already cited by Management contracts and tool designs, so `validate_catalog.py` and `validate_tools.py` failed on them before):
- `mgmt.not-permitted.preservation-where-accounting-may-be-implicated` (R-01, C-06)
- `mgmt.not-permitted.billing-end-before-wind-down-notice-period` (P-35, K-19). The notes give no retry, so the column reads "not stated".
- `mgmt.undecided.unclaimed-property-state-not-known` (P-38, mgmt4-076). Retry "not stated".
- `mgmt.not-ready.service-performance-review-not-held` (P-06)
- `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` (C-08)

**Retired** (row kept, status `retired`, replacement and "fourth open register, 11 December 2026" given). I grepped every catalog, tool design and graph in all four teams. Only prose that says the code is "no longer raised" still names them; no contract table and no tool design `errors` list cites them:
- `mgmt.undecided.engagement-signal-aggregation-level` and `mgmt.undecided.exit-feedback-aggregation`: replaced by `mgmt.not-permitted.fact-identifies-a-person` (mgmt4-047, P-15).
- `mgmt.undecided.intake-recipient-named-in-complaint`: replaced by `mgmt.not-permitted.management-member-complaint-in-complaint-intake` (R-02).
- `mgmt.undecided.outcome-decider-named-in-complaint`: replaced by `mgmt.not-ready.executive-or-board-outcome-not-decided` (R-02).
- `mgmt.undecided.substitute-investigator`: replaced by `mgmt.not-permitted.investigator-is-subject-of-complaint` (R-02).
- `mgmt.undecided.research-partnership-as-strategic-partnership`: no replacement (Q-084, mgmt4-052).
- `mgmt.undecided.investment-case-outside-funding-envelope`: replaced by the new venture-envelope code (C-08).
- `mgmt.undecided.team-risk-not-defined`: no replacement (P-22).
- `mgmt.undecided.team-spending-limits-not-set`: no replacement (P-07).
- `mgmt.undecided.continuity-input-link-not-agreed`: no replacement (mgmt4-056). **Depends on the cartographer:** the notes say retire it once the three continuity rows are drawn. The contracts already say it is not raised. If the cartographer does not draw the rows, revert this one row to `draft`.

**Still cited, so not retired** (prose and competency questions, which are not contract tables or tool designs):
- Competency questions (`ontologies/management/domain-models/competency-questions.md`) still cite `engagement-signal-aggregation-level`, `continuity-input-link-not-agreed` and `team-spending-limits-not-set`. They are flagged for retest by earlier registers; I did not edit them.
- Prose in `strategic-partnership-planning.md` (open question 2), `team-risk-reporting.md`, `team-spending-decisions.md`, the three continuity contracts and entries, `complaint-intake.md`, `corrective-outcome-decisions.md` and `engagement-measurement.md` / `exit-feedback-collection.md` names the retired codes only to say they are replaced or no longer raised. `ontologies/technical/knowledge-catalog/capabilities/backup-and-recovery-requirements-proposal.md` (line 105) and `ontologies/management/domain-models/decisions-steward-survey.md` and the Product Team's `decisions-steward-survey.md` also name the continuity code.
- Kept on purpose: `mgmt.undecided.credit-or-refund-above-pricing-limit` (rule from P-03 and P-17; the dollar figure is set at the first operating budget; retires with `pt.undecided.credit-or-refund-against-pricing-limit` and `bss.undecided.credit-or-refund-outside-pricing-limit` once the Management Team sets the cap, K-18, P-31, C30, pt4-056); `mgmt.undecided.outside-buying-limit-not-defined` (still cited by `team-purchase-payment` and Product Team files; I took `corporate-purchasing` out of its "Raised by", as `mgmt-shared-operations` asked).

**Widened or reworded:**
- `mgmt.not-permitted.fact-identifies-a-person`: added engagement-measurement and exit-feedback-collection.
- `mgmt.not-permitted.management-member-complaint-in-complaint-intake`: "every holder named" (R-02).
- `mgmt.not-ready.executive-or-board-outcome-not-decided`: meaning widened to "every holder of the Employment and separation officer role is named". Corrective-outcome-decisions was already a raiser.
- `mgmt.not-permitted.investigator-is-subject-of-complaint`: "or named in it", next step is now the R-02 route, added governance-report-handling.
- `mgmt.withdrawn.selected-person-withdrew`: added the Management hire-outcomes contract. Employment-agreements was already there.
- `mgmt.declined.team-risk-report-already-received`: added enterprise-risk-register; next step follows option B (first report stands, correction as a note, a new risk waits for the next quarter or is referred as an emergency). Team-risk-reporting was already there.
- `mgmt.declined.outside-investigator-not-qualified`: widened to a failure of the P-04 selection method.
- `mgmt.not-permitted.fraud-hold-notice-outside-compliance`: added the new records-to-preserve contract.
- `mgmt.withdrawn.escalated-decision-resolved-in-team`: next step reworded (team's consensus stands, escalation withdrawn, a decision already handed back stands; pt4-038).
- `mgmt.declined.escalation-outcome-not-the-teams-decision`: "direction" read as "input" (K-03, mgmt4-014).
- The fraud, due diligence, billing-data and IP codes named in the finance and strategy notes: "Raised by" widened to the new cross-domain contracts (`mgmt.not-ready.fraud-findings-not-established`, `mgmt.not-permitted.claim-pursuit-by-fraud-investigation`, `mgmt.not-permitted.controller-fraud-investigated-in-finance`, `mgmt.not-ready.due-diligence-release-not-approved`, `mgmt.not-ready.disclosure-gate-not-passed`, `mgmt.not-permitted.counterparty-contact-outside-strategy`, `mgmt.withdrawn.due-diligence-request-withdrawn`, `mgmt.not-found.billing-record-not-found`; `mgmt.declined.ip-registration-not-approved` gains the Business Support IP contract, bss4-051).
- `mgmt.undecided.settlement-decision-authority` and `mgmt.undecided.claim-pursuit-decision-authority`: narrowed to "the dollar values of the 1% and 5% shares are not set until the first operating budget".
- `mgmt.undecided.service-agreement-disagreement`: the route is decided (mgmt4-036 A), so the row now states it. **I kept the code and its `undecided` class and did not rename it**: a rename would change the Management contract, the Shared Services contract, the tool design and Business Support's service-catalog-publication contract. Choosing between a rename to a settled class and keeping the id is for `mgmt-shared-operations` and `mgmt-strategy-governance` (see 5).

## 2. Graph (`knowledge-graph/graph.yaml`; `validate_graphs.py`: 0 errors, 0 warnings)

**New nodes (11):**
- Role `mgmt:role/outside-employee-relations-investigator` (R-02), with `relates_to` `mgmt:domain/human-resources` (home), `mgmt:domain/strategy-governance`, and the capabilities `complaint-investigation`, `governance-report-handling` and `management-member-complaint-intake`. The two agents differed on the domain edges; I took both and flag it for them to confirm.
- Ten `Document` nodes (`mgmt:contract/<slug>`, status draft, with `documented_by` edges from each side's subdomains and capabilities, the other team's subdomain edges included, as for earlier contracts): fraud-finding-that-caused-a-loss (Accounting to Disputes & claims); due-diligence-findings-and-answers (New investor relations to Strategy); billing-and-revenue-data (to `pt:subdomain/business-analytics`); hire-outcomes (Management side); records-to-preserve (to `bss:subdomain/records-management-retention`, with `bss:capability/legal-hold-handling`); sale-or-spin-off-terms (to `pt:subdomain/product-succession-continuity`); and three emergency-access contracts (Product, Business Support, Technical; each `documented_by` from the team's `responsibilities-tmlus` subdomain, Workplace technology & support and `break-glass-access-custody`). The other three stewards should not add these edges again; the validator does not forbid it.
- The old `compliance-to-accounting-financial-reporting-records-to-preserve` node is now `retired` (the catalog file already was), and its edge from Accounting & financial reporting was dropped.

**Edges and text:**
- `mgmt:journey/capital-raise` `uses` `mgmt:capability/outbound-disclosure-compliance-check`, stage 6, with the note (mgmt4-051). `disclosure-policy` is not added at stage 6.
- `mgmt:journey/escalated-deadlock-resolution` stage 3 roles: added `mgmt:role/management-consensus-facilitator`, `mgmt:role/chief-executive-officer`, `mgmt:role/governance-rules-steward` (R-12). The notes say "stage 3"; stage 3 is the escalation stage, and I took that to be the receipt.
- `mgmt:role/compliance-officer` `relates_to` `mgmt:capability/finance-system-configuration` and `bss:capability/legal-hold-requests` (R-01).
- Removed `bss:role/records-manager` `relates_to` `mgmt:capability/finance-system-configuration` (C-06: the Records manager's hold is received in Records management & retention).
- `mgmt:capability/new-hire-intake` `triggers` `mgmt:capability/team-hiring-within-procedures` (mgmt4-054; the Business Support and Technical equivalents already exist).
- Foreign contract nodes: `documented_by` from `mgmt:subdomain/team-budget`, `membership-hiring` (two Business Support contracts), `governance` (two escalated-matters contracts and the Technical original-TMLU contract) and `payroll-benefits` (Technical bonus allocations). The Product Team's original-TMLU edge and the Technical R-03 and Product R-12 role edges already existed.
- `governed_by` edges from `mgmt:capability/engagement-measurement` and `exit-feedback-collection` to `mgmt:policy/people-risk-reported-in-aggregate-only` (their contracts already enforce it; `validate_catalog.py` failed on this before).
- Descriptions: `mgmt:capability/capital-allocation` and `mgmt:capability/escalated-deadlock-resolution` (wording from the notes, C-08 and E-0 to E-3, K-03); `mgmt:role/employee-relations-investigator` ("other than the C-level executives (to start, the CEO and the CTO)", mgmt4-049); the CTO's edge to `strategic-partnership-planning` gained the R-11 sentence.
- Already in place, no change: R-30 `owned_by`, `requires` edges of mgmt4-050, the relabel of `mgmt:role/disputes-and-claims-coordinator` to "Disputes and claims lead", R-03 and R-12 role edges.

## 3. Glossary and decision record

- "Direction (outcome of an escalation)" and "Escalated deadlock resolution": hiring outcome now reads "input" (K-03). The term name is unchanged. "Carrying out of an outcome" still says direction for a hiring decision the CEO or the CTO decides for the Management Team's own hire; I left it.
- "Funding envelope" and "Capital allocation": reworded to the portfolio and venture envelope split (C-08). The notes said "Funding envelope", "Investment case" and "Due diligence" were in no glossary; they are (the last as "Due diligence request"), so I added nothing.
- `domain-models/decisions-steward-survey.md`: one reading note under "Not settled" saying K-03 reads "direction" in rows D-02, E-2, Q-086 and Q-087 as input. The rows are not edited.

## 4. Other domains' files applied (exact file and change given)

- `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml` (line 181): the receiver on the Business Support side is `bss:operation/escalation-to-management-team/record-escalation-outcome` (bss-team-management).
- `ontologies/management/knowledge-catalog/contracts/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md`: source operation and event id now named (bss-team-management).
- `ontologies/management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md`: P-08 recorded in the open point on membership dates (pt-finance, mgmt-human-resources notes). Wording is from P-08 option A.

## 5. Not applied, with reason

- Context-map rows, `domain-coupling.dot`, the cartographer's retirement dependency for `continuity-input-link-not-agreed`: the cartographer's work.
- `bss:rag/usc-42-2000e-7` licence: Business Support steward's job.
- Edges whose source node belongs to another team (`bss:capability/profit-participation-calculation` `relates_to` `mgmt:subdomain/team-budget`; `bss:capability/team-usage-reporting` to the four membership-hiring subdomains; `bss:capability/team-risk-reporting` to `mgmt:capability/risk-insight-sharing`; `tech:capability/recommendation-and-adoption-register` to `mgmt:subdomain/workplace-technology-support`; `pt:capability/product-retirement-execution` `triggers` `mgmt:capability/product-succession-and-retirement`; journey branches and stage variants in `pt:journey/service-credit-or-refund` and `pt:journey/product-purchase-to-payment`; bss and tech journey stage roles; `bss:journey/over-limit-purchase-advice`; `bss:journey/compliant-path-design`): other stewards' graphs.
- Closing the stage-2 gap of `mgmt:journey/management-member-complaint-investigation` (HR: "if that gap is the substitute-investigator one, steward to confirm"): the gap reads "who steps in is not decided beyond 'nobody investigates themselves'", which R-02 now settles, but the stage `roles` list and wording need the HR agent's choice. Left. The stage should gain `mgmt:role/outside-employee-relations-investigator`.
- Journey stage change for Procurement's engagement of the outside investigator (R-02): no stage named.
- Tool-design and contract edits addressed to domain agents that need event ids or a new contract not yet written (`member-selection.yaml` emits, `own-deadlock-handling.yaml`, `escalated-deadlock-resolution.yaml` events, `new-member-onboarding.yaml` C51, `strategic-partnership-planning.yaml` events, `bonus-payout`, the Technical case-start notice contract, `risk-insight-sharing.yaml`, `mandatory-cross-team-change-coordination` mirror entries, `above-limit-price-decision.yaml` events, `profit-share-allocation` consumes): each needs an event id or contract the sender has not named, or is the receiving domain agent's own file. Left to the domain agents.
- `mgmt.undecided.emergency-binding-decision-scope`, `mgmt.undecided.service-agreement-disagreement` rename, `bss.undecided.reserved-matter-referral` (Business Support steward): not mine or no source wording.
- Management domain map: parking C20 and C30 under Finance & Investor Relations open questions (mgmt-finance notes: "with `knowledge-steward`") and closing open questions per mgmt-team-management / pt-management notes: not done; the domain map is a Governance document and the notes give the text only for C20 and C30. Open.
- `mgmt:access/treasury-controls-administration` is generated with `owned_by` the Treasurer while R-13 has the Financial controller release the payment run: generated file, not edited.

## 6. Checks (after my edits)

- `validate_graphs.py`: 4 graphs, 5083 nodes, 0 errors, 0 warnings.
- `validate_catalog.py`: no error concerns a Management file. The errors left are in Business Support (3 files) and Technical contracts (undefined `bss.*` and `tech.*` codes: for example `bss.declined.selection-stays-with-team`, `bss.not-ready.own-consensus-not-sought`, `tech.not-found.facilitation-request-not-recorded`, `tech.not-ready.product-artifacts-not-masked`) and are for their stewards. Management contracts that cite `bss.undecided.delegated-limit-values` (`above-limit-contract-signature.md`, `governance-to-service-catalog-service-levels-delegated-limits.md`) and `bss.declined.own-cross-team-emergency-not-led-by-team` (`enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md`) fail only until the Business Support steward defines those codes.
- `validate_tools.py`: two errors in Management files, both domain-agent design choices, not steward edits:
  - `ontologies/management/tools/operations/billing-service-configuration.yaml`, `issue-wind-down-notice`: an AI-led, human-approved command needs an approval before effect. The approver is not named in any source I have.
  - `ontologies/management/tools/operations/employment-agreements.yaml`, `close-withdrawn-hire-records`: the verb "close" is not in the allowed list (approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw).
  - Technical-team ones are for the Technical steward (for example `escalation-to-management.yaml` `close-facilitation-request`, `team-risk-reporting.yaml` `receive-risk-insight`, undefined `tech.*` codes) and Business Support's (`escalation-to-management-team.yaml`, `signature-routing.yaml`).
- `generate_catalog_index.py --check`: no Management `index.md` is stale (the Business Support one is). `generate_tools.py` was not run (no operations file was changed by me except the one note in `escalated-deadlock-resolution.yaml`, which changes no generated file).

## 7. Still open

- Choice for `mgmt.undecided.service-agreement-disagreement` (keep the id, or rename to a settled class and change the four citing files).
- The domain agents' domain-edge choice for the outside investigator role, and the stage-2 gap of the management-member complaint journey.
- Retest of the competency questions that cite retired codes.
- Retry values for `mgmt.not-permitted.billing-end-before-wind-down-notice-period` and `mgmt.undecided.unclaimed-property-state-not-known` (no source states them).
- The approver for `issue-wind-down-notice`.
