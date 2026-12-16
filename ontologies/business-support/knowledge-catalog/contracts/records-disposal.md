---
id: bss:catalog/contract/records-disposal
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/records-disposal
graph_nodes: [bss:capability/records-disposal]
sources: [bss:catalog/capability/records-disposal, bss:catalog/specification/records-disposal, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, bss:catalog/policy/who-may-request-a-legal-hold, bss:catalog/contract/retention-schedule-management, bss:catalog/contract/legal-hold-handling, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-53)", bss:catalog/policy/privacy-requirements-published-once-for-every-team]
---

# Records disposal: capability contract

Promises whoever relies on Durion's records being kept and disposed of by rule that a record is disposed of only once its published retention period has passed, never while a legal hold covers it, by a method the Records manager has approved, with evidence; and that Records management & retention disposes only of what it holds itself, while every other holder carries out its own disposal. Written for one journey: the retirement of an internal system (`mgmt:journey/internal-system-lifecycle`, stage 6).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The records put forward | Which kinds of record are due for disposal, or are held in a system that is to be retired, and who holds them | Records management & retention for what it holds; otherwise the holder. For an internal system: Open, who the holder is and by what hand-over this arrives (open questions 1 and 2) | no (kinds of record and their holder, not the records) | always |
| The published retention period | How long the kind of record is kept | Records management & retention (same subdomain; `bss:capability/retention-schedule-management`). Published for some kinds of record (Retention schedule management; AI agent log retention); none for the rest | no | always |
| The legal holds in force | Whether a hold covers the records | Records management & retention (same subdomain; `bss:capability/legal-hold-handling`) | no | always |
| Privacy requirements for deletion | What the published privacy requirements ask when personal data is deleted | Privacy & data protection, through the Privacy officer (graph; same domain). None is published yet | no | when the records hold personal data |
| *Proposed.* Evidence of disposal from a holder | That a holder outside Records management & retention has disposed of records, and how | The holder. Open: what the evidence is and by what hand-over it arrives (open questions 1 and 5) | Open | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved disposal method | How records of a kind are to be disposed of | Every holder of records of that kind. Open: no context-map row carries it beyond Product Teams' off-boarding data rules (open question 1) | no |
| Whether disposal is allowed | For the records put forward: that the period has passed and no hold covers them, or why not | The holder that asks | no |
| The disposal of records held here | That records Records management & retention held have been disposed of | Records management & retention | Open: depends on the records |
| Evidence of disposal | That disposal took place, of which kinds of record, when and by which method | Held in Records management & retention | no (kinds of record, not their content). Open (open question 5) |

## Preconditions

1. The retention schedule publishes a period for the kind of record (`bss:catalog/contract/retention-schedule-management`, guarantee 1; scenario "Nothing is disposed of on an assumed period"). Not yet true for kinds of record with no published period.
2. The period has passed for the records (scenario "Records are kept until their published period has passed").
3. No legal hold covers the records (`bss:catalog/contract/legal-hold-handling`; scenario "A legal hold suspends disposal").
4. The Records manager has approved the disposal method for the kind of record (scenario "Records held in Records management & retention are disposed of once their period has passed"). Written only for product records (P-53); not yet for other records.
5. For records disposed of here: Records management & retention holds them (scenario "A record held elsewhere is disposed of by its holder").

## Guarantees

