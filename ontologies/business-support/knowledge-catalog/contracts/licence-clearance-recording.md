---
id: bss:catalog/contract/licence-clearance-recording
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/licence-clearance-recording
graph_nodes: [bss:capability/licence-clearance-recording]
sources: [bss:catalog/capability/licence-clearance-recording, bss:catalog/specification/licence-clearance-recording, bss:catalog/contract/open-source-licence-advice, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/technical/domain-models/domain-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)", "ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7)", "ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)"]
---

# Licence clearance recording: capability contract

Promises a team that asked for licence advice on a component that the third-party expert service's advice is kept as a licence clearance record, so the team can show later how the component was cleared; and promises that the record adds no judgement, approves nothing and changes no other team's record. It sits in Intellectual property support.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The licence advice | What the licence terms allow and require for the intended use, the jurisdiction of each legal point and any point left open, as the third-party expert service gave it | Intellectual property support (`bss:capability/open-source-licence-advice`) | no. Open where the licensor is one person (entry, open question 7) | always |
| The licence question | The component, the licence terms it is offered under and the use the team intends | Intellectual property support (`bss:capability/open-source-licence-advice`, as the team stated it) | no | always |
| The team that asked | Which team asked for the advice, never a person | Intellectual property support (`bss:capability/open-source-licence-advice`) | no | always |
| The team's decision on the component | Whether the team used, shipped or did not use the component | Open (entry, open question 3) | no | open |
| The retention schedule and any legal hold | How long a clearance record is kept, and whether a legal hold covers it | Records management & retention: legal hold handling notifies every holder, and each disposal checks for holds again when it takes effect (Data Management & Security 14). The row inside Business Support that carries the notice to Intellectual property support is listed for the context map (second open register, confirmation 16) | no | when a record is to be disposed of |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The licence clearance record | The licence question, the team that asked, the licence advice and when it was recorded | Intellectual property support | no. Open as above |
| A clearance record shown | The record for a component and an intended use | The team that asked. Open: no context-map row carries it to a Product Team or the Technical Team (entry, open question 4) | no |
| That a record has been disposed of | The record no longer held, once its period has passed and no legal hold covers it | Intellectual property support | no |

## Preconditions

