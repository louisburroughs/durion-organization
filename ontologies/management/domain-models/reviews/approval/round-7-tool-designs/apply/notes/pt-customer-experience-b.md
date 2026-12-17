# Round 7 apply notes: pt-customer-experience-b

Files edited: 11 of 12 (`support-demand-planning.yaml` needed no change). After the edits: 50 operations (46 proposed, 4 decided), 12 events (7 proposed, 5 decided).

Decided operations: `incident-intake-and-reporting/issue-emergency-message`, `support-launch-readiness-confirmation/record-support-readiness-checks`, `support-launch-readiness-confirmation/approve-support-launch-readiness`, `support-request-handling/record-resolution`.

Decided events: `emergency-message-approved`, `emergency-closed-for-product-team`, `approved-obligation-advice`, `service-stopped`, `service-resumed`.

## What changed against the findings (the one reading)

- **A6 and A7, read again.** Two events my findings held decided are now proposed, because their contract row is *Proposed* in part beyond the personal-data cell:
  - `pt:event/incident-intake-and-reporting/reported-incident`: `customer-support-to-sre-reported-incidents.md`, Exposed row "The reported incident" ("*Proposed:* confirmed by the Support specialist" in the kind of fact; the whole "when it is available" cell is *Proposed*).
  - `bss:event/credit-and-refund-advice/financial-effect-advice`: Business Support's contract `pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md`, Exposed row "Advice on the financial effect" ("*Proposed:* Service level: Open" in the "when it is available" cell).
- **Other reviewers' rows applied.** `decided-credit-or-refund` (mgmt-finance-investor-relations-b:131), `above-limit-credit-or-refund-requested` and `price-exception-decided` (mgmt-strategy-governance-a:27 and :28) are proposed: each row has a *Proposed* part in its kind of fact. The two published-language events (pt-product-ontology-a:45 and :47) are proposed, as my own findings held.
- **A5.** `support-request-handling/record-resolution` is decided. My findings row marked it "proposed in part only" on two output rows whose only *Proposed* part is the personal-data cell, and on the mode. Every term and code it cites is decided, and its approval follows the mode, which the script notes.
- **A3.** `incident-intake-and-reporting/issue-emergency-message`: the open point (whether delivery is confirmed back) is not the operation's own. It moved to the file's `open_questions`, `open` is `false`, and the operation is decided.
- **A8.** `service-credit-and-refund-decisions/propose-credit-or-refund-decision`, input "Advice on the financial effect": `personal_data: false` -> `true`. The same fact was marked two ways in the file (the consumes entry is `true`). The contract cell is *Proposed* ("flagged yes until decided"), so the flag stays a proposal. The first `open_questions` item was reworded to say so. No flag-review row gave this fix; it follows A8 only.
- **A9.** `user-guide-and-help-content-authoring/notify-content-published`: `ai_agent: unattended` with `on_behalf_of: not_applicable` -> `required`. I found no recorded exception under rule 9 of the runtime-access policy.
- **B35.** The line "The personal-data flags have not been reviewed by Data Management & Security." was replaced by the agreed text in three files (incident intake, renewal management, service credit and refund decisions). In six files a line that gave a reason for a flag and ended "not reviewed by Data Management & Security" keeps its question and now ends "No decision settles this flag; the round 7 review left it a proposal." (ontology-grounded answering, stopped-service customer handling, support issue pattern capture, support performance measurement, support request handling, user guide and help content authoring).

## (a) Changes other files need

- **Assembled files.** `ontologies/product-team/tools/permissions.yaml` and `access-capabilities.yaml` are to be reassembled: `notify-content-published` now has `on_behalf_of: required`, and the input flag above changed. No hand-written description needs a fix from me: I did not read the descriptions (B38), and the seven description rows on my worklist belong to Go-to-Market and Management, not to Customer Experience.
- **Other side of the events I now mark proposed.** The mirror entries should carry the same mark; I edited none of them:
  - `pt:event/incident-intake-and-reporting/reported-incident`, consumed in the Product Team's SRE tool design (pt-product-development).
  - `pt:event/service-credit-and-refund-decisions/decided-credit-or-refund`, consumed in `refund-and-credit-issuance` (mgmt-finance-investor-relations).
  - `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` and `mgmt:event/above-limit-price-decision/price-exception-decided`, in `ontologies/management/tools/operations/above-limit-price-decision.yaml` (mgmt-strategy-governance).
  - `bss:event/credit-and-refund-advice/financial-effect-advice`, emitted in Business Support's credit and refund advice tool design (bss-financial-advisory).
