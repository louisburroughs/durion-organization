---
id: mgmt:review/open-register-3-apply-3/bss-data-management-security
status: draft
owner: Business Support Team
---

# Third open register, apply step 1: bss-data-management-security

Carried through for the Data Management & Security domain only (Business Support). Sources: `FINAL-SET.md`, `BOARD-ANSWERS.md`, `REVISIT.md`. No graph, errors.md, context-map or generated file was edited. The scripts were not run from this agent (no shell); the steward should run `generate_catalog_index.py` (a new contract was added) and the eight checks.

## Changed

All paths under `ontologies/business-support/`.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/security-policy-risk-to-purchasing-outside-services-vendor-check.md` | **New** cross-domain contract on the drawn two-way row Security policy & risk ⇄ Purchasing & outside services: the signed-off result as the event `bss:event/vendor-security-requirements/vendor-assessment-result-approved`, a conditional input of `request-contract`, never a precondition | bss3-024, R-11, P-13 |
| `knowledge-catalog/contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md` | The same event added read-only to Exposed; open question 1 settled; open question 2 and the handover-code row narrowed | bss3-024 |
| `knowledge-catalog/contracts/vendor-security-requirements.md` | Output row names the event and both contracts and the recruiting-partner hand-back (passed / not passed / not yet done); guarantees 13 (P-13 light check and re-check triggers) and 14 (R-11 sign-off); Related capabilities: two redrawn edges (bss3-021); open questions 2 and 10 updated; Links | bss3-021, bss3-024, bss3-025, P-13, R-11 |
| `knowledge-catalog/capabilities/vendor-security-requirements.md` | R-11 in Roles; P-13 and the one-event rule in Exceptions; open question 6 answered | R-11, P-13, bss3-024, bss3-025 |
| `tools/operations/vendor-security-requirements.yaml` | Two `emits` entries for `vendor-assessment-result-approved` (to `pt:subdomain/purchasing-outside-services` and `bss:subdomain/vendor-management`); guarantee numbers 13 and 14 added; notes and open questions updated | bss3-024, R-11, P-13 |
| `knowledge-catalog/contracts/vulnerability-tracking.md` | Input row: P-14 tests for "security-relevant", tech3-039 event named, tech3-035 no-personal-data note; guarantee 11 cites P-14; open question 3 records the tech3-039 event and tech3-035 condition | P-14, tech3-035, tech3-039 |
| `tools/operations/vulnerability-tracking.yaml` | Notes on `record-advisory` inputs: tech3-039 event, P-14 tests, tech3-035 condition. **No `consumes` entry added**: the cross-domain contract for the tech3-039 event does not exist yet and `validate_tools.py` fails on a missing contract | P-14, tech3-035, tech3-039 |
| `knowledge-catalog/capabilities/legal-hold-handling.md` | Open question 2 corrected (the row to Workplace technology & support is drawn); R-29 and R-27 in Roles; new open question 12 (R-27 against the recorded rules) | bss3-016, R-27, R-29 |
| `knowledge-catalog/contracts/legal-hold-handling.md` | Stale "no row" text corrected (Inputs, Related capabilities); open question 10 records R-27 and R-29 | bss3-016, R-27, R-29 |
| `tools/operations/legal-hold-handling.yaml` | `check-legal-hold` input note: row drawn; R-29 | bss3-016, R-29 |
| `knowledge-catalog/capabilities/out-of-hours-security-response.md`, `contracts/out-of-hours-security-response.md`, `tools/operations/out-of-hours-security-response.yaml` | The rotation is held by the Security incident responder, in turn; the Access administrator contributes | R-08 |
| `knowledge-catalog/capabilities/access-revocation.md`, `contracts/access-revocation.md` | "Promptly" set: by the departure's effect; one working day on a role change; one hour on a risk or an involuntary departure | P-10 |
| `knowledge-catalog/capabilities/access-provisioning.md`, `contracts/access-provisioning.md` (guarantee 6), `tools/operations/access-provisioning.yaml` (note only) | R-16 recorded: the owning function's role approves payroll, finance or billing access; the Access administrator checks against policy; new open question 10 (R-16 against mgmt-081). The approver in the tool design is unchanged (no role id) | R-16, A3 |
| `knowledge-catalog/capabilities/privileged-access-register.md` | R-32 recorded (who requests, authorises and carries out a break-glass use), with the reading that it names who acts and does not move where the access is held | R-32 |
| `knowledge-catalog/capabilities/retention-schedule-management.md` | New Exceptions block "Periods The Board set" (P-04, P-12, P-18 with the bss3-027 start, P-29, P-43 with mgmt3-059, P-44, P-52, P-71, P-72, P-74; pt3-047 unaccepted environment left unset); open question 2 reworded; new open question 12 (P-12 against P-52) | P-items listed, bss3-027, mgmt3-059, pt3-047 |
| `knowledge-catalog/capabilities/records-disposal.md` | P-53 disposal method and evidence record for product records | P-53 |
| `knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md` | Points 9 to 11 (P-67 evidence de-identified first; P-15 no group under 5; P-78 / A6 sandbox data); open questions 5 (billing row, payment card data note) and 6 (P-78 against A6) | P-15, P-67, P-78, A6, pt3-048 |
| `knowledge-catalog/contracts/privacy-requirements-publication.md` | Output row: the requirements reach Marketing methods & training on the widened row by the same event, no separate message | bss3-041 |
| `knowledge-catalog/contracts/security-operations-incident-response-to-sre-incident-handling.md` | Permitted interactions: the team's first containment step; open question 2 settled with the A5 (a) wording | A5 / R3-2 |
| `knowledge-catalog/contracts/security-incident-response.md` | New guarantee 11 (A5 (a)) | A5 / R3-2 |
| `knowledge-catalog/capabilities/data-loss-recovery-support.md`, `contracts/data-loss-recovery-support.md` | A security cause moves the case; a first report already sent stands | pt3-047 `data-loss-security-cause-handling` |
| `knowledge-catalog/specifications/policy-non-conformance-handling.feature`, `capabilities/` and `contracts/policy-non-conformance-handling.md`, `tools/operations/policy-non-conformance-handling.yaml` | Escalation of an unfollowed path: consensus facilitation, then the team's Consensus facilitator sends it to the **Management Team for a decision that binds the team** (was "then Governance") | E-0 to E-3 |

Not changed, because the item is recorded consent only or sits in another domain: bss3-022 (the five kept codes' meanings already say the check is signed off in Security policy & risk, so this domain's condition is met), mgmt3-038 (consent, steward records it), pt3-024, pt3-039, pt3-043.13, pt3-046 codes 51 and 52, pt3-047 `customer-access-closure-scope` and `test-data-from-customer-or-production`, tech3-025, tech3-028, tech3-032.

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`):

