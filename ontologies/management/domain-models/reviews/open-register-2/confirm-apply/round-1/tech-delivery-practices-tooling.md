---
id: mgmt:review/open-register-2-confirm-round-1-tech-delivery-practices-tooling
status: draft
owner: tech-delivery-practices-tooling
---

# Round 1: tech-delivery-practices-tooling (10 December 2026)

Answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name this agent (Q-006, Q-085), plus Q-014, Q-047, Q-126 and Q-130 where they cover codes of Delivery Practices & Tooling (CI/CD practices & pipeline tooling; Reliability & observability practices; API documentation & contract tooling). Recorded decisions checked: Technical, Business Support and Product Team `decisions-steward-survey.md`, `../../CONFIRMATIONS.md`, `../../../open-register/FINAL-SET.md`. Every Proposal below is this agent's, not a decision.

## Q-006: point 15(e), `pt.undecided.ci-rejection-of-stale-documentation`

**Answer (Proposal).** Retire it with no replacement, as `pt-product-ontology` recommends, and retire `tech.undecided.documentation-check-rejection-effect-not-defined` with it.

- Basis: Confirmation 15 (B) retires the Product Team code (`../../CONFIRMATIONS.md` row 15); Product Ontology 8 and 10 (Product Team `decisions-steward-survey.md`) make stale documentation a finding, with `pt.declined.blocking-check-failed` where an approved standard or a check the team adopted makes it blocking; Knowledge Engineering 2 (Technical `decisions-steward-survey.md` line 96) gives the same reading for ontology checks. Applied to the Documentation and permissions checks: a rejection is a finding the Product Team weighs; the team sets whether it blocks its own pipeline; it is a non-conformance only where an approved standard requires the check. The Technical Team approves or blocks nothing (contract guarantee 5 already says so).
- Edits this implies (for the apply, in this domain's files):
  - `ontologies/technical/knowledge-catalog/capabilities/documentation-and-permissions-checks.md`, open question 2: mark *Closed* and reword to: "A rejecting check is a finding the Product Team weighs in its release decision; the team sets whether it blocks its own pipeline; it is a non-conformance only where an approved standard requires the check (Knowledge Engineering 2, Product Ontology 8 and 10). Where it blocks, the Product Team raises `pt.declined.blocking-check-failed`." The `pt.undecided.ci-rejection-of-stale-documentation` mention is removed.
  - `ontologies/technical/knowledge-catalog/contracts/documentation-and-permissions-checks.md`, error table line 88: remove the `tech.undecided.documentation-check-rejection-effect-not-defined` row.
  - `ontologies/technical/tools/operations/documentation-and-permissions-checks.yaml`, line 195: remove the code from `errors`; the open question on a rejection's effect is reworded as settled.
  - Technical `errors.md`: mark `tech.undecided.documentation-check-rejection-effect-not-defined` retired (steward).
- What would change my mind: a recorded decision that Technical checks stop a team's pipeline by default (it would contradict guarantee 5 and the "demonstrates rather than polices" scope).

## Q-085: row Reliability & observability practices to Security operations & incident response

**Already settled:** tech-076 (Technical `decisions-steward-survey.md` line 231): the row carries the security-event format as a published constraint from Business Support (content owned by Security policy & risk and Security operations) and a practice naming where a security cause passes to Security operations; Technical tooling forwards no security events at run time, each holder's own observability forwards them (Data Management & Security 1, Business Support `decisions-steward-survey.md` line 41); triage stays in Security operations & incident response.

The row is drawn on both sides: Technical `context-map.md` line 245 (Into the Technical Team) and Business Support `context-map.md` line 310 (Out to the team). The `stage3-context-maps.md` line 70 entry ("not drawn, not decided") is out of date. No outward row from Reliability & observability practices is wanted: an outward run-time row would contradict tech-076. Nothing needed from `bss-data-management-security` beyond what tech-076 already records.

Knock-on (see Q-126): this also answers `tech.undecided.agent-activity-route-to-security-monitoring`, which my step 2 notes kept open on the belief that no row existed.

## Q-126: Technical codes kept open (this domain's only)

| Code | Answer |
| --- | --- |
| `tech.undecided.agent-activity-route-to-security-monitoring` | **Answer:** retire. Agent activity reaches Security monitoring through each holder's own observability, not over a Technical row (tech-076; Data Management & Security 1; Delivery Practices & Tooling 7). Remove it from `contracts/agent-action-observability.md` and `tools/operations/agent-action-observability.yaml`; state in the contract that the tooling can export in the published security-event format and forwards nothing at run time. This reverses my step 2 rejection, which missed tech-076. |
| `tech.undecided.documentation-check-rejection-effect-not-defined` | **Answer (Proposal):** retire with Q-006 (above). |
| `tech.undecided.compatibility-failure-effect-not-defined` | **Answer (Proposal):** retire on the same reading as Q-006: a failed compatibility check is a finding the team weighs and the team sets whether it blocks its own pipeline (Knowledge Engineering 2 by analogy; tech2-032 keeps results inside the team). Remove it from `contracts/contract-compatibility-checking.md` and its tool design. Needs agreement from `pt-product-development` (DevOps takes the check into its pipeline). |
| `tech.undecided.api-contract-tooling-route-to-teams` | **Answer (Proposal):** extend tech2-032 to `openapi-specification-generation` and `permissions-file-tooling`: their releases reach Product Teams only on the row "pipeline tooling, CI checks" (CI/CD practices & pipeline tooling to `pt:subdomain/devops`); no row is drawn from API documentation & contract tooling to a Product Team. Then remove the code from those two contracts and tool designs and retire it. Needs agreement from `pt-product-development`; the cartographer confirms the existing row's label covers them. |
| `tech.undecided.mandatory-change-tooling-route` | **Answer:** keep, narrowed to the inward half: by which row a declared mandatory change (or its migration method) reaches CI/CD practices & pipeline tooling. The outward half is settled (Delivery Practices & Tooling 4 and 6; tech-078 for late tooling). Needs from `mgmt-shared-operations` and the cartographer: whether the Shared services management row of Team Management 14 / tech-078 carries the declared change into this subdomain. |
| `tech.undecided.release-practice-route-to-devops` | **Answer (Proposal):** keep until the row label is agreed; Proposal: widen the label of "pipeline tooling, CI checks" to "pipeline tooling, CI checks and release practice" (as Delivery Practices & Tooling 1 widened the SRE row for reliability practice), then retire. tech-075 settles only the lesson's return into `release-and-roll-back-practice`. Needs agreement from `pt-product-development` and the cartographer. |
| `tech.undecided.approved-backup-requirements-route-to-practice` | **Answer:** tech2-030 settles the flow: the approved requirements in force come from `mgmt:subdomain/standards` into `propose-backup-recovery-requirements` (Reliability & observability practices) for a revision. Retire once the cartographer confirms a row Standards to Reliability & observability practices exists or draws it; if none can be drawn, keep. Needs agreement from `mgmt-shared-operations`. |

The other Technical codes in Q-126 (`tracked-status-found-wrong-at-review`, `trial-licence-terms-not-defined`, `agent-tooling-notice-without-corrected-version` and the remaining doubtful list): **Stand aside**, not this domain's.

## Q-014, Q-047, Q-130

**Stand aside.** None covers a code of Delivery Practices & Tooling.

## Open points

- `stage3-context-maps.md` line 70 should be corrected to "drawn (tech-076)" in the apply; steward.
- `competency-questions.md` (Technical) entries citing any code retired above need the retest flag (mgmt-099 rule); steward.