- **Error vocabulary, glossary, graph, context map:** nothing needed from these twelve files. `pt.undecided.support-measures-undefined` is already retired in `ontologies/product-team/knowledge-catalog/contracts/errors.md` (P-39); the file's note now says so.

## (b) Stale text met in accepted contracts (later work; not changed)

- `ontologies/product-team/knowledge-catalog/contracts/customer-success-accounts-to-governance-above-limit-credit-or-refund.md`, Exposed row 1 and Required row 1: the sending and consuming operation names are still marked "*Proposed:*", though both operations exist in the Product Team's tool design and Governance's tool design now mirrors both events. Those two marks are the only reason the two events stay proposed.
- `ontologies/product-team/knowledge-catalog/contracts/customer-support-to-sre-reported-incidents.md`, Exposed row "The reported incident": the *Proposed* parts rest on the mode (the Support specialist's confirmation). Nothing to correct; listed because it alone keeps the event proposed.
- I read the contracts only for the rows these events and operations use, not for stale text in general.

## (c) Rows not applied, and why

- **Findings, last row (flag wording, "Open").** Applied as B35 gives it, not left open.
- **Findings, `reported-incident` among the decided events; `record-resolution` as proposed.** Both superseded by the one reading (above).
- **A3 beyond `issue-emergency-message`.** I did not move the open points of the other operations with `open: true`. Each of them is proposed for another reason (a *Proposed* term or a draft code), so moving the point would not change its mark, and for most the point is the operation's own (an input with no row, a figure, evidence). Where the point is arguably not the operation's own, the note is unchanged and `open` stays `true`: `incident-intake-and-reporting/list-reported-incidents` and `support-request-handling/list-requests` (who may read the record), `support-demand-planning/list-forecasts` (no context-map row to Project management), `stopped-service-customer-handling/notify-stopped-account` (whether customer success acts), `incident-intake-and-reporting/approve-customer-incident-notice` (whether the Customer success partner contacts accounts). This is for whoever checks A3 across domains to confirm.
- **B27, the correction notice.** Open, as my consent file holds: no source names an event id on either side, so no consumes entry was added to `ontology-grounded-answering.yaml`. The input on `list-answers-on-entry` was corrected (`required: open` -> `always`, and its note), as my kind 2 row gives.
- **B27, help-content-currency and customer-training-delivery:** not in this part (list a).
- **B21:** not on my files. `user-guide-and-help-content-authoring/approve-content` cites `pt.undecided.help-content-disclosure-gate`, a different code from `pt.undecided.product-marketing-disclosure-gate`; it stays.
- **B15:** no row gives text for the realization notes of these twelve files; none was changed.
- **Worklist, rows on the assembled files (pt-go-to-market-b:100 to 103, pt-management-a:70 to 72):** none is in the Customer Experience domain; left to their home agents' notes.
- **Comment in `incident-intake-and-reporting.yaml` above the closure event ("Enterprise risk emits the closure"):** a subdomain acts, but no row gives a fix; left.
- **`support-launch-readiness-confirmation/record-support-readiness-checks`, input note "Support's minimum list (open register 3, P-51, draft)":** the word "draft" may be out of date since round 5a accepted the policies; no row gives a fix; left.

## (d) `open: true` set to `false`

- `pt:operation/incident-intake-and-reporting/approve-incident-report` (A4): the note now names only settled points (steward survey, Data Management & Security 5; contract open questions 1 and 7, settled). The operation stays proposed on precondition 2, guarantee 2 and two draft codes.
- `pt:operation/incident-intake-and-reporting/issue-emergency-message` (A3): The Board's answer C-24 (10 December 2026) and open register 3, pt3-037 settle what it does; the confirmation back moved to `open_questions`. The operation is decided.
