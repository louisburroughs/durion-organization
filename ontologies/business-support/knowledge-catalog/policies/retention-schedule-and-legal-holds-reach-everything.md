---
id: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/records-management-retention, bss:capability/retention-schedule-management]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md]
---

# The retention schedule and legal holds reach everything Durion holds

Draft. Not agreed until a steward approves it.

The retention schedule and legal holds reach everything Durion holds: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. Records management & retention sets the rules, and whoever holds the record carries them out.

Two things follow from the recorded sources:

1. **One schedule, set in one place.** How long a kind of record is kept is set in Records management & retention, whichever team or subdomain holds the record.
2. **The holder carries the rule out.** Keeping a record for its period, and suspending its disposal under a legal hold, is done where the record is held, not in Records management & retention.

This entry states how far the rules reach and where they are set. It sets no period: no retention period is written in the repository (see Open questions).

## Where the rule is recorded

- Business Support domain map, Decisions from review: "How far do legal holds and the retention schedule reach?" "**Everything Durion holds**: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. **Records management & retention** sets the rules and whoever holds the record carries them out." (`ontologies/business-support/domain-models/domain-map.md`).
- The same row in the Management domain map, Decisions from review (`ontologies/management/domain-models/domain-map.md`).
- Business Support domain map, Records management & retention: "The retention schedule and legal holds reach everything Durion holds (customer data inside a product, workplace mail and chat, AI agent logs, team-kept records); whoever holds the record carries out the rule."
- Graph (candidate): `bss:capability/retention-schedule-management`, "Sets and publishes how long each kind of record Durion holds is kept and when it is disposed of ...".

## Why it is a policy, not an invariant

It is a recorded decision about how far Durion's own rules reach and where a responsibility sits. A later decision could change it. It is classified `application-policy`.

## Related rules

- [Employment and payroll records an employer must keep](../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md) (Management Team, draft, external constraint; US federal and Canada federal only): minimum periods the schedule has to respect for those records.
- Who may request a legal hold (Business Support domain map, Decisions from review): Business Support's Legal domain, Disputes & claims and Compliance, each directly; Tax & statutory filings through Compliance. Not yet a catalog entry.

## Open questions

1. No retention period is written anywhere in the repository, for any kind of record.
2. No context-map row carries the retention schedule from Records management & retention to the Management Team or the Technical Team, and the only row to Product Teams is "Data rules for customer off-boarding". How a holder learns the rule is not recorded.
3. How Records management & retention learns that a holder has carried a rule out (evidence of keeping or of disposal) is not recorded.
