# Round 7 apply notes: bss-legal

21 tool designs. 20 files edited; `licence-clearance-recording.yaml` had no row and is unchanged. No operation or event was removed or added. After the edits: 101 operations, 94 proposed and 7 decided; 20 events, 7 proposed and 13 decided.

The seven decided operations: `ip-assignment-preparation/read-prepared-ip-assignment` (as in the findings; read again under A6, its input and output rows and its code are decided), and six read operations made decided under A3 (section d).

The seven proposed events: `vendor-contract-facts`, `research-agreement-requested` (both in contract-drafting), `unclear-licence-terms-referred`, `prepared-ip-assignment-for-approval`, `prepared-ip-registration-for-approval`, `register-version-published`, `contract-above-delegated-limit`. `vendor-contract-facts` is new against the findings: the contract between domains marks when the facts pass as *Proposed* (Exposed row 1), which follows A6 (worklist row `bss-procurement-advisory:31`).

## (a) Changes other files need

**Assembled files (not edited; exact old -> new text).**

- `ontologies/business-support/tools/permissions.yaml`, `bss:permission/legal-obligation-tracking/propose-obligation-view-change`, description: "draft a change to the view of Durion's legal obligations and put it before the Regulatory advisor; nothing changes by it." -> "state an assessed change in the law for Compliance and put it before the Regulatory advisor; nothing changes by it."
- Same file, `bss:permission/legal-obligation-tracking/approve-obligation-view-change`, description: "approve a change to the view of Durion's legal obligations, so that it stands and is passed to Compliance, Privacy & data protection and Contract support; never an AI agent." -> "approve an assessed change in the law, so that it is passed to Compliance and, for a template's regulatory terms, to Contract support; never an AI agent."
- `ontologies/business-support/tools/access-capabilities.yaml`, `bss:access/legal-obligation-tracking`, description: "recording its assessment, bringing the view up to date and approving each change so that Compliance, privacy and contract work receive it." -> "recording its assessment and approving each assessed change so that it is passed to Compliance and, for a template's regulatory terms, to Contract support."
- Same file, `bss:access/contract-obligations-contribution`, description: "helping draft the change to the view and reading the approved view when revising templates." -> "and helping state the assessed change for Compliance."
- The descriptions were searched for stale terms, not read one by one (B38).
- The other rows under "Rows on your team's assembled files" in the worklist are outside the Legal domain; none is noted here.
- Flags changed in the operations files change the assembled permissions' personal-data marks on regeneration: `delegated-contract-signing/read-signing-record` (input), `ip-recording/record-ip-asset` and `check-ip-asset-origin` (input "The asset's origin"), `ip-registration-preparation/hand-over-ip-registration-instruction` (input "The IP record entry for the asset"), `legal-hold-requests/request-hold-lifting` (output "The record of requests made"), `off-boarding-process-development/record-off-boarding-feedback` (input), and the consumed event `research-agreement-requested` in `contract-drafting.yaml` (`false` -> `true`).

**Error vocabulary.**

- `ontologies/management/knowledge-catalog/contracts/errors.md`: `mgmt.undecided.ip-record-holder` is retired; `ip-assignment-preparation/hand-over-ip-assignment-instruction` no longer cites it. Nothing to change there if it is already marked retired.
- `ontologies/business-support/knowledge-catalog/contracts/errors.md`: `bss.not-permitted.lifting-hold-placed-by-another-requester` (accepted) is now cited by `legal-hold-requests/request-hold-lifting`. No text change needed.
- Codes still to be defined, named in the tool designs and left as they stand (no text in the record): a missing screening result (contract-drafting, precondition 7); a case question once outside counsel is instructed (dispute-case-support); a filing that waits for an executed assignment (ip-registration-preparation); a template held for a law change (contract-template-maintenance, precondition 5); the firm standing in for the roles (outside-counsel-engagement, Legal 17); no compliant alternative found (compliant-path-design).

**Other side of an event (not my files).**

