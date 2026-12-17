# Round 7 apply notes: tech-architecture-standards-b

Files changed: 14 of 15. Not changed: `pattern-catalog-curation` (kind 1 rows only).

After the edits: 64 operations, 59 proposed and 5 decided; 14 event entries, 8 proposed and 6 decided. Nothing was checked by script; each edited passage was read again.

Decided operations (5): `recommended-component-watch/hand-over-recommendation-change`, `standard-billing-integration/decline-integration-change`, `standards-proposal-drafting/record-standard-request`, `recommendation-and-adoption-register/record-adoption` (A4) and `reference-architecture-publication/withdraw-reference-architecture` (A3).

Decided events (6): `observability-pattern-made-available`, `reference-architecture-published`, `security-policy-published-to-technical-standards` (consumes), `standards-check-definition-confirmed`, `standard-guidance-published`, `proposal-shown-as-advice`. Each sits in an Exposed row with no *Proposed* part, and no contract marks its id *Proposed*.

"Findings" is `findings/tech-architecture-standards-b.md`. Paths are under `ontologies/technical/tools/operations/` unless a row says otherwise. Contracts are under `ontologies/technical/knowledge-catalog/contracts/`.

## The one reading, read again: what differs from the findings

The findings counted 58 proposed operations of 64 and no proposed event. The one reading changes that as follows.

- **A2 (two operations become proposed).** `licence-clearance-record-keeping/read-licence-record` cites `tech.not-found.licence-record-not-found`, and `observability-pattern-design/read-observability-pattern` cites `tech.not-found.no-observability-pattern-described`. Both codes are accepted, but each sits on an error row its contract marks *Proposed* (licence contract, Error behaviour row 3; observability contract, Error behaviour row 5). The findings held both operations decided.
- **A3 (one operation becomes decided).** `reference-architecture-publication/withdraw-reference-architecture`: see section (d).
- **A4 (one operation becomes decided).** `recommendation-and-adoption-register/record-adoption`: see section (d).
- **A5, A6 and A7 (eight events become proposed).** The findings read A7 on the fact alone. Under A6 (strict), which A5 applies to a row whose *Proposed* part is "when available", an event whose row is *Proposed* in part is proposed:
  - `tech:event/portability-pattern-capture/portability-pattern-approved` (consumes): when it is available and "with the transfer records it draws on" are *Proposed* (row of `tech-experimentation-innovation`, worklist).
  - `tech:event/shared-vendor-selection/shared-vendor-selected` (emits): what the selection holds beyond the vendor and component is *Proposed* (row of `mgmt-shared-operations-b`).
  - `tech:event/standards-exception-advice/exception-advice-given` (emits): what the advice holds is *Proposed* (row of `mgmt-shared-operations-b`).
  - `tech:event/standards-proposal-drafting/standard-proposed` and `retirement-proposed` (emits): what a proposal holds, and whether a retirement names a successor, are *Proposed* (rows of `mgmt-shared-operations-b`).
  - `mgmt:event/technical-standards-approval/proposal-approved` and `proposal-returned` (consumes): the Required row "Standards' decision on the proposal" is *Proposed* in part ("by when"). The row of `mgmt-shared-operations-b` (findings line 81) called these two decided on the narrow reading. **The two sides must carry the same mark:** the Management emitting entries in `technical-standards-approval.yaml` should be proposed too, or The Board's reading of "by when" as "when available" (A5) should be confirmed.
  - `tech:event/technical-risk-reporting/technical-risk-reported` (emits): the Exposed row is *Proposed* in part ("how a risk is described and rated"); its personal-data cell is also *Proposed*, which alone would not count (A5). The consuming entry in `ontologies/management/tools/operations/enterprise-risk-register.yaml` should carry the same mark.
- **A8.** No flag row was written on these files (none in `findings/flags-*` or the Data Management & Security findings names them). No personal-data flag changed.
- **A9.** Every unattended operation in the 15 files already has `on_behalf_of: required`. No fix.
- **A3, where it changes nothing.** In other operations the open note also holds a point that is not the operation's own (who else may read; a missing context-map row). Those operations stay proposed on a draft code, a *Proposed* term or a *Proposed* row, so the point was left in the note and `open` stays `true`: moving it would change no mark. They are: `observability-pattern-design/withdraw-observability-pattern`, `pattern-catalog-curation/list-catalog-patterns`, `recommendation-and-adoption-register/list-adopting-teams` and `read-register-entry`, `security-policy-incorporation/read-security-policy-incorporation`, `shared-vendor-selection/read-vendor-selection`, `standards-check-definition/read-standards-check-definition`, `standards-exception-advice/read-exception-advice`, `technical-risk-reporting/read-technical-risk-report`, `vendor-and-licence-assessment/read-vendor-assessment`.

