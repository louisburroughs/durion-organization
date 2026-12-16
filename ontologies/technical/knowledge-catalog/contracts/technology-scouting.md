---
id: tech:catalog/contract/technology-scouting
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/technology-scouting
graph_nodes: [tech:capability/technology-scouting]
sources:
  - tech:catalog/capability/technology-scouting
  - tech:catalog/specification/technology-scouting
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
---

# Technology scouting: capability contract

Promises the Technical Team that technologies, tools and methods found within the scouting scope are on the watch list in Durion's own terms and open to a person's review afterwards, and promises every team and every vendor or community that scouting commits Durion to nothing and recommends nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The scouting scope | Which sources, kinds of technology and limits AI may scan unattended | Open: who sets it (entry, open question 1) | no | always |
| A spotted technology, tool or method | What was found and where | External party: technology vendors & open-source communities (context-map row "tools to evaluate", through the anti-corruption layer); published sources within the scope | no. Open: contact persons in vendor material (entry, Personal data) | always |
| *Proposed.* A candidate agent framework or automation tool | A framework or tool put forward for scouting | Agent tooling engineer (`tech:role/agent-tooling-engineer`), contributing role in the graph. Open: no context-map row from AI & Agent Engineering (entry, open question 4) | no | when the Agent tooling engineer puts one forward |
| *Proposed.* A signal of a new or changing AI model | That a provider's notice points to a new or changed model | Model provider watcher (`tech:role/model-provider-watcher`), contributing role in the graph. Open: no context-map row (entry, open question 4) | no | when one is given |
| *Proposed.* The review of the watch list | A person's review of the entries recorded since the last review | Technology researcher (`tech:role/technology-researcher`) | no | after entries are recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A watch-list entry | That a technology, tool or method is being tracked, in Durion's own terms, with where it was found | Technology researcher; held in Technology research & experiments | no |
| *Proposed.* A candidate topic for the research agenda | That a watch-list entry is available to be chosen for investigation | Research agenda setting, same subdomain (`tech:journey/research-agenda-cycle`, stage 1) | no |
| *Proposed.* A candidate for vendor and licence assessment | That a candidate agent framework or tool is to be assessed | Open: Vendor and licence assessment, Component sourcing (`tech:journey/agent-framework-recommendation`, stage 2); no context-map row (entry, open question 3) | no |

## Preconditions

1. *Proposed.* For anything recorded with no person present: a scouting scope is set and the source lies within it (graph mode reason, "within a set scope"; specification, first scenario). Open: the scope is not set (entry, open question 1); until it is, unattended recording stops on `tech.undecided.scouting-scope-not-set`.
2. *Proposed.* For an entry to be read, reviewed or passed on: it is on the watch list (guarantee 1).

## Guarantees

1. *Proposed.* A technology, tool or method found within the scouting scope is on the watch list, described in Durion's own terms with where it was found, and is available as a candidate topic for the research agenda ("A technology spotted within the scouting scope is put on the watch list"; context map, section 3).
2. *Proposed.* Every entry an AI agent recorded with no person present is open to the Technology researcher's review afterwards ("Entries an AI agent records unattended are reviewed afterwards by a person"). Rests on the graph's candidate mode.
3. Scouting buys, licenses and agrees nothing with a vendor or a community, and nothing it records runs in production ("Scouting commits Durion to nothing with a vendor or a community"; domain map, scope decision "Production operations"; policy `shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`).
4. A watch-list entry is not a recommendation and asks nothing of any team ("An entry on the watch list is not a recommendation"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`; domain map, "Demonstrate, don't police").

Not promised, because nothing recorded supports it: that a watch-list entry is investigated, or when (Research agenda setting chooses); that a candidate reaches Vendor and licence assessment (entry, open question 3); what follows a wrong entry found at review (entry, open question 2).

## Error behaviour

Every code is new and is reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Something is to be recorded with no person present and no scouting scope is set, or the source lies outside it | `tech.undecided.scouting-scope-not-set` | Nothing is recorded unattended | Stops and raises the open question (entry, open question 1); a person may record it |
| *Proposed.* A source within the scope cannot be read | `tech.provider-unavailable.scouting-source-not-readable` | Nothing is recorded from that source; no entry is guessed | Tries again later |
| *Proposed.* An entry is asked for, reviewed or passed on and is not on the watch list | `tech.not-found.watch-list-entry-not-found` | Nothing changes | Records the entry first, or asks about another |
| Scouting is asked to buy, license or agree terms with a vendor or community, to recommend an item or ask a team to adopt it, to run something, or to take in a Product Team's innovation | `tech.declined.outside-technology-scouting` | Nothing is bought, agreed, recommended, run or taken in (guarantees 3 and 4) | Goes to Vendor and licence assessment or Component sourcing for a vendor; to the recommendation and adoption register for a recommendation; to Practical experimentation for a trial; to Product Team innovation intake for a Product Team's innovation |
| *Proposed.* The review afterwards finds an entry wrong and it is needed what follows | `tech.undecided.watch-list-entry-found-wrong-at-review` | The review is recorded; nothing else is assumed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A candidate is to pass to Vendor and licence assessment, or a candidate or signal is to come from AI & Agent Engineering, by a link no context-map row carries | `tech.undecided.scouting-candidate-handover-not-agreed` | Nothing crosses on an assumed link; the watch-list entry stands | Stops and raises the open question (entry, open questions 3 and 4) |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 4 and the declined error.
- `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`: guarantee 3.
- "External parties always connect through an anti-corruption layer" (context-map design rules; Technical context map, section 3; no catalog entry): guarantee 1 ("in Durion's own terms").
- "Practices and tooling, not execution" (Technical domain map, purpose; no catalog entry): guarantee 3.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-framework-recommendation` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/technology-scouting` | precedes | `tech:capability/vendor-and-licence-assessment` | Order of the journey (stage 1, then stage 2) and of `tech:journey/technology-scouting-to-experiment` (stages 1 and 3). Not `requires`: a candidate can also come from a vendor or a Product Team (journey trigger), and the hand-on has no context-map row |

No edge is reported to Product Team innovation intake (stage 1): the two are alternative routes in, and nothing recorded makes one depend on the other.

## Links

- Capability entry: [`../capabilities/technology-scouting.md`](../capabilities/technology-scouting.md)
- Specification: [`../specifications/technology-scouting.feature`](../specifications/technology-scouting.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (the watch list)
- Decisions: Technical domain map, purpose and scope decision "Production operations"
- Cross-domain contracts it relies on: none. The only recorded link is with an external party.

## Open questions

1. The scouting scope and who sets it (entry, open question 1): precondition 1 cannot yet hold, so in practice only a person can record an entry today.
2. What the review afterwards may do to an entry (entry, open question 2).
3. The hand-on of a candidate to Vendor and licence assessment, and inputs from AI & Agent Engineering, have no context-map row (entry, open questions 3 and 4): the third output and the third and fourth inputs are open.
4. Guarantees 1 and 2 rest on the graph's candidate mode and on @proposed scenarios, not on a recorded decision.
5. No law is stated (entry, Rules it depends on).
