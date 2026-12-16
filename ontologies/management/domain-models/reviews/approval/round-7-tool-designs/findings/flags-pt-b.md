# Round 7 findings: flags-pt-b

Tool designs reviewed: 53. Operations: 196 (flag review only: kinds 5 and 6). Events: not in this list. Other findings: 0.

Reviewer: `bss-data-management-security`. Sources used: the accepted contracts' personal-data cells (`ontologies/product-team/knowledge-catalog/contracts/`), and the accepted policies `privacy-requirements-published-once-for-every-team`, `data-sent-to-a-hosted-ai-provider`, `data-classified-in-four-classes` and `coaching-content-stays-behind-confidentiality-wall` (`ontologies/business-support/knowledge-catalog/policies/`).

How the rows were judged: every row was read from the list. The rows that looked doubtful were checked against the contract's personal-data cell (customer off-boarding, customer onboarding, customer training delivery, customer screening referral, customer terms negotiation, customer need synthesis, deadlock escalation, emergency referral and response, existing knowledge inventory, facilitation and mediation requests, feedback collection and consolidation, feedback loop closure, financial risk reporting, incident intake and reporting, incident response, innovation capture, innovation sharing, key dependency tracking, lead generation, long absence cover, marketing effectiveness analysis, member departure handling, member exchange, member removal from team, member selection and hiring, new account handover, new member onboarding). The other rows were not checked against their contracts.

## Findings
| Operation, event or file id | Kind (1-6) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
|---|---|---|---|

No kind 5 finding: where a contract's personal-data cell is decided, the flag checked equals it. Where the cell is *Proposed* or Open, the flag is not a finding and stays a proposal.

No kind 6 finding: no recorded decision, accepted policy or decided contract term checked is broken by an `ai_agent` value in this list. Where a decided term says a person must act, the value is `none` (for example `pt:operation/deadlock-escalation/hand-over-escalation`, contract guarantee 5).

## Not findings, noted for the record

- `pt:operation/customer-off-boarding/record-off-boarding-complete`: "Confirmation of completion" is marked personal data to the customer and not to the Retirement coordinator. The contract's cell is "Open, as above" (`customer-off-boarding.md`, Outputs), so neither value is decided.
- `pt:operation/innovation-sharing/record-innovation-outcome-and-adoption-report`: "The outcome and credit" is not marked. The contract's cell says "no" (`innovation-sharing.md`, Inputs, "The outcome and credit"), so the flag follows it. Whether a credit names a member is not stated there; the related question is open in `innovation-capture.md` (open question 2).
- `pt:operation/long-absence-cover/*`: `ai_agent: with_person` on facts about a member's absence. What an AI agent may read to propose a cover plan is an open question of the contract (`long-absence-cover.md`, open question 7), so no decision is broken. Privacy requirement 12 (no AI agent reads a TMLU) covers reads by a Management Team member only.
