---
id: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/records-management-retention, bss:capability/retention-schedule-management]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md, ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md]
---

# The retention schedule and legal holds reach everything Durion holds

The retention schedule and legal holds reach everything Durion holds: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. Records management & retention sets the rules, and whoever holds the record carries them out.

Two things follow from the recorded sources:

1. **One schedule, set in one place.** How long a kind of record is kept is set in Records management & retention, whichever team or subdomain holds the record.
2. **The holder carries the rule out.** Keeping a record for its period, and suspending its disposal under a legal hold, is done where the record is held, not in Records management & retention. The Board applied this to particular records on 11 December 2026 (fourth open register): a hold placed through Records management & retention pauses deletion of raw feedback on Technical talent practices (P-28) and overrides disposal of a declined-placement record, which is kept unchanged until the hold is lifted (P-29); the periods P-18 and P-20 carry the same hold check in their own wording. The fifth open register (11 December 2026, bss5-053) added feedback on people-practice materials: a hold pauses the deletion of each held piece.

This entry states how far the rules reach and where they are set. It sets no period itself; the periods The Board has set are listed in Retention schedule management (see Open questions).

## Where the rule is recorded

- Business Support domain map, Decisions from review: "How far do legal holds and the retention schedule reach?" "**Everything Durion holds**: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. **Records management & retention** sets the rules and whoever holds the record carries them out." (`ontologies/business-support/domain-models/domain-map.md`).
- The same row in the Management domain map, Decisions from review (`ontologies/management/domain-models/domain-map.md`).
- Business Support domain map, Records management & retention: "The retention schedule and legal holds reach everything Durion holds (customer data inside a product, workplace mail and chat, AI agent logs, team-kept records); whoever holds the record carries out the rule."
- Graph (candidate): `bss:capability/retention-schedule-management`, "Sets and publishes how long each kind of record Durion holds is kept and when it is disposed of ...".

## Why it is a policy, not an invariant

It is a recorded decision about how far Durion's own rules reach and where a responsibility sits. A later decision could change it. It is classified `application-policy`.

## Related rules

- [Employment and payroll records an employer must keep](../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md) (Management Team, draft, external constraint; US federal and Canada federal only): minimum periods the schedule has to respect for those records.
- [Who may request a legal hold](who-may-request-a-legal-hold.md) (Business Support Team): Business Support's Legal domain, Disputes & claims and Compliance, each directly; Tax & statutory filings through Compliance.
- [AI agent log retention](ai-agent-log-retention.md) (Business Support Team): the periods for AI agent logs (The Board, 14 December 2026): decision logs 13 months, allowed request text 30 days, security-incident logs their own period of at least 2 years; in a Product Team, SRE keeps and disposes of them.

## Open questions

1. **Settled in part.** Periods for some kinds of record were set by The Board in the third open register (10 December 2026) and the fourth (11 December 2026), among them a Business Support TMLU record (P-20, bss4-074: as P-29 for the Management Team, 3 years after the member leaves or a new TMLU replaces it, unless a legal hold applies) and an unaccepted customer environment (P-18, bss4-072). The fifth open register (11 December 2026) added the research-records entry the Product Team cites (pt5-064), the hold pause on feedback deletion (bss5-053), retired reference material (P-15, figure for The Board to set), revised and Technical TMLU records (P-17, P-24) and the hold-until-research rule for retired sandbox records (P-20). They are listed in [Retention schedule management](../capabilities/retention-schedule-management.md), Exceptions. The periods for AI agent logs were set on 14 December 2026 in [AI agent log retention](ai-agent-log-retention.md). None is yet published as a schedule entry approved by the Records manager, and every other kind of record still has no period.
2. No context-map row carries the retention schedule from Records management & retention to the Management Team or the Technical Team, and the only row to Product Teams is "Data rules for customer off-boarding". How a holder learns the rule is not recorded.
3. How Records management & retention learns that a holder has carried a rule out (evidence of keeping or of disposal) is not recorded.
