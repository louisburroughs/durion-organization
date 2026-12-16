# Round 7 apply worklist: mgmt-team-management-b

Your own rows are in `../findings/mgmt-team-management-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/own-deadlock-handling.yaml`
- `ontologies/management/tools/operations/profit-share-allocation.yaml`
- `ontologies/management/tools/operations/progress-tracking.yaml`
- `ontologies/management/tools/operations/responsibility-allocation.yaml`
- `ontologies/management/tools/operations/responsibility-coverage-review.yaml`
- `ontologies/management/tools/operations/responsibility-deputy-cover.yaml`
- `ontologies/management/tools/operations/team-decision-recording.yaml`
- `ontologies/management/tools/operations/team-hiring-within-procedures.yaml`
- `ontologies/management/tools/operations/team-process-improvement.yaml`
- `ontologies/management/tools/operations/team-risk-reporting.yaml`
- `ontologies/management/tools/operations/team-spending-decisions.yaml`
- `ontologies/management/tools/operations/team-work-planning.yaml`

## `ontologies/management/tools/operations/own-deadlock-handling.yaml`

- `flags-mgmt-c:12` | mgmt:operation/own-deadlock-handling/record-coaching-outcome | 5 | `ontologies/management/knowledge-catalog/contracts/own-deadlock-handling.md`, Outputs, "The outcome of the deadlock" (personal data: "depends on the matter"); `ontologies/management/tools/operations/own-deadlock-handling.yaml`, the same fact in `record-executive-decision`, `hand-over-matter-to-board` and `record-board-answer` (`true`) | Output "The outcome of the deadlock": `personal_data: false` -> `personal_data: true`. The contract's cell is "depends on the matter" (on people and hiring it names people); the file marks the same fact `true` in three other operations. |
- `flags-mgmt-c:13` | mgmt:operation/own-deadlock-handling/request-steps-already-taken | 5 | `ontologies/management/knowledge-catalog/contracts/own-deadlock-handling.md`, Inputs, "The matter without consensus" (personal data: "depends on the matter; yes for a selection (the candidates)"); `own-deadlock-handling.yaml`, the same fact in five other operations (`true`) | Input "The matter without consensus": `personal_data: false` -> `personal_data: true`. Same fact, marked `true` everywhere else in the file. |