1. **bss3-021.** Remove `bss:capability/vendor-security-requirements-guidance` `precedes` `bss:capability/vendor-selection-guidance` and `bss:capability/vendor-security-requirements-guidance` `parallel_with` `bss:capability/data-protection-impact-checks`. Add `bss:capability/vendor-security-requirements` `precedes` `bss:capability/vendor-selection-guidance` (note "The check before the vendor choice; not requires") and `bss:capability/vendor-security-requirements` `parallel_with` `bss:capability/data-protection-impact-checks` (basis journey-map `bss:journey/recruiting-partner-engagement`, same stage 3).
2. **R-08.** Add `bss:role/access-administrator` `relates_to` `bss:capability/out-of-hours-security-response`, `props.role` "contributes to the out-of-hours on-call rotation (R-08)". Owner stays `bss:role/security-incident-responder`.
3. **R-11.** The Privacy officer's `relates_to` on `bss:capability/vendor-security-requirements` exists; widen its `props.role` to add "contributes to the sign-off where personal data is involved (R-11)". Owner stays `bss:role/security-risk-architect`.
4. **bss3-024.** New `Document` node `bss:contract/security-policy-risk-to-purchasing-outside-services-vendor-check`, with `documented_by` edges from `bss:subdomain/security-policy-risk` and `pt:subdomain/purchasing-outside-services` (cross-team edge: Product Team steward to agree where it is recorded).
5. **R-32.** No new node. If the Management steward adds role edges to `mgmt:capability/break-glass-access-custody`, `bss:role/access-administrator` is the role that carries out (cross-team).

