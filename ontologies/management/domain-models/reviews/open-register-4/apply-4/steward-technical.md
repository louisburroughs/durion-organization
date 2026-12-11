---
id: mgmt:review/open-register-4/apply-4/steward-technical
status: draft
owner: knowledge-steward (Technical Team)
date: 2026-12-11
---

# Apply 4, step 2: steward for the Technical Team

Only files under `ontologies/technical/` were edited. Nothing was committed. After the edits: `validate_graphs.py` 0 errors; `validate_catalog.py` 0 errors; `generate_tools.py --check` up to date; `validate_tools.py` has 10 errors, 5 of them Technical (listed under Still open); `generate_catalog_index.py --check` and `generate_agents.py --check` report stale files that are not Technical's (Business Support `index.md`, `.claude/agents/pt-go-to-market.md`).

## Applied

**errors.md** (`knowledge-catalog/contracts/errors.md`; a paragraph for this apply sits above the table)
- Added 11 codes. Six are decided or agreed in the domain notes: `tech.withdrawn.member-declined-move`, `tech.not-ready.hand-over-content-not-agreed-by-member`, `tech.declined.readiness-review-asker-not-entitled`, `tech.not-found.api-contract-tooling-version-not-found`, `tech.not-ready.product-artifacts-not-masked`, `tech.not-found.facilitation-request-not-recorded`. Five are marked "Proposed in the fourth open register apply": `tech.not-permitted.feedback-summary-names-member`, `tech.declined.member-feedback-under-legal-hold`, `tech.not-ready.member-feedback-retention-period-not-passed`, `tech.declined.decline-record-under-legal-hold`, `tech.not-ready.decline-record-retention-period-not-passed` (the last two rest on P-29 and P-74, which still need evidence).
- Retired 14 (row kept, status `retired`, replacement and "fourth open register, 11 December 2026" given). Each was checked with grep: no contract table and no tool design `errors` list in any team cites it; the remaining citations are "no longer raised" prose, competency questions and review notes. Codes: `generator-fault-security-referral`, `catalog-refresh-stale-input-handling-not-defined`, `ambiguity-detection-check-not-defined`, `method-tooling-selection-not-defined`, `observability-tooling-split`, `mandatory-change-tooling-route`, `release-practice-checks-before-acceptance`, `research-agreement-terms-not-defined`, `member-does-not-agree-to-hand-over`, `readiness-review-conduct-not-defined`, `mentor-sufficiency-not-defined`, `allocation-hand-over-to-payroll-not-defined`, `team-risk-not-defined`, `team-risk-reporting-point-not-defined` (all `tech.undecided.*`).
- Widened or narrowed 13: reference-architecture-not-found, catalog-pattern-not-found, billing-integration-data-handling (narrowed, P-19), trial-awaits-licence-clearance (Contract counsel only), vulnerability-handling-sits-in-security-operations (new raised-by), sandbox-upkeep-limits-not-set (narrowed, P-23), sandbox-record-retention-period (narrowed, P-24), upkeep-outside-unattended-limits (10% cap), data-not-allowed-in-sandbox (P-21, C-05), mentor-capacity-facts-not-noted (P-30 to P-32), model-fault-raised-by-non-governing-team, outside-shared-model-fault-notification, shared-model-warning-recipient-not-defined.
- The mirror cell of `tech.undecided.profit-share-coverage-on-membership-change` now cites P-08 instead of relying on the Product Team code.

**Graph** (`knowledge-graph/graph.yaml`)
- R-07: `tech:role/agent-tooling-engineer` added to stage 1 of `tech:journey/domain-agent-tooling-release`; the `relates_to` role text to `agent-tooling-from-methods` widened.
- tech4-050 (R-49): `business-decision-traceability` `mode_secondary: [deterministic, human-only]`, reason extended, `mode` unchanged.
- tech4-056: two `uses` edges (stage 3) from `delivery-tooling-fault-response` to `contract-compatibility-checking` and `openapi-specification-generation`.
- tech4-038: `hands_to` of that journey now says Security operations & incident response, for vulnerability tracking.
- tech4-057: `agent-action-observability` `relates_to` `bss:subdomain/security-operations-incident-response`.
- R-03: `mgmt:role/management-membership-steward` `relates_to` `member-transfer-handover`.
- R-10, R-11, P-14: `research-partnership` stage 3 gains `tech:role/technology-researcher`, and its gap on research agreement terms is cleared (stage 2 already had the CTO). 
- R-12: `unresolved-issue-escalation` stage 3 gains `mgmt:role/management-consensus-facilitator`; gap reworded.
- Optional edges applied (all rest on decided rows): mgmt4-055 `recommendation-and-adoption-register` to `mgmt:subdomain/workplace-technology-support`; tech4-073 link 2 `build-or-buy-evaluation` to `technology-portability-migration-methods`; tech4-058 `standards-check-definition` to `reliability-observability-practices`.
- Ten `Document` nodes with `documented_by` edges (`tech:contract/<slug>`): the eight new cross-domain contracts named in the notes (hand-over to Membership & hiring, late tooling notice, escalated matters, generator fault to Security operations, original TMLU, bonus allocations, research agreement, research partnership agreement) plus two older ones that had none (`membership-hiring-to-talent-acquisition-declined-placement` and the `placed-person-admission` capability contract).
- tech4-037: duplicate-edge check run. Two duplicates (agent-tooling-engineer to practical-experimentation; observability-tooling-engineer to observability-pattern-design) were merged into one edge each, with both role texts.

