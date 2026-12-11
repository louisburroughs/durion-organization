---
id: mgmt:review/open-register-5-apply/steward-product-team
status: draft
owner: knowledge-steward (Product Team)
---

# Steward for the Product Team: fifth open register, step 2

Read: the brief in `APPLY.md`, all 30 notes in `apply/`, `FINAL-SET.md` and `ROUND-2-OUTCOME.md` for the graph items. Paths are under `ontologies/product-team/` unless stated. No commit, push or branch switch. `python3 scripts/validate_graphs.py` after the graph edits: 0 errors, 0 warnings (jsonschema not installed, so structure and references only). `validate_tools.py` and `validate_catalog.py` show no Product Team error now.

## Applied

### errors.md (`knowledge-catalog/contracts/errors.md`)

- **Retired (row kept, replacement and "fifth open register, 11 December 2026" given).** For each, grep over `ontologies/` and `.claude/` found no contract table and no tool design `errors` list that cites it; only prose ("no longer raised", open questions) and competency-question answers do.
  - `pt.undecided.satisfaction-gathering-not-agreed` (pt5-056, P-27). No replacement. Comes back if survey law (pt5-089) rules the channel out.
  - `pt.undecided.failed-migration-or-unaccepted-setup` (pt5-021, P-18). Replacement `pt.not-ready.unaccepted-environment-period-not-passed`.
  - `pt.undecided.research-with-non-customers` (pt5-057). Replacement `pt.not-permitted.discovery-research-outside-safeguards`.
- **Added (5, all draft, defined so `validate_tools.py` stops reporting them).**
  - `pt.not-ready.product-material-not-masked` and `pt.declined.product-material-outside-sandbox-copy-conditions` (`sandbox-environment-provisioning`; P-14, P-21, pt5-059).
  - `pt.not-ready.research-material-retention-period-not-passed` and `pt.declined.research-material-under-legal-hold` (`usability-testing`; pt5-061, pt5-064).
  - `pt.not-ready.draft-proposal-masking-not-stated` (`existing-knowledge-inventory`; pt5-060).
  - Meanings are the ones in `pt-product-development.md` and `pt-product-ontology.md`. "What the caller does next" and "Retry" are mine, written from each meaning and from the legal-hold rows already in the file; they are proposals for the owning agents to confirm.
- **Widened.**
  - `pt.not-ready.rule-review-evidence-not-de-identified`: added `support-issue-pattern-capture` (pt5-055).
  - `pt.not-permitted.research-use-beyond-safeguards`: added `usability-testing` (pt5-058).
  - `pt.not-ready.profit-participation-not-calculated`: now also covers a participation not yet final (pt-finance note).
- **Narrowed.** `pt.undecided.bonus-portion-remainder`: a held portion is no longer covered (P-28).

### Graph (`knowledge-graph/graph.yaml`)

