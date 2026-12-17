# Round 7 apply notes: bss-data-management-security-a

Files changed: 15 of 17 (not changed: `data-catalog-maintenance.yaml`, `data-classification.yaml`). After the edits: 75 operations, 3 decided and 72 proposed; 8 events, 6 decided and 2 proposed.

Decided operations: `data-loss-recovery-support/hand-over-security-cause`, `business-data-ownership-assignment/read-ownership`, `breach-notification/notify-breach-decision-to-team`.

Decided events: `data-asset-retired`, `alignment-difference-listed` (data catalog maintenance), `records-to-preserve-named`, `legal-hold-request-made`, `hold-lifting-requested` (legal hold handling), `open-risk-reported` (policy non-conformance handling).

## (a) Changes other files need

- **Assembled files, rows in this domain:** none. The fourteen rows the worklist lists on `permissions.yaml` and `access-capabilities.yaml` belong to Legal, Marketing & Analytics Enablement, Service Management and Team Management; none is a Data Management & Security permission or access bundle. No hand-written description of this part's files was found wrong.
- **Assembled files, after regeneration:** `permissions.yaml` will follow two changed values in `out-of-hours-security-response.yaml` (`on_behalf_of`, see A9 below). No hand-written description needs new text for it.
- **Other side of two events this part now marks proposed.** The home agents should mark the same way; nothing was edited there.
  - `bss:event/data-protection-impact-checks/privacy-check-result-approved`: the consumes entries in `recruiting-partner-engagement-support.yaml` and `recruiting-partner-search.yaml` (People Enablement) cite the same capability contract, so under A7 they are proposed too.
  - `bss:event/out-of-hours-security-response/product-team-reached`: the consumes entry in `ontologies/product-team/tools/operations/incident-response.yaml` (Product Development) rests on the same row. The row also carries `bss:event/security-incident-response/joint-incident-handling` (part b and the same Product Team file).
- **Error vocabulary, glossary, graph, context map:** nothing needed by these edits.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `contracts/policy-non-conformance-handling.md`: Outputs, the error row for `bss.undecided.policy-non-conformance-handover-message` and open question 5 still say "no context-map row yet" for the hand-over to Consensus facilitation & escalation support. The Business Support context map now has the row "an unfollowed path" (B37).
- `contracts/access-revocation.md`: Inputs has no row "The agreed move", which `check-access-to-remove` and `read-access-removal` use as an input.
- `contracts/data-loss-recovery-support.md`: Outputs, "The case, when a security cause is found" has the personal-data cell "Open"; the tool design marks it `false`. A8, bare Open: nothing changed.
- `contracts/security-operations-incident-response-to-sre-incident-handling.md`: Exposed, "Coordination of a security incident affecting the product": "how fast" is still *Proposed*, which keeps the two events on that row proposed.
- `contracts/data-protection-impact-checks.md`: it is a capability contract that also serves as the carrier of an event to Recruiting partner sourcing (bss4-054, "no second contract"). Under A7 the event cannot be decided while it cites no contract between domains. Whether a contract between domains is written, or the reading is changed for this case, needs a decision.

## (c) Rows not applied, and why

- Findings row `data-loss-recovery-support/hand-over-security-cause` (kind 5): "open", no text. Nothing changed.
- Findings row `vendor-assessment-result-approved`, other side, recruiting-partner files (kind 2): B6, open. Not this part's file. `vendor-security-requirements.yaml` is on part b.
- Findings row `vendor-assessment-result-approved`, other side, `outside-service-contracting.yaml` (kind 2): the fix is in the Product Team Finance file, for its home agent.
- The findings header said "Events: 8 (proposed 0)". Two are now marked proposed under the one reading (A7, and A5 for "when available"); see (a).
- B35 was applied to the seven lines that say a flag is "to be reviewed" (access review, breach notification, business data ownership assignment, data loss recovery support, data protection impact checks, data quality management, personal data inventory: one line in each file). It was **not** applied to three lines that speak of review "against a privacy requirement": `post-incident-review.yaml` and `privacy-request-handling.yaml` took the exact text of the findings rows instead, and `legal-hold-handling.yaml`, last `open_questions` item ("This has not been reviewed against a privacy requirement (contract open question 5)"), was left as it is, because no row gives text for it and the sentence is still true while the requirements are not published.
- In `access-review.yaml` the B35 text follows the kept opening words "Three of the four operations touch personal data (who holds which access)."
- A3 was applied only where an `open_note` named nothing but a point that is not the operation's own (five operations, in (d)). Notes that mix such a point with the operation's own point, or with a proposed term, were left `open: true`: for example `access-review/approve-access-review-result`, `data-protection-impact-checks/read-privacy-check-result`, `policy-non-conformance-handling/read-non-conformance`, `privacy-request-handling/read-request-record`, `post-incident-review/read-post-incident-review`, `data-loss-recovery-support/propose-actions-account`. Each stays proposed on a proposed term or a draft code in any case, so the outcome does not change.
- `access-provisioning/decline-access-request` stays `open: true` and proposed: who receives the decline is the receiver of the operation's own output, so the point is its own. It has no proposed term and no draft code, so this one reading decides its status; it is worth a second look.
- Realization notes: none of this part's notes names a product or vendor, and no row gives new text. Not changed.

## (d) `open: true` set to `false`

All five are A3 (the point is not the operation's own and moved to the file's `open_questions`); none is A4.

| Operation | Point moved | Result |
|---|---|---|
| `business-data-ownership-assignment/read-ownership` | Who else may read recorded ownership (contract open question 5) | Decided: precondition 3, guarantees 3 and 4, both rows and both codes are decided. The output's personal-data cell is Open (A5: the flag stays a proposal). |
| `breach-notification/notify-breach-decision-to-team` | No contract between domains for the row to Customer success & accounts (contract open question 9); who tells individuals under a business customer's contract (contract open question 3) | Decided: precondition 3 and guarantee 9 (Data Management & Security 7); the output row is decided apart from its personal-data cell (A5). The kept note cites Data Management & Security 7, pt2-019 and Q-109. |
| `breach-notification/read-notification-decision` | Who else may read a decision (contract open question 7) | Still proposed: draft code on a *Proposed* error row. |
| `access-revocation/read-access-removal` | Who may read what was removed, and who is told (contract open question 5) | Still proposed: guarantee 6 is *Proposed*; draft code. |
| `identity-lifecycle-management/check-identity` | Who may check beyond the two roles, and who is told (contract open question 6) | Still proposed: guarantee 7 is *Proposed*; draft code. |

## A9: unattended operations

Two operations beyond the three named fixes had `ai_agent: unattended` with `on_behalf_of: not_applicable`, and no exception under rule 9 of the runtime-access policy is recorded for either. Both were changed to `on_behalf_of: required`:

- `out-of-hours-security-response/check-out-of-hours-triage`
- `out-of-hours-security-response/notify-out-of-hours-responder`

Open, for Security policy & risk and `tech-ai-agent-engineering`: out-of-hours triage and paging run when no person is present, so either a named accountable person is recorded for them or an exception is granted under rule 9 on a risk assessment. No source says which. The values stay proposals with the mode.

## A6: re-read

The findings already read A6 strictly ("proposed by the rule only" on `data-catalog-maintenance/approve-catalog-change`, `identity-lifecycle-management/record-agent-identity-suspension`, `legal-hold-handling/propose-hold-release`). No operation was left decided on a narrow reading, so none changes.
