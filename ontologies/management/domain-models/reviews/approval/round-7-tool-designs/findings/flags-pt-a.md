# Round 7 findings: flags-pt-a

Tool designs reviewed: 44. Operations: 196 (flag review only: kinds 5 and 6). Events: 0. Other findings: 0.

Every row of the list was judged. The contract's personal-data cells were read for the 14 tool designs where a row looked doubtful (automated-testing, backup-and-restore-operation, catalog-error-correction, catalog-version-history, commitment-and-capacity-matching, conflict-of-interest-handling, consensus-decision-making, customer-account-reviews, customer-breach-notice-delivery, customer-contract-register, customer-data-loss-handling, customer-discovery-research, customer-environment-and-data-migration, customer-environment-closure, customer-integration-building). No flag contradicts a decided cell, an accepted policy or a recorded decision.

## Findings
| Operation, event or file id | Kind (1-6) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
|---|---|---|---|

No kind 5 and no kind 6 finding.

## Checked and not flagged

These rows looked doubtful and were confirmed against the record. They need no change.

- `pt:operation/automated-testing/record-test-run`, "Test data" marked personal data while the contract cell reads "no, unless an exception is granted" (contracts/automated-testing.md, Inputs). The mark is kept on purpose: the operation's note cites open register pt-014 (the flag is set false only after Privacy & data protection has reviewed the test data set). Not a contradiction.
- `pt:operation/backup-and-restore-operation/record-backup`, "Production running" marked and "A recorded backup" not marked: both equal the contract (Inputs row 1; Outputs row 1, "the backup itself: yes; the record of it: no").
- `pt:operation/catalog-version-history/record-approved-version`, "Who approved it" not marked: the team with its decision record id, or a role id, never a person's name (contract guarantee 10; R-39).
- `pt:operation/customer-breach-notice-delivery/issue-breach-notice`, "Notice delivered" and "A failed delivery" not marked: equal to the contract (Outputs, "no: names the customer, not a contact").
- `pt:operation/commitment-and-capacity-matching/propose-commitment-match`, `ai_agent: unattended` while it reads members' recorded commitments: the contract leaves what an AI agent may read of a TMLU open (Inputs row 3, *Proposed*; open question 5). Privacy requirement 12 ("no AI agent reads") covers a Management Team member's read of a TMLU only (policies/privacy-requirements-published-once-for-every-team.md, point 12). No decision covers the team's own read, so the value stays a proposal with the mode.
- `pt:operation/conflict-of-interest-handling/*`: the two recording operations are `ai_agent: none`, as contract guarantee 5 requires (no AI agent declares an interest or judges whether a decision stands). The two reads are `with_person` and neither declares nor judges.
- Every `ai_agent: unattended` operation in the 44 files carries `on_behalf_of: required`, as rule 8 of policies/runtime-access-to-a-published-ontology.md requires (an unattended operation acts for a named person).
- Facts whose contract cell is *Proposed* or Open (for example "The service levels promised to each customer", "The handled loss", "The discovery findings", "Technical facts about the customer's systems") were not flagged: no decision settles them.
