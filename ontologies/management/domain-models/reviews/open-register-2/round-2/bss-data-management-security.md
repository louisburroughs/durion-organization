---
id: mgmt:domain-model/review/open-register-2/round-2/bss-data-management-security
status: draft
owner: Business Support Team (Data Management & Security)
---

# Round 2: bss-data-management-security

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss2-060 | Can live with | candidate | It matches my round-1 answer. Naming `work-to-commitment-matching` as the place the agent proposes matches, reading through `read-commitment-facts` of `tmlu-record-keeping`, is correct. The access grant limited to that one operation and recorded in Identity & access management is the safeguard my side needs. |
| mgmt2-014 | Can live with | candidate | It is my round-1 Option B, word for word on the hold re-check (open register mgmt-032; Conflict 25). The hand to `workplace-leaver-recovery` with its hold-check stage keeps the retention schedule and legal holds reaching the leaver's records (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`). |
| mgmt2-027 | Can live with | candidate (Option A) | Governance has now confirmed it, which was the only thing my round-1 answer waited for. Adding Corporate records keeping to the Management holder list completes FINAL-SET bss-059 on Governance's side. |
| mgmt2-034 | Can live with | candidate | The legal hold route and the `requires` edge to `bss:capability/legal-hold-handling` match my answer. My restricted-repository addition stays labelled a **Proposal** for the steward to adopt or drop. The holder gap for Accounting & financial reporting is under Cross-team conflicts, not a condition here. |
| mgmt2-064 | Can live with | candidate | It is Option B for all three agents, and the facts each one lists are compatible with a narrow grant. My condition is met by "never its content", a person accountable (guarantee 8) and other operations staying `ai_agent: none`. The access grant should list exactly the facts that are finally agreed. |
| bss2-011 | Can live with | candidate (Option A) | It is my round-1 answer as merged with `mgmt-shared-operations`. Approval before effect is limited to the FINAL-SET bss-078 kinds of change. |
| bss2-014 | Can live with | candidate (Option B) | There are two stores, each with one named holder, which reconciles FINAL-SET bss-061 with Conflict 24 and FINAL-SET pt-010. If the stores were read as one, the two decisions would name different holders (see Cross-team conflicts). |
| tech2-049 | Can live with | candidate | Recruiting and withdrawal sit with the hosting Product Team under `research-privacy-safeguards`, and only de-identified findings are kept, which fits Privacy & data protection. What happens to records already made when someone withdraws is policy content, so it is not answered here. Not a team question (P) for that rule. |
| tech2-052 | Can live with | B (also A) | Both options agree on the scope (FINAL-SET bss-078) and on "fields that cross, not a storage format". `tech-knowledge-engineering`'s field list for a comparison is enough for this contract. Classification and the personal-data marking stay in the data catalog entry itself, so I do not need them listed in this contract. |
| tech2-063 | Can live with | candidate (Option A) | It is my round-1 answer for `bss:journey/vulnerability-remediation`: a `hands_to` into `bss:journey/security-incident-response`, with no branch. The discrimination case is left to its owners. |
| pt2-001 | Can live with | B (also A) | `requires` states the dependency more strongly than `precedes`: delivery rests on the notice Privacy & data protection approved. That edge already ties the capability to my side, so the extra `relates_to` is not needed. Knock-on on my side: the older Business Support edge `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling` should be retired once this edge is drawn. |
| pt2-019 | Can live with | B, adding one clause | Wording I need added to B: "and returns 'notice delivered' for each customer to Privacy & data protection for the breach record". A breach record must show that notification was completed, not only that a delivery failed. Without the clause I would object. The record of delivery falls under the retention schedule and legal holds by the existing policy, so B does not need to say so. |
| pt2-047 | Can live with | B (also A) | "Whoever holds the record carries out the rule" (domain map, Records management & retention), and SRE holds the agent's trail. B already has the hold check, the published period and the SRE approval (contract preconditions 2 to 4, guarantees 3 to 5). Evidence of disposal still goes to `bss:capability/records-disposal`, as for every other holder (that contract's open question 5, still open). |

## Cross-team conflicts

- **mgmt2-034** (kept from round 1). FINAL-SET bss-059 lists Workplace technology & support and Procurement as the Management hold-notice holders, with Corporate records keeping (now mgmt2-027) and Human Resources pending. It does not name Accounting & financial reporting, which holds the financial records an investigation of the Financial controller must preserve. For `mgmt-finance-investor-relations` and `mgmt-strategy-governance`. It would change a specification's outcome: whether the hold in `legal-hold-handling` reaches those records through a named holder. Not resolved here.
- **bss2-014.** If The Board reads FINAL-SET bss-061 and Conflict 24 / FINAL-SET pt-010 as one store, the two decisions name different holders. Option B avoids the conflict. Not resolved here.