1. The third-party expert service has given licence advice on the component and it has been passed to the team that asked (`bss:capability/open-source-licence-advice`, guarantees 1 and 2; scenario "Licence advice is recorded as a clearance when it is received").
2. The licence question the advice answers (component, licence terms, intended use) and the team that asked are known (`bss:catalog/contract/open-source-licence-advice`, Inputs; scenario "Licence advice is recorded as a clearance when it is received").
3. For disposal: the retention schedule sets a period for clearance records and that period has passed (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`). Open: no period is set.

## Guarantees

1. Each piece of licence advice the service gave and that was passed to a team is held as a licence clearance record with its question and the team that asked (scenario "Licence advice is recorded as a clearance when it is received").
2. The team that asked can be shown the record for a component and use later (scenario "A team shows later how a component was cleared"). Who else may be shown it is open.
3. Only the service's advice is recorded. Where it gave none, no record is made and nothing is recorded in its place; no judgement is added to the advice (scenarios "No clearance is recorded where the service gave no advice" and "Licence advice is recorded as a clearance when it is received"; `bss:catalog/policy/legal-advice-from-third-party-expert-service`).
4. A record approves and refuses nothing, and changes neither a Product Team's record of the components its product ships nor the Technical Team's register of what it has recommended and who adopted it (scenario "A clearance record approves nothing and changes no other record").
5. No record is disposed of while a legal hold covers it, or before the period the retention schedule sets has passed (scenario "A legal hold keeps a clearance record"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
6. This record is made on receipt of the advice and is authoritative on the licence for a component; the Technical Team's component licence record holds the sourcing decision and points to it. The two are linked by component and neither changes the other (Procurement Advisory 6; Architecture & Standards 7 and 8; scenario "The two licence records are linked by component, and this one is authoritative on the licence").

## Error behaviour

Four codes exist in `errors.md`; the others are new and proposed in this run.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A clearance is to be recorded and the service has given no advice on that question | `bss.not-found.no-licence-advice-given` (existing) | No record is made and nothing is recorded in its place (guarantee 3) | Waits for the service's advice |
| The component, its licence terms, the intended use or the team that asked is not known | `bss.not-ready.licence-clearance-question-not-known` | No record is made. *Proposed shape:* no scenario covers it | Supplies the licence question from Open-source licence advice, then records again |
| No clearance record is held for the component and use looked for | `bss.not-found.licence-clearance-record-not-found` | Nothing is shown in its place | Asks for licence advice, or looks for the right component and use |
| A record is asked to stand as approval or refusal of a component's use | `bss.declined.licence-advice-is-not-approval` (existing) | The use is neither approved nor refused; the record stands (guarantee 4) | Decides itself, or takes the build-or-buy position where it sits |
| A legal hold covers the record | `bss.declined.records-under-legal-hold` (existing) | The record is kept (guarantee 5) | Waits for Records management & retention to lift the hold |
| The period for the record has not passed | `bss.not-ready.retention-period-not-passed` (existing) | The record is kept (guarantee 5) | Waits |
| The retention schedule sets no period for clearance records | `bss.undecided.licence-clearance-record-retention-period` | The record is kept | Stops and raises the open question (entry, open question 5) |
| The team's decision on the component is to be recorded | `bss.undecided.team-decision-in-licence-clearance-record` | Only the advice is recorded | Stops and raises the open question (entry, open question 3) |
| A role other than the team that asked looks for a record | `bss.undecided.licence-clearance-record-access` | Nothing is shown | Stops and raises the open question (entry, open question 4) |
| A record is to cross to a Product Team's or the Technical Team's subdomain and no agreed message carries it | `bss.undecided.licence-advice-handover-message` (existing) | Nothing crosses | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 1 and guarantee 3.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3, guarantee 5 and the legal-hold and retention errors.
- Business Support context map, design principles ("Enable, don't gate"): guarantee 4. Not a catalog rule.
- Product Team, Technical and Management domain maps, Decisions from review (who records the components a product ships; the Technical Team's register): guarantee 4. Not a catalog rule in this catalog.

## Related capabilities

Only edges to capabilities of `tech:journey/build-or-buy-decision`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/licence-clearance-recording` | requires | `bss:capability/open-source-licence-advice` | Precondition 1 holds only because the advice was given and passed on (graph description; Open-source licence advice contract, "Keeping the advice as a record of clearance ... sits in" this capability) |
| `bss:capability/open-source-licence-advice` | triggers (proposal, not decided) | `bss:capability/licence-clearance-recording` | "Each piece of licence advice is logged automatically as it is received" (graph mode_reason) |

The edge to `tech:capability/licence-clearance-record-keeping` is now decided as `bss:capability/licence-clearance-recording` precedes it (the recording is made on receipt; Architecture & Standards 7 and 8), replacing the `parallel_with` edge; it is listed for the graph in the survey knock-on notes and not written here. No edge is reported to `bss:capability/contract-drafting` or `mgmt:capability/vendor-sourcing-and-selection` (stage 4; no source makes a clearance depend on a contract), or to `tech:capability/component-intake` (stage 6; no source says intake reads the clearance).

## Links

- Capability entry: [`../capabilities/licence-clearance-recording.md`](../capabilities/licence-clearance-recording.md)
- Specification: [`../specifications/licence-clearance-recording.feature`](../specifications/licence-clearance-recording.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Decisions from review, legal advice by a third-party expert service, and how far legal holds and the retention schedule reach; Product Team, Technical and Management domain maps, Decisions from review, who records the components a product ships.
- Cross-domain contracts it relies on: none exists, and none could be written: no context-map row links Intellectual property support with a Product Team, the Technical Team, or Records management & retention.

## Open questions

1. *Closed by Procurement Advisory 6 and Architecture & Standards 7 and 8:* two records, this one authoritative on the licence (guarantee 6). Which message carries the Technical Team's pointer to this record is not recorded (entry, open question 2).
2. Whether the team's decision is part of the record (entry, open question 3).
3. Who may read a record, and on which link it reaches a Product Team or the Technical Team (entry, open question 4).
4. The retention period for clearance records (entry, open question 5). *Closed in part by Data Management & Security 14 (second open register, confirmation 16, 10 December 2026):* legal hold handling notifies every holder, Intellectual property support included, and each disposal checks for holds again; `bss.undecided.legal-hold-notice-handover-message` no longer applies here. The in-team context-map row is a link to draw, not a question.
5. Changed licence terms, or new advice on the same component and use (entry, open question 6).
6. Personal data in a record (entry, open question 7).
7. Outside law on keeping evidence of licence compliance: no source in the RAG (US federal and states first, then Canada).
