---
id: mgmt:review/open-register-3-apply/steward-bss
status: draft
owner: Business Support Team (knowledge steward)
---

# Third open register, apply step 2: Business Support steward

Sources: `APPLY-3.md`, `FINAL-SET.md`, `BOARD-ANSWERS.md`, `REVISIT.md` and the nine `bss-*` notes in this folder (the other 20 notes were searched for rows addressed to Business Support files). Everything stays `status: draft`. No outside source was added.

Checks run at the end: `validate_graphs.py` 0 errors (the 2 warnings are Management branches with no decision, not this team's); `validate_catalog.py` 0 Business Support errors (the 11 left are Product Team codes); `validate_tools.py` no Business Support error except two generated files (see Still open).

## Applied

### 1. `knowledge-catalog/contracts/errors.md`

- **Retired** (row kept, status `retired`, "Settled and retired: ... (third open register, 10 December 2026)"), each after checking that no contract error table or tool-design `errors` list in any team still cites it:
  - `bss.undecided.privacy-check-before-pattern-sharing` (P-16)
  - `bss.undecided.candidate-record-retention-period` (P-18)
  - `bss.undecided.confidential-service-use-in-usage-report` (P-15)
  - `bss.undecided.service-level-without-service-agreement` (bss3-020; this replaces point D-12, which had left it open)
  - `bss.undecided.credit-and-refund-effect-on-profit-participation` (P-20)
  - `bss.undecided.corporate-budget-procedures-not-defined` (P-19; its two last citations, in `operating-budget-management`, were removed first, see 2)
  - `bss.undecided.team-budget-handover-to-sourcing` (bss3-034)
  - `bss.undecided.results-explanation-for-other-teams` (bss3-035)
  - `bss.undecided.own-team-risk-report-link-not-agreed` and `bss.undecided.own-team-risk-reporting-point-not-defined` (bss3-044, P-32)
- **Added:** `bss.not-permitted.issue-approved-by-calculator` (R-01) and `bss.not-permitted.p-l-view-reader-not-named` (R-10). These were the only two `bss.*` codes cited anywhere in `ontologies/` and not defined; every other cited `bss.*` code is now defined.
- **Narrowed or reworded:** `bss.undecided.delegated-limit-values` (only the dollar cap is open, P-31); `bss.undecided.plan-against-funding-envelope` (P-01); `bss.undecided.reserved-matter-referral` (bss3-039); `bss.undecided.out-of-hours-reachability` (R-08 and Data Management & Security 5); `bss.undecided.privacy-requirements-handover-message` (bss3-041); `bss.undecided.own-team-risk-not-defined`, `bss.undecided.own-key-person-dependency-risk-reporting` and `bss.not-found.own-no-team-risk-to-report` (P-32); `bss.undecided.own-tmlu-procedures-not-available` (bss3-012); `bss.declined.own-escalation-outcome-not-the-teams-decision` (E-0 to E-3: the decision is recorded as the Management Team's and binds the team except on a hiring decision, where it is direction).
- **Widened:** `bss.not-found.no-vendor-check-result` now lists `recruiting-partner-engagement-support` as a raiser.
- **Re-pointed:** `bss.undecided.tmlu-commitment-coaching-for-team-without-link` (bss3-011): its source is the raising contract `tmlu-review` (open question 4), no longer the deleted capability. The code stays: it is still cited.
- Escalation codes `own-escalation-outcome-for-other-matters`, `own-escalation-procedure-not-defined`, `own-service-complaint-escalation-route`, `own-persistent-deadlock-criteria` and `escalation-path-not-published` were already retired.

### 2. Rows addressed to Business Support files

- `contracts/retention-schedule-management.md` line 75 (Data Management & Security note): dropped the retired candidate-record code from the list and added the 2-year period for records of candidates not hired (P-18).
- `contracts/operating-budget-management.md` (guarantee 5, the error row, the policy note) and `tools/operations/operating-budget-management.yaml` (the `errors` list): P-19 applied, the retired corporate-procedures code removed (Financial Advisory's row to Team Management).
- `tools/operations/consensus-decision-making.yaml`: the text of `record-consensus-outcome` was shortened to eight sentences so `validate_tools.py` passes; it kept its meaning (the Management Team's decision is kept apart from the team's own consensus). Not a note's row: a check failure in a Business Support file.
- `domain-models/domain-map.md`: the open-questions block now holds the three parked points the notes asked to park (the bss3-047 Proposal; a notice date closer than 30 days; no "help has ended" event in the conflict coaching contract).

### 3. Graph `ontologies/business-support/knowledge-graph/graph.yaml`

- **Documents** (10, `props.kind: contract`, `contract_kind: cross-domain`, `status: draft`, each `documented_by` from the sending subdomain, as the existing ones): four consensus facilitation contracts (Product Team, Technical Team, own team, Management Team's deadlock coaching); three usage-report contracts (own team, Technical Team, Management Team); two pricing advice contracts (Pricing & subscriptions, New product & ontology proposals); one vendor check contract (Purchasing & outside services).
- **Journeys:** `bss:journey/escalation-support` (outcome and `hands_to` to the Management Team's decision, stage 5 renamed "Decision by the Management Team"); `bss:journey/tmlu-commitment-dispute` (`hands_to`); `bss:journey/unresolved-issue-escalation` (outcome: the decision is recorded by the Consensus facilitator and binds except on a hiring decision; no step to The Board); `bss:journey/pricing-advice` (stage 5 gap removed, above-limit hand-off added to `hands_to`); `bss:journey/profit-participation-query` (stage 3 gap removed); `bss:journey/credit-refund-financial-effect` (branch `above-limit-credit-or-refund` at stage 4, rejoining at 5, branched `uses` edge to `mgmt:capability/above-limit-price-decision`, a stage variant naming the CEO and the Corporate secretary from R-31, outcome reworded); `bss:journey/compliant-path-design` (stage 6 gap reworded, `uses` of `pt:capability/deadlock-escalation` removed); `bss:journey/outside-counsel-engagement` (Regulatory advisor added to stage 2, R-02); `bss:journey/method-library-review` (stage 2 gap removed, R-04).
- **Edges:** the vendor check moved from the guidance capability to `vendor-security-requirements` (`precedes` `vendor-selection-guidance`, `parallel_with` `data-protection-impact-checks` both ways; three old edges removed); the note on `recruiting-partner-search` `precedes` `vendor-security-requirements` reworded (bss3-026); role edges for R-08 (Access administrator), R-09 (the three budget stewards read their team's usage report), R-10 (Financial controller and Portfolio steward read the P&L view) and the widened Privacy officer edge (R-11); three `relates_to` edges from `team-usage-reporting` to the receiving budget subdomains; `member-selection` `relates_to` People-practice training & materials (bss3-028).
- **Role nodes:** descriptions of `bss:role/bss-consensus-steward` (sends an escalation and records the Management Team's decision, E-3; chosen by consensus, rotating at the quarterly TMLU review, R-12) and `bss:role/bss-tmlu-record-keeper` (R-12). No new role node was needed.
- R-05, R-06 and the owners for R-01, R-02, R-11 matched the graph already.

### 4. Domain map (`domain-models/domain-map.md`)

The rows "Consensus facilitation & escalation support" and "Consensus decisions & escalation" now state the path: mediation by a Coaching & Advice member who steps outside the debate for the team's own matters, then the Management Team for a decision, binding except on a hiring decision where it is direction; the Consensus facilitator sends and records; the team never sends a matter to The Board, which weighs in only when the Management Team cannot agree (cites `open-register-3/REVISIT.md`). A new Decisions-from-review row (10 December 2026) records E-0 to E-3 and what they replace; the row of 5 December 2026 points to it.

### 5. Decisions (`domain-models/decisions-steward-survey.md`)

New section "The third open register (10 December 2026)": E-0 to E-3 and what they supersede, 18 role answers, 24 policy answers, the evidence answers, and 31 team items settled by consent with their sources.

## Not applied (with reason)

- **`bss.undecided.p-l-view-readers` is not retired.** The Product Team's `contracts/product-p-l-review.md` (lines 41 and 99) still names it in two table cells. The Product Team steward should reword them; then the code can be marked retired (replacement `bss.not-permitted.p-l-view-reader-not-named`, R-10).
- **`bss.undecided.vendor-check-required` is not retired.** `tools/operations/renewal-and-exit-advice.yaml` (line 94), `tools/operations/external-training-programme-sourcing.yaml` (line 159) and the two matching contracts still list it. The citers are Procurement Advisory's and People Enablement's domain agents' to drop (P-13); then it retires.
- **`bss.undecided.pricing-advice-for-proposed-product` is not retired.** Still in two `errors` lists of `pricing-advice.yaml`; no source decides it ("possibly", pricing-advice contract open question 12).
- **Stage 7 of `bss:journey/tmlu-commitment-dispute`** (sender becomes the team's own Consensus facilitator): a journey-stage role change, The Board confirms.
- **Stage 2 of `bss:journey/anonymised-pattern-sharing`** (the privacy check after P-16): three options in the coaching note, The Board chooses; stage left as it is.
- **Typed edges proposed by Team Management** (`tmlu-record-keeping` `precedes` `tmlu-procedure-stewardship`, `team-risk-reporting` `precedes` `enterprise-risk-register`): both edges already exist in the graph.
- **`documented_by` edges from the receiving subdomains** to the new contracts (Product, Technical, Management teams' subdomains; the Product Team's `pt:subdomain/purchasing-outside-services`): they belong in the receivers' graphs. The existing contracts follow the same pattern.
- **Term edges** (`relates_to` shared-meaning terms) for the ten new contract nodes: no source names the terms; not guessed.
- **Rows for other Business Support agents' tool designs** (new `consumes` entries: `vendor-assessment-result-approved` in `vendor-security-requirements-guidance.yaml`, the recruiting partner designs and `outside-service-contracting.yaml`; `team-usage-reporting` event consumers; the hire-outcome and case-notice events in `hiring-under-corporate-procedures.yaml`; `facilitation-requested` in `tmlu-commitment-negotiation-support.yaml`; `security-relevant-finding-referred` in `vulnerability-tracking.yaml`; `proposed-product-pricing-advice-requested` in `pricing-advice.yaml`; the "hiring given up" reason in `candidate-screening-support-to-membership-hiring-screened-candidates.md`; the `request-screening` and `request-training` consumers; the deletion of a sentence in `member-selection.yaml` line 149; the Related capabilities rows of `vendor-security-requirements.md` and `data-protection-impact-checks.md`; the P&L and budget-and-limit rows): each needs an event id or contract id another team has not yet written, or is a tool-design wording the owning domain agent chose not to make in step 1. Not guessed.
- **Competency questions** (bss3-009), **generated descriptions** (bss3-008) and the **domain-coupling diagram** (bss3-010): not part of the steward's six steps; cartographer or domain agents.

## Still open

- **Generated files are stale; the main session must run the generators:** `generate_capability_maps.py` (capability, role and journey maps), `generate_tools.py` (Business Support `permissions.yaml` and `access-capabilities.yaml` lack `bss:permission/member-selection/request-screening` and `request-training`), `generate_agents.py` (`bss-coaching-advice` and `bss-team-management` quote the changed domain-map rows), `generate_catalog_index.py` (Technical Team only), `generate_diagrams.py` (cartographer).
- **Two capability contracts have no `Document` node** in the graph: `people-practice-materials-feedback` and `training-provider-review` (earlier gap, not from this register; nothing fails).
- **Collision for The Board:** E-0's word "mediation" against the domain map's rule that Business Support is never a neutral go-between within another team (Coaching & Advice, collision 1). Files word the first step as consensus facilitation for other teams and as mediation by a member who steps outside the debate for this team's own matters. Also: which role is the Business Support Team's Consensus facilitator (`bss:role/bss-consensus-steward` or `bss:role/consensus-facilitator`); whether a binding decision can set a member's TMLU commitments; R-16 against mgmt-081; R-27 and R-32 against earlier decisions on legal holds and emergency access (Data Management & Security, collisions 1, 3, 4); P-12 against P-52; P-78 against A6.
- **Evidence still owed:** P-09, P-10, P-11, P-12, P-16, P-18 and R-12 are marked "needs evidence"; E-01 is parked (no state or province list), so state and provincial law is not checked.
- Not decided and not invented: the dollar cap of the delegated limits (set by The Board at the first operating budget); who sets the review date of a method (P-03); how each P-08 element is shown; "used across teams" (bss3-054 value 3); what "one month's fees" means for a yearly plan; where the 12-month credit and refund history comes from; whether the Management Team's own share is calculated in profit participation calculation (P-42); the above-limit purchase route in `budget-and-limit-guidance` (D-07 and R-31 now name it; its contract still raises `bss.undecided.purchase-above-outside-buying-limit`, listed for the next register).
- The ten new contract nodes have no context-map row check here; the cartographer draws the rows.
