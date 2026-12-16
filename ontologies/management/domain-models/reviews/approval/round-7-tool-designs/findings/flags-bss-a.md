# Round 7 findings: flags-bss-a

Tool designs reviewed: 50 (the last, ip-assignment-preparation, in part). Operations: 200 (flag review only: kinds 5 and 6). Events: 0. Other findings: 2 (kind 5: 2; kind 6: 0).

How the review was done: every row of the list was read. Where a row looked wrong, the operations file and the accepted contract's personal-data cell were opened (about 60 facts in 22 contracts). In all but the two rows below, the flag equals the contract's cell, or the cell is open and the operations file says so in a note.

## Findings
| Operation, event or file id | Kind (1-6) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
|---|---|---|---|
| bss:operation/delegated-contract-signing/read-signing-record | 5 | `ontologies/business-support/knowledge-catalog/contracts/delegated-contract-signing.md`, Outputs, row "The record of the signing": Personal data "yes: who signed" (a decided row; bss2-027). `ontologies/business-support/tools/operations/delegated-contract-signing.yaml`, the operation's input "The record of the signing" | The input is the same record the operation returns, which is marked personal data. Input fact "The record of the signing": `personal_data: false` -> `personal_data: true` |
| bss:operation/budget-to-actuals-tracking/record-spend-divergence | 5 | `ontologies/business-support/knowledge-catalog/contracts/budget-to-actuals-tracking.md`, Outputs, row "The comparison": Personal data "*Proposed:* Open; flagged yes until decided (entry, open question 8)". `ontologies/business-support/tools/operations/budget-to-actuals-tracking.yaml`, the operation's input "How the team's reported spend stands against its operating budget for the period the report covers" | The same fact is marked personal data where `record-budget-comparison` and `read-budget-comparison` return it, and not marked here. Input fact: `personal_data: false` -> `personal_data: true`, until entry open question 8 is decided. The contract cell is itself *Proposed*, so this flag stays a proposal with it; the fix only makes the file agree with itself and with the cell |

## Checked and not flagged

- **AI working with a person on what is said in coaching or a facilitated discussion** (`bss:operation/individual-management-coaching/propose-session-plan`, `bss:operation/consensus-facilitation/propose-discussion-plan`, both `ai_agent: with_person`, both reading a fact marked personal data). No recorded decision says what AI may be given of what is said in coaching: `ontologies/business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md`, open question 3. The value stays a proposal with the mode.
- **"A person asks and AI may only draft"** (steward survey, Coaching & Advice 4): the operations that record a request for coaching or facilitation are `ai_agent: none` or record only the receipt, and say the request itself is the team's own operation. No break.
- **"No AI agent reads" a member's TMLU** (privacy requirements, point 12): no operation in this list reads a TMLU.
- **Personal-data cells that are open in the contract** (for example the recorded owner and steward of a data asset, the breach decision for the affected team, the case handed to security operations when a loss has a security cause): the operations files mark them not personal data. No decision covers them, so they are not flagged.
