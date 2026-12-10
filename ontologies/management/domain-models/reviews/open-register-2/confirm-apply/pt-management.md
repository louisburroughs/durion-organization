# Confirm-apply, Step 2: pt-management

Product Team, Management domain (Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management). Only this domain's catalog entries, specifications, contracts and tool designs were changed. No check script was run (no shell in this pass); the main session should run the eight checks.

## Changed

All paths under `ontologies/product-team/`.

| File | Point | Change |
| --- | --- | --- |
| `knowledge-catalog/contracts/consensus-decision-making.md` | 3, 16; S&G 7; pt-099 | Sources added. Guarantee 8: same route for every matter (direct discussion, consensus facilitation, then escalation); any member may escalate once facilitation has failed. Guarantee 9: the member whose removal is decided stands aside and is heard first. Personal-stake row now raises `pt.not-permitted.member-with-stake-stands-aside`; persistent-deadlock row removed (paragraph says why). Rules enforced cite the numbered point of `mgmt:catalog/policy/hiring-within-corporate-procedures` (confirmation 3) in place of the removed invariant. Open questions 2 and 3 marked settled. |
| `tools/operations/consensus-decision-making.yaml` | 16 | `request-team-decision`, `record-consensus-outcome`: personal-stake code replaced by `pt.not-permitted.member-with-stake-stands-aside`, persistent-deadlock code removed; open notes updated. |
| `knowledge-catalog/capabilities/consensus-decision-making.md`, `specifications/consensus-decision-making.feature` | 16 | Sources; open question 3 settled; header notes S&G 7. |
| `knowledge-catalog/contracts/deadlock-escalation.md` | 6, 15, 16; S&G 7; Management 11 | Any member may escalate once facilitation has failed; facilitation always comes first, for every matter; a reserved matter is referred, not escalated; if the team still cannot agree after the escalation's direction, the matter goes to The Board through Governance (confirmation 6). Rows removed for `pt.undecided.persistent-deadlock-criteria`, `pt.undecided.escalation-procedure-not-defined`, `pt.undecided.who-decides-to-escalate`. `pt.not-ready.escalation-not-decided-by-members` reworded; `pt.not-ready.consensus-facilitation-not-tried` widened to every matter. Open questions 1 to 4 settled. |
| `tools/operations/deadlock-escalation.yaml` | 16 | `hand-over-escalation`: the three codes removed; facilitation input always required; when_to_use and when_not_to_use follow S&G 7. |
| `knowledge-catalog/capabilities/deadlock-escalation.md`, `specifications/deadlock-escalation.feature` | 16 | Sources, exceptions, open questions. New scenario "Any member may escalate a matter once consensus facilitation has failed"; scenario 1 Givens add facilitation tried and a member's decision to escalate. |
| `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md` | 6, 15, 16 | Sources; exposed and permitted interactions follow S&G 7 and confirmation 6; `escalation-procedure-not-defined` row removed; open questions 5 and 6 settled. |
| `knowledge-catalog/contracts/facilitation-and-mediation-requests.md` | 16; Management 11 | Request goes over the Business Support row ("Requests for consensus facilitation on any matter ...", Two-way) to Service request intake; guarantees 4 and 5 for every matter; rows for `pt.undecided.facilitation-request-route-not-agreed` and `pt.undecided.persistent-deadlock-criteria` removed; open questions 2 and 5 settled. |
| `tools/operations/facilitation-and-mediation-requests.yaml` | 16 | `request-help`: both codes removed. |
| `knowledge-catalog/capabilities/facilitation-and-mediation-requests.md`, `specifications/facilitation-and-mediation-requests.feature` | 16 | Sources, open questions; new scenario "Any matter without consensus is taken to consensus facilitation before it is escalated". |
| `knowledge-catalog/contracts/member-removal-from-team.md` | 2, 16; pt-099 | Personal-stake row now `pt.not-permitted.member-with-stake-stands-aside`; persistent-deadlock row removed; broken table repaired; open questions 5 and 6 (original) settled. |
| `tools/operations/member-removal-from-team.yaml` | 16 | `record-member-removed`: codes replaced as above. |
| `knowledge-catalog/capabilities/member-removal-from-team.md` | 2; pt-099 | Unsettled bullet on the member's stake removed; open question 6 settled for the original. |
| `knowledge-catalog/capabilities/conflict-of-interest-handling.md` | 16 | Notes that `pt.undecided.personal-stake-in-decision` is no longer raised. |
| `knowledge-catalog/contracts/tmlu-record-keeping.md` | 2, 16 | New input (request for the original, from Governance), outputs (the original; the fact of the hand-over), precondition 4, guarantee 9 (team keeps originals; one leaves only to Governance when a termination case starts, from the member's team; the person covering the governance role stores it). `pt.undecided.original-tmlu-custody` row replaced by `pt.not-permitted.tmlu-content-stays-in-team`. Open question 7 settled except as listed under Open points. |
| `tools/operations/tmlu-record-keeping.yaml` | 2 | New operation `pt:operation/tmlu-record-keeping/hand-over-tmlu-original` (permission `pt:permission/tmlu-record-keeping/hand-over-tmlu-original`, caller `pt:role/tmlu-steward`, ai_agent none, open). |
| `knowledge-catalog/specifications/tmlu-record-keeping.feature` | 2 | New scenario "The original goes to Governance only when a termination case starts". |
| `knowledge-catalog/capabilities/tmlu-record-keeping.md` | 2 | Source added; custody bullet and open question 7 marked settled. |
| `knowledge-catalog/contracts/long-absence-cover.md` | 15; HR 16 | Input row and cross-domain text now cite the existing context-map row (Management Team table, "The fact of a long absence, and notice of return or non-return (never the reason)"); edge reason notes HR 16 settled `mgmt.undecided.absence-notice-to-team`. |
| `tools/operations/work-planning.yaml` | 23 | Consumes `pt:event/roadmap-item-handoff/roadmap-items-handed-off` on `propose-work-plan`; stale open question closed. |
| `tools/operations/tmlu-negotiation.yaml` | 23 | New events block: consumes `pt:event/bonus-structure-design/bonus-structure-agreed` on `record-negotiated-commitments`. |
| `tools/operations/technical-team-member-selection.yaml` | 23 | New events block: consumes `tech:event/transfer-candidate-availability/members-available-for-selection` on `list-members-available`; two stale open questions replaced. |

Confirmations 1, 5, 9, 10, 13, 14, 19 and 20: nothing in this domain's files needed changing. Points 8 and 21 are not this domain's.

The new operation in `tmlu-record-keeping.yaml` needs `python3 scripts/generate_tools.py` (permissions, access capabilities).

## Graph changes needed

- `pt:capability/facilitation-and-mediation-requests` (and `bss:capability/consensus-facilitation`) `precedes` `pt:capability/deadlock-escalation`: since S&G 7 makes failed facilitation a condition of escalation, `requires` may now fit. For the steward.
- `mgmt:capability/leave-administration` `precedes` `pt:capability/long-absence-cover`: may become `requires` now that HR 16 has the notice sent. For the steward.
- `pt:capability/tmlu-record-keeping` should have a typed edge to Governance's termination-case capability for the hand-over of the original (it already appears at stage 2 of `mgmt:journey/termination-tmlu-custody`); the exact Governance capability is for `mgmt-strategy-governance` to name.

## Error codes needed

Retire (Product Team `errors.md`; keep the row marked retired):

- retire `pt.undecided.personal-stake-in-decision` (replacement `pt.not-permitted.member-with-stake-stands-aside`; add `consensus-decision-making` and `member-removal-from-team` to its "Raised by")
- retire `pt.undecided.persistent-deadlock-criteria` (S&G 7; the criteria stay parked as policy content, pt2-067)
- retire `pt.undecided.original-tmlu-custody` (confirmation 2; `tmlu-record-keeping` now raises `pt.not-permitted.tmlu-content-stays-in-team` there)
- retire `pt.undecided.facilitation-request-route-not-agreed` (Management 11, Coaching & Advice 4, the Business Support row)
- retire `pt.undecided.escalation-procedure-not-defined` (S&G 7, confirmation 6; the case is now `pt.not-ready.consensus-facilitation-not-tried`)
- retire `pt.undecided.who-decides-to-escalate` (S&G 7; no replacement)

Meaning changes:

- `pt.not-ready.escalation-not-decided-by-members`: "No member has decided to escalate (only a draft exists)."
- `pt.not-ready.consensus-facilitation-not-tried`: applies to every matter, not only hiring.

Rejected match (kept open): `pt.undecided.security-incident-referral-route`. Product Development 2 settles the SRE-to-Security hand-over, not who refers an emergency.

Doubtful, kept open (no decision settles them): `pt.undecided.membership-return-point`, `tmlu-procedures-undefined`, `hand-back-on-return-not-defined`, `budget-input-from-matching`, `trade-off-budget-effect-handover`, `removal-referral-not-agreed`, `known-stakes-not-defined`, `undeclared-or-late-stake`, `tmlu-review-conduct-not-defined`, `planned-work-handover-not-agreed`, `work-plan-approval-by-members`, `action-pending-emergency-declaration` (all `pt.undecided.*`).

Not in the steward's lists, flagged: `pt.undecided.escalation-without-failed-consensus` seems answered by S&G 7 ("a reserved matter is referred, not escalated"); left in place until the steward matches it.

Other teams' codes seen from this side: `mgmt.undecided.absence-notice-to-team` is settled by HR 16 (confirm, for `mgmt-human-resources`); `mgmt.undecided.hire-outside-procedures-budget-or-rate` doubtful, keep; `mgmt.undecided.emergency-closure` has no replacement (pt2-011), and `emergency-referral-and-response.md` already says so.

## Context-map links implied

- Product Team, Responsibilities & TMLUs to Management Team, Governance: the original TMLU when a termination case starts, and the request for it (Out to the Management Team; and the mirror row in the Management context map, which has rows only for the Management and Technical Teams' originals). For `context-map-cartographer`.
- Confirmation 6 (a matter still unresolved goes to The Board through Governance): any Board row is the cartographer's.

## Domain map

- Product Team domain map, open question 2: the escalation procedure is settled by S&G 7; only the criteria for a persistent deadlock remain, parked as policy content (pt2-067).

## Other domains' files

| Agent | File | What |
| --- | --- | --- |
| `bss-coaching-advice` | `ontologies/business-support/knowledge-catalog/contracts/consensus-facilitation.md`, `escalation-readiness-guidance.md` | Still cite `pt.undecided.persistent-deadlock-criteria`, which this domain retires. `bss.undecided.consensus-facilitation-for-team-without-link` is doubtful: the Product Team now has its row. |
| `bss-people-enablement` | screening and training tool designs | They consume `pt:event/preliminary-candidate-screening/screening-request` and `pt:event/hiring-and-interviewing-training/training-request`; the emitter would be `pt:capability/member-selection-and-hiring`, whose convention id is `pt:event/member-selection-and-hiring/...`. Ids to align before this domain adds the emitting side. |
| `bss-*` (non-hire record disposal) | `pt:event/non-hire-record-disposal/end-of-hiring` | Not decided (the Business Support contract marks it Proposed; this domain's member-selection contract, open question 7). Emitter would be `member-selection-and-hiring`; left open. |
| `mgmt-human-resources` | Employment & separation tool designs | `pt:event/member-departure-handling/team-members-resignation` has no consumer. |
| `pt-product-development` | Product engineering tool designs | `pt:event/work-planning/planned-work` has no consumer. |
| `pt-finance` | `profit-participation-allocation-to-responsibilities-tmlus-bonus-structure.md`, open question 3 | Can name `tmlu-negotiation` (`record-negotiated-commitments`) as the consumer. |
| `mgmt-strategy-governance` | Governance's termination-case capability | Needs the request and receipt of the original (mirror of `hand-over-tmlu-original`). |

Already resolved from the other side in this pass: `issue-escalated`, `emergency-referred`, `progress-reported`, `selected-hire-handed-over` (all now consumed in Management tool designs).

## Open points

- No Product Team operation records the referral of an unresolved matter to The Board (tech-066, confirmation 6); whether it is this domain's or Governance's step is not recorded.
- Whether the team keeps a copy of an original handed to Governance; which subdomain tells the team that a termination case has started (possible tension with Management 15); which role covers the governance role.
- `technical-team-member-selection` contract open question 4 (failed consensus on a transfer selection) now looks answerable by S&G 7; not edited, for the steward to match.
- The emitting side of the screening and training requests is not added (event ids to align first; see above).
- Competency-question flags (pt2-013) not updated.
- Point 15: no citation of a listed code in this domain's files needed a replacement the decisions do not name, beyond the ones above.

## Proposals for The Board

None. Points 8 and 21 are not this domain's.