- pt5-050 (B): removed the edge `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication`. `requires` `bss:capability/signature-routing` stays.
- pt5-047 (A): added `pt:journey/backup-and-recovery-assurance` `uses` `pt:capability/recovery-exercising`, stage 8.
- pt5-048 (A): stage 9 of `pt:journey/product-retirement` now has roles `["pt:role/retirement-coordinator", "pt:role/team-governance-liaison", "mgmt:role/portfolio-steward"]`.
- pt5-046 (A): stage 1 of `pt:journey/product-transfer` now carries the precondition. The schema README allows only `name`, `roles` and `gap` on a stage, so it is written as a `gap` text that begins "Precondition (pt5-046), not a missing capability".
- pt5-037 (optional, done): the stage 1 gap of `pt:journey/product-purchase-to-payment` now adds that the cap rule is decided (P-03 option A) and its dollar value waits for the first operating budget (P-02, P-05).
- R-01: added `pt:role/membership-coordinator` `relates_to` `bss:capability/team-usage-reporting` (role: gives the team's member count at the end of the reporting period), as `bss-service-management` asked each team's steward to do.
- pt5-033: already done by `pt-product-ontology` (stage 3 gap removed); checked, nothing more.
- No new role nodes: every role the answers need already exists.

### Competency questions (`domain-models/competency-questions.md`)

Grades set from the agents' retest notes, each with a dated note naming the source.
- pt5-016: `pt-ending-02` no to **partly**.
- pt5-012 (`pt-customer-experience` left the lines for the steward; copied as retest notes): `pt-roadmap-01` to **yes**; `pt-catfix-02`, `pt-complaint-01` and `pt-complaint-03` to **yes** (the first two are draft answers); `pt-succession-04` stays partly and `pt-prerelease-01` stays no, each with a note.
- pt5-014: `pt-revision-04` no to **partly** (the funding request route now exists; a deferred or refused need is still not recorded).
- pt5-015: `pt-designsystem-04` no to **yes**; `pt-envsetup-03` no to **partly**. `pt-prodenv-05` and `pt-envsetup-02` stay partly.
- The grades in this list are the steward's reading of those notes, not a new test.

### Other W rows

- pt5-035 (glossary "Persistent deadlock"): done by `pt-management`; checked present.
- pt5-091 (two-boards sweep, prose of `domain-map.md`): five places that described the human team's process now say "the board of directors" (the Consensus decisions & escalation row; the "Where does a matter go" decision row; the open register 3 confirmation row, twice; open question 2 of the domain map). Decision citations are kept.
- pt5-091 grep check: over `ontologies/product-team/` (except `reviews/` and `decisions-steward-survey.md`), `grep` for "to The Board", "to the Board" and "The Board itself" finds no hit. Every remaining "The Board" is a decision citation or an agent-team matter (for example domain map open question 8, a question for the user).
- Stray files: `find` for `*.tmp*`, `*unused*`, `*.bak`, `*.orig` under `ontologies/product-team/` finds none.

## Not applied (with reason)

- **Retire `pt.undecided.team-risk-reporting-cycle-not-defined` (pt5-022).** Still cited by `knowledge-catalog/contracts/team-risk-reporting.md` and `tools/operations/team-risk-reporting.yaml` (`propose-team-risk-report`), and by Management's `enterprise-risk-to-pt-project-management-team-risk-report.md`. `mgmt-risk-compliance` says the condition is met and asks `pt-management` to remove those cites in its Stage 2. Retire the code after that.
- **Retired codes still cited in prose** (not applied to prose, those files are the domain agents'): the three retired above in `customer-onboarding.md`, `customer-environment-and-data-migration.md`, `support-performance-measurement.md` (contract and capability), `customer-discovery-research.md`, `usability-testing.md` (capability open question 5) and competency answers.
- **context-map.md row 247** (Consensus decisions & escalation, "with The Board's answer on the Management Team's referral"): a context-map table row, so not mine. The cartographer should read "the board of directors' answer" (the Management Team's referral goes to the board of directors). My edit was refused by the permission check and was not made.
- **`python3 scripts/generate_agents.py`** after the domain-map prose edit: not run (the permission check refused it). The main session runs it.
- **`generate_capability_maps.py`**: not run; `--check` reports the journey maps stale (Product Team and Business Support) after the graph edits. The main session regenerates them.
- **`documented_by` / `Document` nodes for the new cross-domain contracts** (`sre-to-enterprise-risk-recovery-results`, `product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions`, `sales-customer-contracts-to-contract-support-customer-contract-approval`, `marketing-to-product-roadmap-improvement-launch-review`): no source requires them and the graph holds them only for the first journey's slice. Not added.
- **pt5-049**: option B, no edge. Nothing done.
- **Optional edge** from `pt:capability/support-issue-pattern-capture` to `pt:capability/bundle-indexing-and-competency-testing` (`pt-prerelease-01`): no source decides it.
- **`pt-finance` edits to `domain-models/competency-questions.md`** were already in; only the grade was left, now set.
- **Rows addressed to a `pt-*` agent in other teams' notes** (their Stage 2, not the steward's): `mgmt-risk-compliance` rows to `pt-management` and `pt-product-development` (team-risk-reporting, `record-risk-insight`, recovery-results contract Proposal mark); `bss-data-management-security` rows to `pt-product-ontology`, `pt-customer-experience` and `pt-product-development`; `tech-knowledge-engineering` rows to `pt-product-ontology` (`ontology-bundle-setup`; the note shows it already done); `tech-talent-development` row to `pt-management` (`technical-team-member-selection.yaml`, tech5-043); `mgmt-shared-operations` rows to `pt-management` and `pt-finance` (`consumes` entries); `bss-people-enablement` row to `pt-management` (already done).
- **Errors the Product Team's notes ask others for** (Management and Technical stewards): none to add in Product Team's file beyond those above.

## Still open

1. **Stage 13 gap on `pt:journey/initial-ontology-establishment`** ("what agreement a product's model needs before meaning is approved, or who in the team gives it"): `pt-product-ontology` says steward survey Product Ontology 1 may answer it, but no source names it settled. Left in place.
2. **pt5-055 operation name.** `issue-suspected-catalog-error` is written (the tool check has no verb "report"); `pt-product-ontology`'s files still say `report-suspected-catalog-error`. `pt-product-ontology` should align in Stage 2. The name needs confirming.
3. **pt5-054 operation names** for partner requests (`request-partner-search`, `request-partner-engagement-help` against the `ROUND-2-OUTCOME.md` names): confirm.
4. **Callers named by analogy**: `record-emergency-access-use` (TMLU steward), the two partner requests (Membership coordinator).
5. **The four new Proposal event ids and the sandbox and masking routes** (pt5-030, pt5-058, pt5-059, pt5-060) wait for the receiving teams' agreement.
6. **`pt.not-ready.draft-proposal-masking-not-stated`** is a Proposal from the fifth register apply; Technical's contract keeps `tech.not-ready.product-artifacts-not-masked`.
7. **Figures and law still open**: P-26 minimums, P-27 scale and hours, P-28 lapse limit, P-29 label adoption, P-30 and P-31 criteria, dollar cap (set at the first operating budget), evidence items pt5-081, pt5-083, pt5-084, pt5-089.
8. **Access bundle ids** changed by hand in `tools/access-capabilities.yaml` (`pt-finance`): the main session must run `generate_tools.py` and check all survive; two entries share `pt:access/production-ai-agent-oversight` and `pt:access/go-live-readiness-check` is grouped under the owner (`pt-product-development`, pt5-034).
9. **Personal-data flag reviews** listed in `pt-management.md` (pt5-031) are for `bss-data-management-security`.
10. **Descriptions** for the new permissions (`issue-suspected-catalog-error`, `record-new-use-consent` x3, `hand-over-product-material`, `dispose-research-material`, `record-risk-insight`, `record-emergency-access-use`, `request-partner-search`, `request-partner-engagement-help`) wait for `generate_tools.py` and then the domain agents.