1. Records held in Records management & retention whose published period has passed, and that no hold covers, are disposed of by the approved method, and evidence of the disposal is recorded ("Records held in Records management & retention are disposed of once their period has passed").
2. No record is disposed of while a legal hold covers it ("A legal hold suspends disposal").
3. No record is disposed of before its published period has passed; the retirement of the system that holds it is no reason to dispose of it ("Records are kept until their published period has passed").
4. No record is disposed of on an assumed period; the need for a period is raised with the Records manager ("Nothing is disposed of on an assumed period").
5. Records held elsewhere are disposed of by their holder; Records management & retention disposes of nothing it does not hold ("A record held elsewhere is disposed of by its holder"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
6. A disposal method is used only once the Records manager has approved it (graph mode reason, candidate; scenario 1, Given).
7. It sets no retention period and places or lifts no legal hold (entry, Where it sits).
8. Every disposal, here or by a holder, checks again for legal holds at the moment it takes effect, not only when it was planned ("A disposal checks for holds again when it takes effect"; Data Management & Security 14).
9. Wiping workplace equipment is disposal of copies: it is started by the retirement schedule and only once the records on the equipment are preserved; records inside a product are disposed of by a named Product Team capability ("Wiping equipment is disposal of copies, once the records are preserved"; Data Management & Security 14). The Product Team capability is `pt:capability/backup-and-restore-operation` (DevOps) for product records held in production, including backups, after a fresh check for legal holds; a closed customer's data stays in `pt:capability/customer-environment-closure` (open register bss-039, decided 9 December 2026).

## Error behaviour

New codes are proposed in this run; the others exist in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Records are put forward and no period is published for their kind | `bss.not-found.no-retention-period-published` (existing) | Nothing is disposed of (guarantee 4) | Asks for a period to be set |
| The published period has not passed | `bss.not-ready.retention-period-not-passed` (existing) | The records are kept (guarantee 3) | Waits; for a system being retired, see open question 3 |
| A legal hold covers the records | `bss.declined.records-under-legal-hold` (existing) | The records are kept while the hold applies (guarantee 2) | Waits for the hold to be lifted |
| Equipment is to be wiped and the records on it have not been preserved | `bss.not-ready.records-on-equipment-not-preserved` (new) | Nothing is wiped (guarantee 9) | Preserves the records, then wipes under the retirement schedule |
| No disposal method has been approved for the kind of record | `bss.not-ready.disposal-method-not-approved` (new) | Nothing is disposed of by an unapproved method (guarantee 6) | Takes a method to the Records manager for approval |
| *Proposed.* The Records manager declines a proposed disposal method | `bss.declined.disposal-method-not-accepted` (new) | The method is not used; a method already approved still stands | Changes the method and puts it forward again |
| Records management & retention is asked to dispose of records it does not hold | `bss.declined.records-not-held-here` (new) | Nothing is disposed of here; the holder carries the disposal out (guarantee 5) | Takes the disposal to whoever holds the records |
| *Proposed.* The holder of the records cannot be told | `bss.not-found.record-holder-not-identified` (existing) | Nothing is disposed of; nobody is told to dispose | Names the holder, with Data governance & stewardship |
| *Proposed.* Evidence of a disposal is asked for and none is recorded | `bss.not-found.no-disposal-evidence-recorded` (new) | No disposal is stated that is not evidenced | Asks the holder |
| *Proposed.* It cannot be told what evidence a holder returns, or whether it is checked | `bss.undecided.disposal-evidence-from-holder` (new) | Open | Stops and raises the open question (open question 5) |
| *Proposed.* A holder asks for an exception to the method or the period | `bss.undecided.disposal-exception` (new) | No exception is made. Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A system is retired while it holds records that must still be kept, and it is asked where they go | `bss.undecided.kept-records-of-a-retired-system` (new) | The records are not disposed of (guarantees 2 and 3). Open: where they are kept | Stops and raises the open question (open question 3) |
| *Proposed.* The method, the records due or the evidence is to pass to or from a holder that no context-map row links to Records management & retention for it | `bss.undecided.records-disposal-handover-message` (new) | Open | Stops and raises the open question (open question 1) |

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantees 2 and 5; preconditions 1 and 3.
- `bss:catalog/policy/who-may-request-a-legal-hold`: the holds checked under precondition 3 come from the requesters it names.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the input "Privacy requirements for deletion"; this capability sets no privacy requirement.
- *Proposed.* Graph mode reason ("a role approves the disposal method and exceptions"; candidate): guarantee 6. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/internal-system-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/records-disposal` | requires | `bss:capability/retention-schedule-management` | Precondition 1: disposal rests on the published period |
| `bss:capability/records-disposal` | parallel_with | `mgmt:capability/company-software-administration` | Both at stage 6 (retirement and data disposition); no source orders them |
| `bss:capability/records-disposal` | parallel_with | `mgmt:capability/renewal-and-licence-tracking` | Both at stage 6; no source orders them |
| `bss:capability/access-review` | precedes | `bss:capability/records-disposal` | Stage 5 before stage 6 |

## Links

- Capability entry: [`../capabilities/records-disposal.md`](../capabilities/records-disposal.md)
- Specification: [`../specifications/records-disposal.feature`](../specifications/records-disposal.feature)
- Rules: [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md); [`../policies/who-may-request-a-legal-hold.md`](../policies/who-may-request-a-legal-hold.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?" and "Who may request a legal hold?"; Business Support decisions from the steward survey, Data Management & Security 14 (7 December 2026; needs agreement from `pt-product-development` and `mgmt-shared-operations`).
- Cross-domain contracts it relies on: none. No context-map row carries the disposal method, the records due or evidence of disposal between Records management & retention and the Management Team.

## Open questions

1. No context-map row carries the disposal method, the records due or evidence of disposal between Records management & retention and the Management Team or the Technical Team (entry, open question 1). No cross-domain contract was written.
2. Who holds the records in an internal system being retired (entry, open question 2). The holder disposes, so this decides which capability carries the disposal out.
3. Where records that must still be kept go when their system is retired (entry, open question 3).
4. Retention periods are published for some kinds of record (Retention schedule management; AI agent log retention), and a disposal method is written only for product records (P-53); for the rest, preconditions 1 and 4 cannot hold today.
5. What evidence a holder returns, whether it is checked, and whether it can hold personal data (entry, open question 6).
6. What an exception is and who may ask for one (entry, open question 5).
7. Whether a retired system's vendor holds copies and who sees to their disposal (entry, open question 8).
8. Outside law: how records must be destroyed and personal data deleted, and how long the records of a finance system are kept (United States federal and the states involved, which are not listed; then Canada, federal and provincial). The RAG holds minimum retention for employment and payroll records at federal level only.
