---
id: mgmt:domain-model/review/open-register-5/round-1/bss-service-management
status: draft
owner: Business Support Team (Service Management)
---

# Fifth open register, round 1: bss-service-management

Rows that name `bss-service-management` in the README: T bss5-043, P bss5-065, R bss5-070. Rows in sections W and S that name this agent (bss5-013, bss5-024, bss5-009) are not answered here, as the brief asks.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| bss5-043 | Answer | **Capability:** Contract drafting (`bss:capability/contract-drafting`). **Operation (Proposal):** a new command `bss:operation/contract-drafting/report-deal-request-count`, mode deterministic. Once per period, for each team, it counts the deal requests received through `bss:operation/contract-drafting/hand-over-drafting-instruction` (input event `pt:event/opportunity-management/contract-request-and-deal-facts`). Output fact "Count of deal requests", `personal_data: false`, to `bss:subdomain/service-usage-demand-reporting`. It carries the team, the period and the count only: never deal terms, customer names, values or the request's wording (bss4-058 A). It is received by the existing input "Count of deal requests" of `bss:operation/service-usage-recording/record-service-usage`, which needs no change. No event id and no cross-domain contract, because both sides are Business Support domains and nobody asked for one (row note). | The deal request that goes straight to Contract support (bss3-047) is the "contract request and deal facts" that Contract drafting consumes; it is the only Contract support capability that records a team's deal request as such. A deterministic count fits the "count only, by rule" mode of Service usage recording. If `bss-legal` also counts negotiation requests (`hand-over-negotiation-question` in Contract negotiation support), the same count operation should add them, not a second sender. | `bss-legal` (names the sender; owns Contract drafting) |

## P rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| bss5-065 | Options | **A (recommended). Proposal:** Follow the exit-feedback precedent (mgmt4-047). Merging the confidential-service line into the next period's line (bss4-057) sends no reason. A reason goes to Enterprise risk only when the line is withheld: it still does not cover two or more teams with fewer than 5 members after a number of periods that is for The Board to set. The reason gives the periods and "withheld under P-15" only, never a count or a team. A context-map row from Service usage & demand reporting (Team usage reporting) to Enterprise risk, Management Team, follows. **B. Proposal:** P-15 applies to every merge: each time the line is merged into the next period, Team usage reporting sends the reason (the period and "merged under P-15", no count, no team) to Enterprise risk, through the same new context-map row. **C. Proposal:** P-15's reason does not apply: the period merge of bss4-057 is a publication rule of Team usage reporting, not a P-15 suppression, so nothing goes to Enterprise risk and no row is added. | P-15 says "a smaller group is merged or withheld, with the reason sent to Enterprise risk". For exit feedback, already merged across periods, mgmt4-047 sends the reason only when a group is withheld. A keeps the two the same and stops a notice every period. B follows P-15's wording literally. C leaves the line inside Business Support. Under B, the reason alone could show that one small team used a confidential service in that period, which the merge is meant to hide. No figure is proposed; under A the number of periods is The Board's. | `mgmt-risk-compliance` (Enterprise risk, the receiving side); `bss-data-management-security` (privacy of the reason) |

## R rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| bss5-070 | Proposal | **A (recommended). Proposal:** In each team, the role that coordinates Membership & hiring is accountable for giving the member count (a number only, never names): `bss:role/bss-membership-coordinator` (Business Support), `pt:role/membership-coordinator` (Product Team), `tech:role/membership-coordinator` (Technical Team), `mgmt:role/management-membership-steward` (Management Team). Contributing role on the receiving side: `bss:role/service-demand-analyst`, who uses the count only for the small-group rule (yes or no). **B. Proposal:** a new candidate role in each team, "Member count reporter" (id `<team>:role/member-count-reporter`): gives Team usage reporting the team's member count each period, a number only. Use it only if the teams do not want to add this to the membership role. | The membership role in each team already holds member selection, hiring and resignation intake, so it knows the count without a new role. bss4-056 settled that each team's Membership & hiring gives the number. Each team decides its own role; this agent only proposes, and `bss-team-management` leads. | `bss-team-management`; `pt-management`; `tech-team-management`; `mgmt-team-management` |

## Cross-team conflicts

None found. One point to watch: if The Board picks B on bss5-065, check that the reason sent each period does not itself identify a small team. That check belongs to `bss-data-management-security` and `mgmt-risk-compliance`.