Technical graph: **tech3-028.** Add `tech:capability/monitoring-tooling-provision` `relates_to` `bss:subdomain/security-operations-incident-response`, `props.role` "destination of a security-relevant finding about recommended observability or monitoring tooling, once, for vulnerability tracking" (basis Q-085). **tech3-025** stage 3 roles: `tech:role/mcp-generator-maintainer` and `bss:role/security-risk-architect` (contributor); `tech:role/standards-proposer` leaves (The Board confirms).

Management graph: **R-29** roles of the legal-hold check stage of `mgmt:journey/workplace-leaver-recovery` (stage 4): `bss:role/records-manager` and `mgmt:role/workplace-technology-administrator` (already named; confirm only).

## Error codes needed

Business Support `errors.md`:

| Code | Action | Reason |
| --- | --- | --- |
| `bss.undecided.vendor-check-required` | Retire once its citers (`external-training-programme-sourcing`, `renewal-and-exit-advice`) drop it; replacement none (the rule is guarantee 13 of `vendor-security-requirements`) | P-13 |
| `bss.undecided.candidate-record-retention-period` | Retire once `non-hire-record-disposal` (People Enablement) cites the period; replacement none | P-18, bss3-027 |
| `bss.undecided.confidential-service-use-in-usage-report` | Retire (bss3-048: "retire when bss3-062 sets the rule"); the rule is policy point 10 | P-15 |
| `bss.undecided.privacy-check-before-pattern-sharing` | Retire (its own row says "once no it retires"); cited by `anonymised-pattern-sharing` (Coaching & Advice) | P-16 |
| `bss.undecided.out-of-hours-reachability` | Narrow: drop "who is reachable" (R-08) and "what happens when nobody answers" (Data Management & Security 5); keep working hours, how and how fast | R-08 |
| `bss.undecided.privacy-requirements-handover-message` | Narrow so it no longer covers Marketing methods & training | bss3-041 |
| `bss.declined.vendor-check-result-not-accepted` | Already retired (second cycle); nothing to do | bss3-022 |

No new code is needed for my files.

