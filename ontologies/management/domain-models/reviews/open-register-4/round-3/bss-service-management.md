---
id: mgmt:review/open-register-4-round-3/bss-service-management
status: draft
owner: Business Support Team
---

# Round 3: bss-service-management

11 December 2026. Two items name this agent: bss4-057 and bss4-064 (three contracts).

| Id | Response | Wording | Reason |
| --- | --- | --- | --- |
| bss4-057 | **Can live with** the closing wording. I withdraw my round-2 "Not a team question (P)" on the one-team case. | As worded: "The line is published only when it covers two or more teams with fewer than 5 members. Otherwise it is merged into the next period's line." `bss-coaching-advice`'s points fit with it and I accept them: the counts come only from service request counts (the record of service usage), never from coaching records. | The rule is already The Board's: P-15 (`business-support/domain-models/decisions-steward-survey.md`, line 467) says no group under 5 is reported and a smaller group is "merged or withheld". A line that covers one small team is a group of one, so P-15 already settles the one-team case. The sentence only chooses "merged", one of the two ways P-15 allows, and choosing how the report applies the rule is Service usage & demand reporting's own design. So it is not new rule text and does not need a P row. What stays open is C15, parked: whether P-15's "reason sent to Enterprise risk" also applies when the line is merged. That needs a row from Service usage & demand reporting to Enterprise risk, and only The Board can say it applies. Knock-on for the apply: the outcome of the `team-usage-reporting` specification (when the line is published) and the matching guarantee in the `team-usage-reporting` contract. |
| bss4-064, `bss:contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports` (to the Business Support Team's own budget) | Terms named | `bss:term/service-usage`, `bss:term/usage-report` | Both terms are named in the contract's own "Shared meaning" table (lines 61 to 66), so neither is a guess. They are the same two terms the existing Product Team contract (`bss:contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports`) already links to in the graph. See the Proposal below for a third term on the receiving side. |
| bss4-064, `bss:contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports` (to the Technical Team) | Terms named | `bss:term/service-usage`, `bss:term/usage-report` | They are in the contract's "Shared meaning" table (lines 65 to 70). No term in the Technical glossary fits the receiving side: it has no "operating budget" entry, and `tech:term/budget-position-technical-team` means something else (spending compared with the budget). Whether to add one is for `tech-team-management`, not for me. |
| bss4-064, `bss:contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports` (to the Management Team) | Terms named | `bss:term/service-usage`, `bss:term/usage-report` | They are in the contract's "Shared meaning" table (lines 63 to 68). See the Proposal below for a third term on the receiving side. |

## Proposals

**bss4-064, a receiving-side budget term (optional).** This builds on the existing Product Team usage-report contract, which also links in the graph to the receiver's budget term `pt:term/operating-budget`. To follow that pattern:

- the own-team contract would also link to `bss:term/operating-budget-business-support-team`;
- the Management Team contract would also link to `mgmt:term/operating-budget-of-a-team` (needs agreement from `mgmt-team-management`).

To adopt it, the term must be added to each contract's "Shared meaning" table in the same apply, so that the graph and the contract stay the same. If it is not adopted, the two terms above are enough, and nothing is left open.

## Cross-team conflicts

None new. C15 stays parked in the Business Support domain map's open questions. It changes no journey's stages, no capability's owner and no specification's outcome unless The Board says P-15's "reason to Enterprise risk" applies to the merged line.