## What was applied

| File | Where | Change |
|---|---|---|
| licence-clearance-record-keeping | record-licence-clearance, third input, note | As the findings give: the context-map row "Licence advice, and a pointer to the licence clearance record" is named. |
| licence-clearance-record-keeping | open_questions, item 1 | Replaced as the findings give. |
| licence-clearance-record-keeping, vendor-and-licence-assessment | open_questions, last item | B35 text. The line did not only say the flags are unreviewed, so its footing is kept as a last sentence ("A sole trader or a named maintainer would make the first input's flag true." and "A sole trader or a named maintainer would make several flags true."). |
| observability-pattern-design | open_questions, item 1 | Removed the clause "; its permission needs permissions.yaml and access-capabilities.yaml reassembled". |
| recommendation-and-adoption-register | record-adoption, `open` | `true` -> `false` (A4; section d). |
| recommendation-and-adoption-register | record-adoption, open_note | "No cross-domain contract is written for either adoption row." -> "Each adoption row has a cross-domain contract written by the sending side (fifth open register, tech5-033 A: pt5-027, mgmt5-080)." |
| recommendation-and-adoption-register, security-policy-incorporation, standard-billing-integration, standards-check-definition | open_questions, last item | B35 text, with the line's footing kept as a last sentence beginning "The flags are false on the footing that ...". |
| recommended-component-watch | record-outside-change, input "A supplier-risk finding", note | As the findings give: the row "Supplier-risk findings for the watch" is named. |
| recommended-component-watch | propose-recommendation-review, open_note, first sentence | Replaced as the findings give. `open` stays `true`. |
| recommended-component-watch | open_questions, item 2 | Replaced as the findings give. |
| reference-architecture-publication | open_questions, item 1 | Removed the clause "; its permission needs permissions.yaml and access-capabilities.yaml reassembled (generate_tools.py)". |
| reference-architecture-publication | withdraw-reference-architecture, `open` and open_note; open_questions, new item 2 | A3: `true` -> `false`; the sentence on the row "observability patterns" left the note and became an item of `open_questions` (section d). |
| security-policy-incorporation | propose-security-policy-incorporation, open_note | "refused with the proposed code" -> "refused with the code". |
| shared-vendor-selection | event `shared-vendor-selected`, fact | "The selection, handed over for contracting" -> "The selection of the vendor" (consent file, section 1; the Exposed row's name, which the consuming file already uses). The output fact of `hand-over-vendor-selection` keeps its name: it is the capability contract's Outputs row. |
| shared-vendor-selection | open_questions, item 4 | Replaced as the findings give (Architecture & Standards 13). |
| shared-vendor-selection | open_questions, item 5 | Removed: the Management side consumes the same event id. |
| shared-vendor-selection, standards-proposal-drafting, standards-publication-and-guidance | open_questions, last item | B35 text, replacing "No review of the personal-data flags by Data Management & Security has been done." |
| standards-exception-advice | open_questions, item 5 | Removed: the Management side uses the same event id. Last item: B35 text. |
| technical-risk-reporting | open_questions, item 5 | Removed: the Management side uses the same event id. Last item: B35 text. |

## (a) Changes other files need

- **`ontologies/technical/tools/lexicon.yaml`, `permissions.yaml`, `access-capabilities.yaml`:** regenerate (`generate_tools.py`). The event fact "The selection, handed over for contracting" is now "The selection of the vendor" in `shared-vendor-selection.yaml`; the operation's output fact of the first name stays.
- **Hand-written descriptions (B38):** I found no wrong description of my own files' permissions or access capabilities. They were not read in full.
- **Worklist rows on the assembled files:** the three rows (`adr-and-ddr-practice/propose-decision-record-practice`, `adr-and-ddr-practice/read-decision-record-practice`, `ontology-practice-assessment/list-assessment-inputs`) are Knowledge Engineering's capabilities, not Architecture & Standards'. I note none of them as mine; their fixes are in `findings/tech-knowledge-engineering-a.md`, lines 22, 23 and 102.
- **Error vocabulary, glossary, graph, context maps:** nothing needed by these edits.
- **The other side of four events** should carry the same proposed mark as here (see "A5, A6 and A7" above): `proposal-approved` and `proposal-returned` in the Management design for Technical standards approval, and `technical-risk-reported` in `enterprise-risk-register.yaml`. `shared-vendor-selected`, `exception-advice-given`, `standard-proposed` and `retirement-proposed` are already proposed on the consuming side by the rows of `mgmt-shared-operations-b`.

## (b) Stale text met in accepted contracts and entries (later work; not changed)

- `reference-architecture-publication.md`, open question 3, and `observability-pattern-design.md`, Outputs row 4 and open question 6: each says that whether the context-map row "observability patterns" carries the notice of a withdrawal is open. The accepted contract between domains `reference-architectures-patterns-to-reliability-observability-practices-observability-patterns.md` now has an Exposed row "Notice that a reference architecture is withdrawn and its pattern revised or withdrawn" with no *Proposed* part, and quotes the context-map row as carrying it (Architecture & Standards 12; R-50; tech-077). No event is written for that notice in either tool design.
- `recommended-component-watch.md`, Outputs row 4: "*Proposed:* Open: Procurement (no context-map row ...)" stands beside Inputs row 3, which names the row "Supplier-risk findings for the watch". The two rows run in opposite directions, so this may be right; to check.
- `licence-clearance-record-keeping.md`, Error behaviour, last row (`tech.undecided.licence-advice-hand-over-not-defined`): "no link carries it from Intellectual property support", against Inputs row 3 and open question 4 of the same contract, which name the row.
- `standards-proposal-drafting.md`, Error behaviour: two rows carry "(new, **Proposal**; open register 2, tech2-034)" beside accepted codes on rows not marked *Proposed* (`tech.declined.innovation-not-a-proven-pattern`, `tech.not-ready.binding-teams-not-heard`). I read the rows as decided, because they carry no *Proposed* mark and the codes are accepted; the wording should be cleaned.
- `technical-standards-to-standards-proposed-and-approved-standards.md`, Required row "Standards' decision on the proposal": "by when" is the only *Proposed* part, and it makes two consumed events proposed (above).

## (c) Rows not applied, and why

- **Findings, `shared-vendor-selection/withdraw-vendor-selection`:** "The open note lists only decided points; it should also name these two. Text: open." No text is given, so the open note is unchanged. The operation stays `open: true` and proposed; the marks note names the two points (the *Proposed* part of the output row, and the *Proposed* error row for the withdrawal).
- **Worklist, `tech-architecture-standards-a:113`:** "Open ... no text given here." Applied instead from the consent file, section 1, which completes it (the event fact rename above).
- **Findings, `licence-clearance-record-keeping/record-licence-clearance`, open_note:** the note still says "how advice reaches the record" is open (contract open questions 2 to 4). The findings give new text for the input note and for `open_questions` only, not for this note, so it is unchanged. The draft code `tech.undecided.licence-advice-hand-over-not-defined` still stands behind it.
- **A3 moves that change no mark:** not made (listed above).
- **Kind 1 rows:** every one is carried into `marks/tech-architecture-standards-b.md`. None is withdrawn. Two operations and eight events were added to the proposed list, and two operations left it, as set out above.
- **B15:** no realization note in these 15 files is named by a row, and none names a technology, a vendor or a product. No change.
- **B16, B29:** no row of these points falls on these 15 files.

## (d) Each `open: true` set to `false`

| Operation | Reading | What it cites |
|---|---|---|
| `recommendation-and-adoption-register/record-adoption` | A4: the open note names only settled points. | Who records an adoption: The Board, R-28 (third open register, 10 December 2026), settled in the fourth open register, tech4-048 (a). What makes an adoption count: steward survey, Architecture & Standards 9. The rows and their contracts: fifth open register, tech5-033 A (pt5-027, mgmt5-080). The contract's open questions 2 and 5 say "Decided" and "Settled". Every cited precondition and guarantee is decided and no cited code is draft or on a *Proposed* row. The note's last clause ("the mode is deterministic while a role still calls the operation") is about the mode, which the script notes on every file. |
| `reference-architecture-publication/withdraw-reference-architecture` | A3: the only open point is not the operation's own. | The point was whether the context-map row "observability patterns" also carries the notice to Reliability & observability practices (contract open question 3): a question about a row between domains. It moved to `open_questions` as written, still open, with one sentence saying where it came from. What stays in the note is settled: open register 2, tech2-020; Architecture & Standards 12; tech-049; tech-050; R-50. Nothing else stands against the operation: precondition 6 and guarantee 6 are decided, its inputs and outputs are decided rows, and its one code sits on a decided error row. The findings held it proposed on `open: true` alone. |
