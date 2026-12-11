---
id: mgmt:review/open-register-5/apply/bss-team-management
status: draft
owner: bss:domain/team-management
---

# Fifth open register, step 1: `bss-team-management`

Sources: `BOARD-ANSWERS.md` (P-17, R-01, R-07, E-05), `FINAL-SET.md` (bss5-052, bss5-057, bss5-058, bss5-059, bss5-062, pt5-042, pt5-044, pt5-066, mgmt5-006, mgmt5-007, mgmt5-035, tech5-035, X2, X10, X23, X24), `ROUND-2-OUTCOME.md` section 5, `README.md` W rows (bss5-012, bss5-018, bss5-022, bss5-092, mgmt5-071). Paths below are under `ontologies/business-support/` unless stated.

## Changed

| File | Change | Source |
| --- | --- | --- |
| Two-boards sweep: `capabilities/`, `specifications/`, `contracts/` for consensus-decision-making, escalation-to-management-team, member-selection (contract), profit-share-allocation; `tools/operations/consensus-decision-making.yaml`, `escalation-to-management-team.yaml`; `contracts/consensus-decisions-escalation-to-governance-escalated-matters.md`, `...-own-hiring-decisions-escalated.md` | Human-team steps "to The Board" now read "to the board of directors"; "The Board's answer" (the Management Team's referral) now "the board's answer". Decision citations ("The Board, E-0 to E-3 …", "confirmed by The Board", "The Board's P-09") kept. Spec scenario titles changed with the contract text that quotes them | bss5-092 |
| `tools/permissions.yaml`, `tools/access-capabilities.yaml` | 8 permission descriptions and 5 bundle labels and descriptions written, `described: true` (member-selection, responsibility-allocation, team-risk-reporting, tmlu-negotiation, tmlu-record-keeping). `record-escalation-outcome` description: "direction" → "input" (a `described: true` description, so edited in place; the generator keeps it) | bss5-012, bss5-018, K-03 |
| `contracts/consensus-decisions-escalation-to-governance-escalated-matters.md` | Required rows name `management-decision-returned`, `board-answer-returned`, `escalation-stalled`; open question 1 settled (events), open question 4 settled (one contract per team, tech5-035 B) | pt5-042, mgmt5-006, tech5-037, tech5-035 |
| `contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md` | Same events named; open question 1's event part settled | pt5-042, mgmt5-006 |
| `contracts/escalation-to-management-team.md`, `capabilities/escalation-to-management-team.md` | Stall and board's-answer inputs name their events; emergency referral output names the new contract and event; open questions 1 and 2 updated; new rule bullet: an unfulfilled TMLU commitment takes the same route (option A, four points) | pt5-042, mgmt5-006, bss5-022, bss5-057 |
| `tools/operations/escalation-to-management-team.yaml` | `record-escalation-outcome`: new conditional input (stall notice), event notes on its inputs, open_note; `hand-over-emergency-referral` open_note; events: emits `bss:event/escalation-to-management-team/emergency-referred` (Proposal), consumes the three Management events on both escalation contracts (6 entries); open questions 1 and 3 rewritten | pt5-042, mgmt5-006, bss5-022 |
| **New** `contracts/consensus-decisions-escalation-to-enterprise-risk-emergency-referral.md` | Cross-domain contract for the row "Consensus decisions & escalation \| Referral of a possible emergency, to Enterprise risk" | bss5-022 |
| **New** `contracts/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md` | Cross-domain contract for the C50 hand-over of a selected Technical member, same form and event ids as the Technical Team's contracts for the Product and Management Teams | bss5-022, C50 |
| `tools/operations/responsibility-allocation.yaml`, `contracts/responsibility-allocation.md` | New operation `bss:operation/responsibility-allocation/record-emergency-access-use` (Proposal; caller `bss:role/bss-tmlu-record-keeper`, by analogy with R-06), consumes `mgmt:event/break-glass-access-custody/emergency-access-used`; input row, open_note, open question 9 and yaml open question updated | mgmt5-008, mgmt5-071 |
| `contracts/team-risk-reporting.md`, `capabilities/team-risk-reporting.md`, `tools/operations/team-risk-reporting.yaml` | Guarantee 7 and the entry: the P-32 heading "security and vendor dependencies" carries only a summary line pointing to the Security policy & risk record, not a rated P-22 entry; parked C19 closed; `receive-risk-insight` renamed `record-risk-insight` in prose (X24); drafting operation's `when_not_to_use` | bss5-058, X2, X24 |
| `contracts/profit-share-allocation.md`, `capabilities/profit-share-allocation.md`, `specifications/profit-share-allocation.feature`, `tools/operations/profit-share-allocation.yaml` | P-12 (company-wide distributable profit, yearly after close and audit), P-08 (joiner or leaver paid pro rata by calendar days; open question 4 settled), P-28 A (held portion carried into the next allocation); the calculated share arrives on the new internal row; consumes entry for `profit-participation-issued` on `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation` (named by `bss-financial-advisory`), on `propose-allocation`; `bss.undecided.own-profit-share-on-membership-change` removed from the operation and the contract | bss5-052, P-08, P-12, P-28 |
| `contracts/tmlu-record-keeping.md`, `capabilities/tmlu-record-keeping.md`, `policies/business-support-team-keeps-its-own-tmlu-records.md`, `tools/operations/tmlu-record-keeping.yaml` | P-17 A: a revision starts the P-20 period for the version it replaces, never for versions already replaced; open questions closed | P-17 (bss5-066) |
| `capabilities/consensus-decision-making.md` | Open question 9 (how the consensus steward is held) settled | R-07 (bss5-074) |

## Graph changes needed (exact ids)

- None new from my items. Role ids used all exist (`bss:role/bss-consensus-steward`, `bss:role/bss-tmlu-record-keeper`, `bss:role/bss-membership-coordinator`, `bss:role/bss-work-coordinator`).
- bss5-062 (steward): `bss:capability/profit-participation-calculation` `relates_to` `mgmt:subdomain/team-budget` (props.role "destination of the Management Team's own share"); `bss:capability/team-risk-reporting` `relates_to` `mgmt:capability/risk-insight-sharing`.
- Optional, for the steward: `documented_by` edges from `bss:subdomain/consensus-decisions-escalation` and `bss:subdomain/membership-hiring` to the two new contracts, if the team's practice adds them for its own contracts.

## Error codes needed

- **Retire:** `bss.undecided.own-profit-share-on-membership-change` (P-08 settles a joiner or leaver; replacement none). No contract or tool design of mine cites it now; `competency-questions.md` still does (flag for retest).
- **Narrow meaning:** `bss.undecided.own-emergency-referral-route`: the link now has a contract; the code stays only for "what makes an issue one that cannot wait for consensus". Suggested meaning: "An emergency referral is to leave Consensus decisions & escalation, and no rule says what makes an issue one that cannot wait for consensus."
- No code to add.

## Context-map links implied

- Business Support (Team budget & profit-share allocation) ← Business Support (Product economics & profit participation): "Business Support's own share of company-wide distributable profit, issued once confirmed against the books (P-12)", internal (bss5-052; cartographer, from `bss-financial-advisory`'s note).
- Business Support (Membership & hiring) ⇄ Technical (Advancement & transfer pathways): widen the row to two-way with the hand-over for a selected member who consents (C50). Both maps.
- Business Support (Consensus decisions & escalation) → Management (Enterprise risk): "Referral of a possible emergency" already drawn in both maps; no change, now realized by a contract.

## Other domains' files

| Agent | File | Change |
| --- | --- | --- |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml` | Emit `management-decision-returned`, `board-answer-returned`, `escalation-stalled` with counterpart `bss:subdomain/consensus-decisions-escalation` on `bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters` and `...-own-hiring-decisions-escalated` (mirrors my 6 consumes entries) |
| `mgmt-risk-compliance` | `ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml` | Consume `bss:event/escalation-to-management-team/emergency-referred` on `record-emergency-declaration`, contract `bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral`, counterpart `bss:subdomain/consensus-decisions-escalation` |
| `tech-talent-development` | `ontologies/technical/tools/operations/member-transfer-handover.yaml` | Emit `hand-over-made-to-receiving-team` and `member-declined-move` on `bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`, counterpart `bss:subdomain/membership-hiring` |
| `mgmt-shared-operations` | `ontologies/management/knowledge-catalog/contracts/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md` | Open question 1 and the "Event back" paragraph: the consuming operation `bss:operation/responsibility-allocation/record-emergency-access-use` is now written |
| `steward-business-support` | `knowledge-catalog/glossary.md` | Glossary term with "direction" for a hiring decision (bss5-018), and "Emergency referral" if it is to be a Business Support term |

## W rows done and not done

- bss5-012: done for my capabilities (8 permissions, 5 bundles). The new `record-emergency-access-use` permission is not yet generated: describe it after `generate_tools.py`.
- bss5-018: done for the permission description; the glossary term is the steward's.
- bss5-022: done: emergency-referral contract and event; C50 hand-over contract; the escalation outcome events (named by Management in pt5-042) consumed. Risk insight back (bss4-061) was already in place (`record-risk-insight` consumes `risk-insight-issued`); nothing to add.
- mgmt5-071: done: the request event was already named (`bss:event/responsibility-allocation/emergency-access-requested`); the receiving operation for the use back is written.
- bss5-092 (two-boards sweep): done in my files. A grep for "The Board" outside decision citations finds none in my capabilities' files.
- bss5-001, bss5-004, bss5-008, bss5-010: nothing to do (settled; `screening-requested` and `training-requested` already emitted).

## Open points

1. The consuming Business Support operations for the C50 hand-over events are not named by any source (new contract, open question 1).
2. Whether the emergency declaration comes back to the Business Support Team on its row (one-way as drawn), and what makes an issue one that "cannot wait for consensus".
3. tech5-035 B asks for the same content items worded alike in every team's escalated-matters contract; bss5-010 says P-35's six items apply to Product Teams only. Which items the Business Support contract must carry is not settled here.
4. R-01: the Business Support membership coordinator gives the member count (number only). No operation in my files gives it; `bss-service-management` holds the consuming side. Whether `bss-team-management` needs an operation is not named by a source.
5. E-05 (bss5-076), the legal question for the research librarian, stated: *Under US federal law, and Canadian federal law for comparison, what limits apply when an employer's team records an employee's capacity, availability and the names of the responsibilities the employee holds, and passes them to an internal work-matching function, without the content of the employee's commitments? In particular, where availability reflects leave or a health condition, which federal confidentiality rules for such information apply, and does Canada's federal private-sector privacy law (PIPEDA) apply to such internal records?* States not checked (E-03).
6. bss5-091 (state and provincial retention law for the TMLU record) stays parked (E-03).
7. P-28: the time limit after which a held profit-share portion lapses is not set.
8. Done early, from `bss-financial-advisory`'s Other-domains rows: the `consumes` entry and the P-12, P-08, P-28 citations in profit-share-allocation. Stage 2 has nothing else addressed to me so far.

## Stage 2

**Rows applied**

- `bss-service-management` (bss5-024): `tools/operations/budget-to-actuals-tracking.yaml`: `events` entry consuming `bss:event/team-usage-reporting/usage-report` on `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports`, counterpart `bss:subdomain/service-usage-demand-reporting`, operation `record-budget-comparison`, `personal_data: false` (applied). The first open question now says it is about the spend report only.
- `bss-financial-advisory` (bss5-052, P-08, P-12, P-28): `profit-share-allocation.yaml` consumes entry, and the P-12, P-08, P-28 citations in the capability entry and contract (applied in step 1; checked).
- `mgmt-strategy-governance`: the three Management events consumed on `record-escalation-outcome` for both escalation contracts (applied in step 1; checked, 6 entries).

**Rows not applied**

- `bss-service-management` (bss4-056, R-01): the member count from Membership & hiring to Service usage & demand reporting (not applied: no source names the operation or the event).

**Still needed from others**

- `bss-service-management`: the contract `service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports.md`, open question 2 ("no consuming operation ... is written") can now be closed; it is that agent's file.
- Steward: nothing new. Step 1's error-code and graph points stand.
- Checks: `validate_tools.py` reports 2 errors, neither in my files (`quote-comparison.yaml`, Procurement Advisory; `break-glass-access-custody.yaml`, Management); `validate_catalog.py` 0 errors.
