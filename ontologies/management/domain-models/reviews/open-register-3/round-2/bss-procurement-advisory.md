---
id: mgmt:review/open-register-3-round-2/bss-procurement-advisory
status: draft
owner: Business Support Team
---

# Round 2: bss-procurement-advisory

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-021 | Can live with | candidate (A, both edges redrawn from `bss:capability/vendor-security-requirements`; optional edge stays out) | It is this agent's round-1 answer and `bss-data-management-security` gives the same. The check sits in Security policy & risk (Q-100 (a), C-27 A), so edges that order the check start from there; The Board held the optional edge out (C-31 B). |
| bss3-022 | Can live with A; objection to B as worded | A | Five of the six codes are still cited by kept operations (`vendor-security-requirements.yaml`, `vendor-security-requirements-guidance.yaml`, `data-classification.yaml`, `recruiting-partner-engagement-support.yaml`), and Q-100 retires only codes "cited only by the removed operations". B would leave those errors with no code. What would change my mind: B with a named replacement code (for example a `vendor-assessment` code in Security policy & risk) for each citation it takes out, agreed by `bss-data-management-security`. |
| bss3-023 | Can live with | candidate | Keeps the `mode_reason` already in `graph.yaml`; it states only cited facts (Q-100 (a), C-27 A, C-28 A). |
| bss3-024 | Can live with | candidate | The event and contract keep the signed-off check a conditional input of `request-contract`, never a precondition, so the result stays advice and the team still buys (Procurement Advisory decisions; "enables rather than gates"). The read-only addition lets `read-vendor-check-result` consume it with no second contract. |
| bss3-026 | Can live with | candidate (B) | The reworded note holds in both journeys, and it keeps `precedes`, not `requires`, because a team may name a vendor itself. |
| bss3-034 | Can live with | candidate | Sourcing & purchasing advice needs only the budget line and amount the team chooses to share with its request; nothing passing without the team's agreement fits the team's ownership of its budget and buying. Retiring the code and rewording row 80 changes nothing on this domain's side beyond that. |
| pt3-030 | Can live with | candidate (hold until pt3-077, then the operation and retirement as written) | The renewal side of `renewal-and-exit-advice` is consumed as a conditional input, never a precondition of an order, which matches this domain's advice-only role. Who decides a renewal or exit is a role question (pt3-077, R), not a team question; this agent does not answer it. |

## Cross-team conflicts

None. Within Business Support, bss3-022 is still open between this agent (A) and `bss-data-management-security` (B); it changes no journey stage, capability owner or specification outcome, only which error codes stay defined.