- `ontologies/technical/tools/operations/research-partnership-coordination.yaml`, event `tech:event/research-partnership-coordination/research-agreement-requested`: `personal_data: false` -> `personal_data: true` (B23; Data Management & Security's consent, A8). Needs agreement from `tech-experimentation-innovation`.
- `bss:event/purchase-requirements-definition/vendor-contract-facts` is marked proposed on this side; the emitting side (`purchase-requirements-definition.yaml`, `bss-procurement-advisory`) should carry the same mark.
- `pt:event/opportunity-management/contract-request-and-deal-facts` is left decided on this side (A5: the only open part of the Required row is its personal-data cell). The emitting side (`opportunity-management.yaml`, `pt-go-to-market`) listed it as kind 1; the two sides should carry the same mark.

**Glossary, graph, context map.** None.

## (b) Stale text in accepted contracts and entries (later work; not changed)

- `business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md`, Required row "The contract request and the deal facts": the personal-data cell reads "Open, as above" with no *Proposed* mark (worklist row `pt-go-to-market-b:35`). The same holds for the Inputs and Outputs rows of `contract-drafting.md` ("Open, as above").
- `business-support/knowledge-catalog/contracts/contract-drafting.md`, Error behaviour, row "The party's screening result is not on record", and `regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md`, Error behaviour, last row: both read "Code needed: see the survey knock-on notes for `bss-legal`, Pass 2", a working remark that names an agent.
- `business-support/knowledge-catalog/contracts/legal-obligation-tracking.md`: the code `bss.declined.obligation-view-change-not-accepted` and the fact "The proposed change to the view" still name the retired "view" (Legal 14).
- `business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests.md`, Shared meaning, "Lifting of a hold": "the glossary may still say it is not defined beyond the Legal domain (for the steward)".
- `business-support/knowledge-catalog/contracts/ip-recording.md`, Outputs, "The IP record entry": a bare "Open" personal-data cell beside the Inputs cell "Open: yes if it names a person"; the flag on the output was not changed (A8).
- The realization notes of 15 of these files say the outside expert is "instructed through Business Support Legal". B15 gives new text only for the four Finance notes; these were left as they stand.

## (c) Rows not applied, and why

- Findings row 118 (`legal-obligation-tracking`: the operation ids, one fact and one code still say "view"): open; the record gives no new names. Nothing changed.
- Worklist row `mgmt-shared-operations-b:51` (`bss:event/contract-drafting/shared-vendor-contract-draft` names `record-shared-vendor-contract` on the consuming side): open, no text given; the fix, if any, is on the Management side. Nothing changed here; the event stays decided on this side (its row in the contract between domains is decided).
- Worklist row `pt-go-to-market-b:35`: no change (A8, bare "Open" cell); see (a) and (b).
- Worklist row `flags-bss-b:13`, second part (output "The IP record entry" of `ip-recording/record-ip-asset`): a bare "Open" cell; no change (A8).
- Findings row 56 says "three places" for "holder of the Contract support signing role"; the file held two (the purpose of `hand-over-to-another-signatory`, the `when_to_use` of `decline-within-limit-signature`). Both are changed.
- Findings row 26 (personal data of `research-agreement-requested`) was "open" in the findings; Data Management & Security's consent on B23 settles it as `true`, and it is applied in `contract-drafting.yaml`.
- Findings rows 70, 88 and 154 needed another agent's agreement; `mgmt-strategy-governance` and `mgmt-risk-compliance` consented (B23), and the rows are applied. Row 154's text now stands in the open questions of `trade-compliance-advice.yaml`, because the operation's note moved there (section d).
- B35, wording of my own choice where the line was neither of the two shapes CHANGES gives:
  - Eleven lines of the form "Facts are marked personal data because ...; to be reviewed by Data Management & Security.": the reason is kept and the last clause is replaced by the B35 sentence in full.
  - `compliant-path-design.yaml`, `legal-constraint-explanation.yaml`, `ip-recording.yaml`, `ip-registration-preparation.yaml`: the line waits on an open cell, so the open question is kept and the reason reads "No decision settles this flag; the round 7 review left it a proposal." In the two IP files the line also says which fact is now marked `true`, since the old sentence ("marked as holding no personal data", "marked false") was no longer true after the flag fix. That added clause describes the edit; it rests on no other source.
- A3 was applied only where the move changes the outcome (section d). Operations that stay proposed for another reason (a draft code, a *Proposed* term or row) keep `open: true` and their notes as they were, though some of those notes also name points that are not the operation's own. They were not re-sorted.
- A9: no operation in these files has `ai_agent: unattended` with `on_behalf_of: not_applicable`. Nothing to fix.
- B22: no "Approved review outcome" fact in these files. `register-version-published` is marked proposed in `legal-awareness-training.yaml` (no file change).

## (d) Each `open: true` set to `false`

**A3 (the open point is not the operation's own; moved to the file's `open_questions`; the operation is then decided).** In each, the cited preconditions and guarantees, the input and output rows and the error code are decided in the accepted contract.

| Operation | Point moved | Why it is not the operation's own |
|---|---|---|
| `contract-drafting/read-contract-draft` | Which roles of the other requesting teams may read a draft; who may read a sale's draft (entry open question 11) | Who else may read |
| `contract-ending-and-transfer-support/read-contract-ending-documents` | Which roles may read the documents of a sale negotiated in confidence | Who else may read |
| `contract-obligation-advice/read-obligation-advice` | Which roles may read advice on a contract that is not their team's | Who else may read |
| `legal-constraint-explanation/read-legal-explanation` | Which roles of the other journeys' teams may read; who may read an explanation that holds personal data (contract open question 5) | Who else may read |
| `open-source-licence-advice/read-licence-advice` | Which roles of the other journeys' teams may read; whether one team may read advice given to another | Who else may read |
| `trade-compliance-advice/read-trade-advice` | No context-map row carries the advice to the readers outside Business Support (contract open question 1); whether the Trade compliance officer reads it | A missing contract between domains; who else may read |

These six were proposed in the findings on `open: true` alone. They were not put to the other agents as decided in the consent rounds; A3 as confirmed is the only ground. Two of them (`open-source-licence-advice/read-licence-advice`, `trade-compliance-advice/read-trade-advice`) still write their receiver as `to: "open"`, because no context-map row names it. If that is read as the operation's own point, they go back to proposed and `open: true`.

**A4 (the note names only settled points; the operation stays proposed for another reason).**

| Operation | Decision cited | Still proposed because |
|---|---|---|
| `delegated-contract-signing/hand-over-to-another-signatory` | The Board, R-02 (bss3-070): the Delegated contract signatory signs; bss2-026: the return when no listed holder can sign | Draft code `bss.not-found.no-signature-routing-result` |
| `legal-hold-requests/request-hold-lifting` | Data Management & Security 13; open register bss-048: the row carries a request to lift, by the requester that placed the hold | Guarantee 7 is *Proposed*; two draft codes |