**Tools**
- tech4-017: all 19 TODO permission descriptions now use their operation's `purpose`; all TODO access capabilities are described with labels built from those purposes. `generate_tools.py` reruns clean, 0 TODO left.
- The duplicate `tech:access/learning-effectiveness-review` ids: `generate_tools.py` was not the cause of a one-off; it creates a new bundle with the same id whenever a described bundle leaves permissions uncovered, and its `existing()` then keeps only one of the two. Fixed by giving the new bundles distinct ids: `learning-effectiveness-review-feedback-records`, `placed-person-admission-decline-records`, `product-team-innovation-intake-origin-team-exchange`, `research-partnership-agreements`. No file under `scripts/` was touched (outside my scope): the generator will do the same again whenever a described bundle leaves a permission uncovered.
- tech4-030: `record-escalation-outcome` and `escalation-to-management` permission descriptions now say "a decision, or input on a hiring decision".
- `tools/operations/shared-model-fault-notification.yaml`: the "until then" note dropped (row from `pt-product-ontology`).

**Other rows to Technical files**
- `capabilities/profit-share-allocation.md` open question 5: cites P-08 (row from `pt-finance`).
- Glossary: Escalation (tech4-041) reworded; Research partnership (mgmt4-052) stale sentence replaced.
- `domain-models/domain-map.md` lines 149 and 150 (tech4-032): replaced by the answers P-73, P-74, P-29 and tech4-068, with C51 parked beside tech4-069 and tech4-070. `generate_agents.py --check` shows no change from this.

## Not applied, with the reason

- **I overwrote and then rebuilt three access capabilities.** My first edit gave a described bundle the same id as an existing described one, and the next `generate_tools.py` run dropped the original text. The research-partnership one was restored word for word from an older copy found in the session scratch area. The two others (`tech:access/placed-person-admission`, `tech:access/product-team-innovation-intake`) were rebuilt from their permissions' descriptions, so their labels and descriptions are new wording. A domain agent (`tech-team-management`, `tech-experimentation-innovation`) should compare them with the earlier text.
- `tech.undecided.migration-method-route-not-agreed`: not retired. The notes say to retire it once the three tech4-073 rows are drawn; the context-map rows (line 190 and 284 areas) did not yet show them when I checked. Retire after the cartographer finishes (prose citations only; no table or `errors` list cites it).
- Not retired: `registered-model-versioning-not-defined` (until Standards approves), `capacity-usage-metrics-tooling-split` (tech4-061 does not name it, and `capacity-planning-practice` still lists it in its `errors`), `pipeline-automation-failure-effect-not-defined` (still open).
- Product Team codes `pt.undecided.shared-component-inventory...`, `capacity-cost-tracking-source-undefined`, `rule-review-*`, `bonus-coverage-on-membership-change`: the Product Team steward's.
- Graph description of `observability-pattern-adoption` and `shared-model-fault-notification`: no source gives the wording.
- Gap in `mentor-capacity` (P-30 to P-32): that journey has no such gap text, nothing to clear. Mode gaps on migration journeys (tech4-073): the exact stage was not found with a gap that names the route; nothing cleared.
- Operation renames for the verb check (see below): a design choice for the domain agents.
- tech4-018 (retest competency questions) and the flag on competency questions that cite the 14 retired codes: not done (domain agents' retest; the steward cannot judge answers). Lines still citing retired codes include `competency-questions.md` lines 106, 272, 2577 and others.
- tech4-025, tech4-026, tech4-027: Standards proposals; no file is named for them.
- tech4-053/054: the template comment and `validate_tools.py` rule are not in `ontologies/technical/`.
- Other domains' files named in the notes (Business Support `vulnerability-tracking.yaml`, Management `mandatory-cross-team-change-coordination.yaml` and others, Product Team `technical-team-member-selection.yaml`, `shared-model-registration.yaml`): other stewards'.

## Still open

- `validate_tools.py` errors in Technical: operation verbs `close-facilitation-request` (escalation-to-management), `write-feedback-summary` and `delete-raw-feedback` (learning-effectiveness-review), `receive-risk-insight` (team-risk-reporting, also "an AI-led, human-approved command needs approval before effect"). The allowed verbs are approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw. Renaming changes operation and permission ids, so the owning agents (`tech-team-management`, `tech-talent-development`) decide. The Business Support and Management copies of `receive-risk-insight` fail too; so do others in those teams (5 errors there).
- 8 Technical tool warnings: events no tool design consumes or emits (matter-escalated, hand-over-made-to-receiving-team, bonus-allocations-agreed, partnership-agreement-requested, research-agreement-requested, research-partnership-decided, tmlu-original-handed-over, members-available-for-forming-or-rebuilding). They need the other sides' `consumes` entries.
- Placed person admission: `placed-person-admission.yaml` still says no cross-domain contract carries the decline, though the contract exists (open point 11 of `tech-team-management`).
- Competency question retests and flags; evidence for P-27, P-28, P-29, P-74 (needs `research-librarian`); the masking method (Data Management & Security); the sandbox line amount; P-12 and P-35 for the Technical Team; whether the escalated-matters contract is one for three teams.
- Possible cross-team conflict (from `tech-ai-agent-engineering`): P-16 against AI & Agent Engineering 7 on who holds a shared model contract at first use.