## Context-map links implied

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Privacy & data protection | Marketing methods & training | Business Support (internal, between domains) | Widen row 103 to "published privacy requirements; the Privacy officer's help on request" | bss3-041 |
| Revenue collection & billing operations (Management) | Business analytics (Product Team) | Management, Product Team | `mgmt-finance-investor-relations`' wording incl. "customer personal data only as Business Support's privacy policy allows"; this domain agrees | pt3-048 |
| Recruiting partner sourcing | Membership & hiring (Product Team) | Business Support, Product Team | The check result back as passed / not passed / not yet done, with the fitting partners | bss3-025 |
| Technical standards ⇄ Security policy & risk | | Technical, Business Support (and Product Team line 373, Management line 265) | Widen to two-way with "a request for a standard, a revision or a retirement, into the one intake (Q-123)" | tech3-032 |
| Security policy & risk | Consensus facilitation & escalation support, then the Management Team | Business Support (row 121) | "an unfollowed path" now goes on to the Management Team for a decision, not Governance | E-0 to E-3 |

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/product-team/tools/operations/outside-service-contracting.yaml` | Add `consumes` `bss:event/vendor-security-requirements/vendor-assessment-result-approved`, contract `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check`, operation `request-contract`, as a conditional input | `pt-finance` |
| `ontologies/business-support/tools/operations/vendor-security-requirements-guidance.yaml` | `read-vendor-check-result` consumes the same event on `security-policy-risk-to-vendor-management-vendor-security-requirements` | `bss-procurement-advisory` |
| Recruiting partner tool designs (`recruiting-partner-search.yaml` or the engagement design) | Consume the same event for the hand-back (bss3-025); row 111 (Security policy & risk to Recruiting partner sourcing) has no cross-domain contract, so either write one or read it on an existing contract | `bss-people-enablement` |
| `ontologies/technical/tools/operations/agent-tooling-fault-notification.yaml` and a new cross-domain contract (Automation & agent tooling → Security operations & incident response) | Emit `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred` from `approve-agent-tooling-fault-notice`; once the contract exists, this domain adds the `consumes` on `record-advisory` | `tech-ai-agent-engineering` |
| `ontologies/business-support/knowledge-catalog/contracts/non-hire-record-disposal.md` and its tool design | Cite the 2-year period from `hiring-ended` (P-18, bss3-027); drop `bss.undecided.candidate-record-retention-period` | `bss-people-enablement` |
| **tech3-020 review** of personal-data flags on Technical operations (first pass, by text; not complete) | These look wrongly marked `personal_data: false`: `graduate-intake.yaml` line 131 "Feedback on graduates" (names a graduate: true); `tmlu-review.yaml` line 83 "that the member's responsibilities change" (names a member: true); `new-hire-onboarding.yaml` lines 73 and 120 "A lab environment for the person" (tied to a named person: true); `advancement-and-transfer-reporting.yaml` line 177 "Ready members long unselected" to Talent retention (true, unless sent as counts only, and then P-15's group-of-5 rule applies); `profit-share-allocation.yaml` line 93 "The basis for allocating among members" (true if it holds per-member facts). Aggregates (mentor shortfall, unmatched work) may stay false if they never name a person and follow P-15. The flags are the Technical agents' to change | `tech-talent-development`, `tech-team-management` |

## Collisions with points to confirm

1. **R-16 against mgmt-081 (FINAL-SET section 9, point 1).** mgmt-081 (Management `decisions-steward-survey.md`, line 225) puts approval of changes to payroll, finance or billing access in Business Support's Identity & access management; conflict A3 in this register (round 2) and `company-software-administration.yaml` follow it. R-16 has "the owning function's role" approve and the Access administrator check against policy. **My view:** this domain can live with R-16 if it is read as *the owning function approves the business need and Identity & access management (the Access administrator) checks it against the access policy and grants it*. That changes which role approves, not where granting sits, so no capability's owner moves and the earlier conflict over where granting a new employee's access sits stays closed. It also gives a useful split: the data owner says who needs it, the access function says whether policy allows it. Two conditions: (a) the approver and the Access administrator are different people for the same change (separation of duties), and (b) the Workplace technology administrator still never approves (A3). If R-16 is meant to move the grant itself into the owning function, I object: that reopens where granting access sits, splits access control across functions and leaves no single place for access review and revocation. mgmt-081 then needs rewording ("approves" to "checks and grants") rather than being dropped. Needs agreement from `mgmt-shared-operations`, `mgmt-finance-investor-relations` and `mgmt-human-resources` (whose functions would hold the approver role); no role id exists yet for "the owning function's role". What it changes: an approver in `access-provisioning` (contract guarantee 6) and `company-software-administration.yaml`; no journey stage, and no owner under my reading.
2. **R-17 and personal data (FINAL-SET section 9, point 2).** R-17 lets every Management Team member read every member's TMLU content. Management has already applied it (`member-tmlu-record-keeping` contract, guarantee 10, inside the team's own records, nobody outside the team; an AI agent still reads facts only, mgmt2-064). **My view:** it does not break a privacy decision on record. mgmt2-064 limits AI agents, not people; P-29 sets the record's retention; nothing on record limits human readers inside the team. But it is the widest reading of personal data any team has: a TMLU holds a person's commitments and terms. Under the operating model's principle that Business Support's privacy policy binds every team, this domain asks for three safeguards, which The Board may confirm or decline: (a) reading is for the team's own work under the TMLU (consensus, cover, review), not for any other purpose (purpose limitation); (b) every read is logged and the log is kept with the record under P-29; (c) the right never reaches outside the Management Team's own records, never to a copy held by another team, and never to an AI agent (mgmt2-064 stands). It also sets a precedent the other teams' TMLU rules do not follow: in Business Support only the TMLU record keeper and the member read the content (Team Management 8 reads commitment facts only). Whether the difference is intended is for The Board. No US state privacy or employee-records law, and no Canadian federal or provincial rule on employee personal data, has been checked (E-01 parked; nothing in the RAG), so this view states no law. What it changes: a specification's outcome (`member-tmlu-record-keeping`) only; no journey stage or owner.
3. **R-27 and legal hold (point 4).** Recorded in `legal-hold-handling` open question 12. R-27 has the Financial controller approve and carry out a hold in the finance system, and the Records manager place it when Accounting may be implicated. Against Risk & Compliance 10 and mgmt2-034 (Compliance requests holds), the Records manager's approval of every hold's scope (graph mode reason; Data Management & Security 13), the rule that the holder carries a hold out, and Q-028 (Compliance, not Records management & retention, tells Accounting what to preserve in the fraud case). My reading, written into the entry: the Financial controller's "approval" is the holder's sign-off on carrying the preservation out, not a second approval of the hold's scope. The Records manager "placing" the hold in a Management system when Accounting may be implicated is a carry-out by a Business Support role in another team's system; it overlaps Compliance's role under Q-028. It also touches R-13 (the Financial controller also releases payment runs). What it changes: who carries a hold out in one system, possibly a specification's outcome (`controller-fraud-outside-investigation`); no stage.
4. **R-32 and break-glass custody.** Not on the section 9 list. R-32 has the Access administrator (a Business Support role) carry out a use of the two-person rule, while the policy `emergency-access-not-held-in-identity-access-management` (and both domain maps' Decisions from review) hold emergency access in Workplace technology & support. Recorded in `privileged-access-register.md` with the reading that R-32 names who acts, not where the access is held. If it means Identity & access management now uses break-glass access, the policy needs revising. Needs `mgmt-shared-operations`' view.
5. **P-12 against P-52.** Both set retention for the one product research repository (conflict 24; bss2-014) and differ (12 months raw material vs 90 days for recordings, 2 years for masked notes; different consent-record periods). Recorded in `retention-schedule-management` open question 12. Changes a retention rule only; park in the Business Support domain map open questions if not confirmed.
6. **P-78 against A6.** A6 (agreed by this domain and both Technical agents) allows synthetic data, public data and Durion's own non-personal artifacts in a Technical sandbox; P-78's recommended text names synthetic data and the team's own test accounts. Same privacy effect (no customer or personal data); the difference is for The Board. Recorded in the privacy policy, open question 6.
7. **E-2 and this domain.** The only escalation wording in my files (`policy-non-conformance-handling`) now follows E-0 to E-3. A security incident's referral to Enterprise risk (an emergency route) is not a consensus escalation and is unchanged.

## Open points

1. tech3-020 is a first pass by text only (above); a full review of every Technical operation's flag was not done.
2. The tech3-039 `consumes` entry waits on the cross-domain contract from `tech-ai-agent-engineering`.
3. The inbound request and evidence on the new vendor-check contract have no event ids (Product Team's to name).
4. pt3-039's Proposal (a privacy check before customer personal data goes to a buyer outside Durion; records under hold do not leave until the hold is dealt with) is recorded in the decision row but no file in this domain was changed for it: it governs Product Team hand-over files. It needs `pt-product-evolution` to write it into Product handover.
5. How long an unaccepted customer environment is kept (pt3-047) remains retention policy content with no figure.
6. The new contract and edits add no scenarios; guarantees 13 and 14 of `vendor-security-requirements`, 11 of `vulnerability-tracking` (tests) and 11 of `security-incident-response` are *Proposed shape* until scenarios are written.
7. Payment card data on the billing row (pt3-048 note) is not yet written into the privacy or security policy.
8. The Business Support TMLU record's own retention period (`bss.undecided.own-tmlu-record-retention-period`) is not set by P-29 (Management only) or P-44 (copies only).
9. Competency questions citing the codes above were not retested (bss3-009 is the per-agent work item; not done in this pass).
