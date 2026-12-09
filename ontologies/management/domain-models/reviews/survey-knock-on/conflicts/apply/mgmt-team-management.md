---
id: mgmt:review/survey-knock-on-conflicts-apply/mgmt-team-management
status: draft
owner: Management Team (Team Management)
sources: [../OUTCOME.md, ../APPLY.md]
---

# Conflict 8 applied by mgmt-team-management

Decision: A. `mgmt:capability/team-decision-recording` is kept and narrowed to the record; the consensus outcome is itself the entry; no separate recording act.

## Changed

| # | File | Change |
|---|---|---|
| 8 | `ontologies/management/knowledge-catalog/capabilities/team-decision-recording.md` | "To be folded" note replaced by "kept and narrowed"; starts, ends, exceptions, mode note and open questions 3, 5, 9, 12 and 13 updated; source added |
| 8 | `ontologies/management/knowledge-catalog/specifications/team-decision-recording.feature` | Rewritten: own outcome is the entry; received decision; correction; reopening only by consensus; legal hold kept (6 scenarios) |
| 8 | `ontologies/management/knowledge-catalog/contracts/team-decision-recording.md` | "To be retired" removed; inputs, outputs, preconditions, guarantees (7), errors, related capabilities and open questions rewritten for the narrowed scope; source added |
| 8 | `ontologies/management/tools/operations/team-decision-recording.yaml` | Operations propose-decision-record and approve-decision-record removed; enter-received-decision, correct-decision-record and reopen-decision added; read and dispose kept and renumbered |
| 8 | `ontologies/management/knowledge-catalog/capabilities/consensus-decision-making.md` | "Decision record" binding row says Team decision recording is kept and narrowed, not folded; source added |

## Graph changes needed

| # | Change |
|---|---|
| 8 | Add an edge `mgmt:capability/consensus-decision-making` `triggers` `mgmt:capability/team-decision-recording` (`requires` also named in the wording; to confirm). Keep the existing `requires` edge from team-decision-recording to consensus-decision-making unless the steward removes it. |
| 8 | Keep node `mgmt:capability/team-decision-recording`; do not remove it. Review its `props.mode` and description (they speak of drafting and confirming an own outcome). |
| 8 | Journeys that list both capabilities (`mgmt:journey/people-strategy-and-workforce-planning` stage 5, `mgmt:journey/mgmt-consensus-decision` stage 4, `mgmt:journey/mgmt-own-deadlock` stage 5) may keep the stage; their stage notes on "recording" may be reworded. |

## Error codes needed

| # | Code | Use |
|---|---|---|
| 8 | `mgmt.declined.decision-reopening-without-consensus` (new) | A decision is asked to be reopened without the team's consensus |
| 8 | `mgmt.not-ready.decision-record-not-confirmed`, `mgmt.declined.decision-record-wording-not-accepted`, `mgmt.undecided.recorded-decision-revisiting` | No longer used by this contract; leave defined, may be retired or reused |

## Context-map links implied

None. No row is added or removed: the capability stays in Consensus decisions & escalation. The existing gaps (no row for the retention schedule or a legal hold, none for the recorded decision to the domain whose matter was decided) are unchanged.

## Domain map

None. Any wording that says Team decision recording is to fold into Consensus decision-making should be changed to "kept and narrowed to the record" (a domain-map and review-note edit for the owner of those files).

## Other domains' files

| # | File | Change |
|---|---|---|
| 8 | `ontologies/management/tools/permissions.yaml`, `access-capabilities.yaml` | Reassemble with `generate_tools.py`: the permissions for the two removed operations go, and three new ones appear |
| 8 | Product Team `team-decision-record` files | None; unchanged (pt-management agreed) |
| 8 | `ontologies/management/knowledge-catalog/contracts/errors.md`, `glossary.md`, `log.md`, index files | Add the new code; glossary and other entries naming the fold are to follow |
| 8 | Entries that mention the fold (`escalated-deadlock-resolution`, `own-deadlock-handling`, `team-work-planning`, `workforce-planning`, `team-spending-decisions`, `internal-corporate-announcements`, `new-venture-authorization` contracts and entries) | Not read or changed by me; they cite Team decision recording and may carry "to be folded" wording |

## Open points

| # | Point |
|---|---|
| 8 | The edge type from Consensus decision-making to Team decision recording: `triggers` or `requires` |
| 8 | Which binding decisions the Management Team receives from outside the team (pt-management thought it receives none) |
| 8 | What a correction leaves visible on the record |
| 8 | Whether the capability's mode (AI-led and human-approved) still fits after the narrowing |
| 8 | Retention period, how an executive's outcome is entered, and decisions that name a person: unchanged and still open |
