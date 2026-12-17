# Round 7 findings: flags-pt-d

Tool designs reviewed: 44 (flag review only). Operations: 196 (kind 5: 2; kind 6: 0). Events: not in this list. Other findings: 0.

Checked against the accepted contracts' personal-data cells for every row that looked doubtful (the TMLU, sandbox, support, rule review, vendor, rebuild, selection, trade-off, usability and usage files). Every other flag in the list agrees with its contract cell, or the cell is *Proposed* or open and the value stays a proposal.

## Findings
| Operation, event or file id | Kind (1-6) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
|---|---|---|---|
| pt:operation/tmlu-negotiation/request-facilitation | 5 | `ontologies/product-team/knowledge-catalog/contracts/tmlu-negotiation.md`, Inputs, row "The team's request for facilitation" (decided row): "no content of a TMLU; that a named member's negotiation is open is personal data, held in the team" | Input fact "That the team asks Business Support to facilitate a negotiation": `personal_data: false` -> `personal_data: true`. The same operation already marks its output "That the team asks for facilitation of a TMLU negotiation" true. |
| pt:operation/tmlu-review/request-review-facilitation | 5 | `ontologies/product-team/knowledge-catalog/contracts/tmlu-review.md`, Inputs, row "The team's request for facilitation" (decided row): "no content of a TMLU; that a named member's review is open is personal data" | Input fact "That the team asks Business Support to facilitate a review" (`ontologies/product-team/tools/operations/tmlu-review.yaml`, line 162): `personal_data: false` -> `personal_data: true`. The same operation already marks its output "That the team asks for facilitation of a TMLU review" true. |

## Looked at and not flagged (no decision covers the case, or the value agrees)

- `pt:operation/tmlu-review/propose-commitment-comparison`, `ai_agent: with_person`: what an AI agent may read of a TMLU is open (`tmlu-review.md`, open question 6; `tmlu-record-keeping.md`, open question 3), and the comparison is a *Proposed* output row. Not kind 6. The one decided limit is guarantee 9 of `tmlu-review.md` (no AI agent prepares the comparison for a review on a raised removal; steward survey, Management 12): the home agent should check the operation declines in that case (`pt.declined.outside-tmlu-review`).
- `pt:operation/tmlu-record-keeping/check-tmlu-record` and `record-legal-hold`, `ai_agent: with_person`: same open question; they carry no TMLU content. Not flagged.
- `pt:operation/responsibility-allocation/request-emergency-access` and `record-emergency-access-use`, `ai_agent: none`: agrees with `responsibility-allocation.md`, guarantee 7 (never by an AI agent; R-06, R-32). Decided.
- `pt:operation/sandbox-environment-provisioning/issue-sandbox`, "Data for the sandbox" marked true: agrees with the contract row (true unless Privacy & data protection records the set as synthetic or fully de-identified; pt-014).
- `pt:operation/sandbox-environment-provisioning/hand-over-product-material`, "Masked product material, with its masking statement" marked false: the contract cell is "*Proposed:* no (masked by P-14's method; Privacy & data protection to confirm)". No record of that confirmation was found, so the value stays a proposal. Open.
- `pt:operation/support-demand-planning/*`, "Customer support requests" marked false: agrees with `support-demand-planning.md` ("no, as counts").
- `pt:operation/rule-correctness-review/*`, evidence and comparison facts marked true: the contract says "no, once de-identified; otherwise restricted to the review" (guarantee 11). The stricter mark is kept.
- `pt:operation/usability-testing/*` "The usability findings", `pt:operation/usage-analysis/*` "Usage insights", `pt:operation/trade-off-reporting/*` "The options and their consequences", `pt:operation/revenue-and-cost-forecasting/propose-forecast` "The people the work needs", `pt:operation/team-vendor-exit-planning/*` assessment and plan: the contract cells are *Proposed* or open. Values stay proposals.
