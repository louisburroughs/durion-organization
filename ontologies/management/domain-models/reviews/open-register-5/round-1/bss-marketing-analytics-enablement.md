---
id: mgmt:domain-model/review/open-register-5/round-1/bss-marketing-analytics-enablement
status: draft
owner: Business Support Team, Marketing & Analytics Enablement
---

# Round 1: bss-marketing-analytics-enablement

Rows that name this agent in `README.md`: T bss5-034 to bss5-039, P bss5-064. No R row names this agent.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| bss5-034 | Stand aside | None from this domain. | The re-identification check of a coaching pattern sits between the coach (`anonymised-pattern-sharing`), Kaizen and gemba walk organization (Team & individual coaching) and Data protection impact checks. None of the options is a capability of Marketing methods & training or Business analytics methods & training, and neither the capability entry nor the contract of `anonymised-pattern-sharing` names this domain. | - |
| bss5-035 | Stand aside | None from this domain. | How a walk receives a pattern is an operation of Kaizen and gemba walk organization (Coaching & Advice). This domain's methods and training do not take or pass patterns. | - |
| bss5-036 | Answer: A | Yes. Records management & retention covers the archive of retired methods, templates and training offers: its retention schedule sets how long the archive keeps an item, and the owning subdomain (Marketing methods & training, Business analytics methods & training) holds the archive and carries out the rule. Only the retention note of the withdraw and read-archived operations changes, to point to the retention schedule (as bss4-053 foresaw). | The domain map already says the retention schedule "reaches everything Durion holds ... whoever holds the record carries out the rule" (`business-support/domain-models/domain-map.md`, Records management & retention row and decision "How far do legal holds and the retention schedule reach?"). Option B would make this domain set a retention rule, which is not its job. | `bss-data-management-security` |
| bss5-037 | Answer: A | Add the pair to `business-support/tools/operations/reporting-standards-definition.yaml`: **Proposal** `withdraw-retired-standard` (command; moves a retired reporting standard to the archive when its 90-day notice period ends; the Analytics methods steward confirms before effect) and **Proposal** `read-archived-standard` (read-only query; no request, no approval; same callers as the existing read of a published standard; reuses `bss.not-found.no-reporting-standard-published`). Add the matching output row, guarantee and two scenarios to the contract and specification, as was done for the five tool designs in apply-4. | The capability entry already says a retired standard "goes to the archive" after 90 days (P-02, bss3-050; `knowledge-catalog/capabilities/reporting-standards-definition.md`), but no operation does the move or reads the archive. The same lifecycle should have the same operations. A standard that Standards has approved for company-wide reporting stays under its own open question (Marketing & Analytics Enablement 10); this answer does not change it. | None |
| bss5-038 | Answer: A | Keep the steward's confirmation before effect on every withdraw operation. No `deterministic` secondary mode is added. | The capabilities are AI-led and human-approved in the graph, and no source asks for a move with no confirmation. The confirmation is one step a quarter or less per item, so it costs little. | None |
| bss5-039 | Answer: A | Add `bss.not-ready.notice-period-not-ended` (wording: "The item's 90-day notice period has not ended; it stays readable, marked retired, until then.") to every withdraw operation of this domain: the five in bss4-035 and bss4-053, and `withdraw-retired-standard` if bss5-037 A is taken. | Without the code the 90-day rule (P-02) is only a note, and a tool could move an item early. `bss.not-ready.` is the category already used for a request made before its time. | `steward-business-support` |

## P rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| bss5-064 | Options | **A (recommended). Proposal:** The archive keeps a retired method, template, training offer or reporting standard for the period that Records management & retention's retention schedule sets for reference material; the figure is for The Board to set. **B. Proposal:** The archive keeps a retired item for as long as any published method, template, standard or training offer still refers to it, then for a further period that is for The Board to set. **C. Proposal:** Decide later, when the retention schedule exists and the archive's size and use are known. | No source in the repository or the allow-listed sources gives a figure, so none is written. A follows bss5-036 A, so the period sits in one schedule with the other records. Needs evidence only if a retired training offer is also kept as proof that someone took required training; that proof is a training record, not an archived offer, and its period would come from law (US first, then Canada), not from this row. | `bss-data-management-security` |

## R rows

None name this agent.

## Cross-team conflicts

None.
