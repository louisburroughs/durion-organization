---
id: mgmt:catalog/contract/regulatory-requirements-translation
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/regulatory-requirements-translation
graph_nodes: [mgmt:capability/regulatory-requirements-translation]
sources:
  - mgmt:catalog/capability/regulatory-requirements-translation
  - mgmt:catalog/specification/regulatory-requirements-translation
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/obligations-register-publication
  - mgmt:catalog/contract/standards-publication-and-versioning
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
---

# Regulatory requirements translation: capability contract

Promises Standards publication and versioning, and through it every team, that a regulatory requirement Compliance hands to Standards is either turned into a working standard that meets it or found to be met by existing approved standards, and that nothing reaches publication as a working standard until the Management Team has approved it by consensus with the CTO's agreement (decisions-steward-survey.md, Shared Operations 1). It states no law and does not change the obligation.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The regulatory requirement | An obligation with its required controls, as Compliance published or handed it over ("Regulatory requirements") | Compliance (Compliance officer); context map, Compliance to Standards | no | always |
| The approved standards in force | Which approved standards and versions are published | Standards publication and versioning (same subdomain) | no | always |
| The CTO's agreement | That the CTO agrees with the draft working standard or coverage finding | Chief technology officer | no | always, for an approval (Shared Operations 1) |
| *Proposed.* A requirement from Business Support | A privacy, legal or marketing requirement | Open: no context-map row from Business Support to Standards (entry, open question 4) | no | open |
| *Proposed.* Where the corporation's people and customers are | Which US states, and Canadian provinces, are involved | Open: not listed anywhere (entry, open question 6) | no | when the requirement depends on the place |

No fact about a person is an input or an output.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved working standard | A standard that meets the requirement, with the requirement it meets, approved in Standards | Standards publication and versioning (same subdomain), for publication to Product Teams, the Technical Team and shared services | no |
| The coverage finding | That existing approved standards already meet the requirement, and which | Standards (recorded); *Proposed:* Compliance on request | no |
| *Proposed.* The requirement's coverage | Which working standards or approved standards meet a given requirement | Anyone who asks (for example Compliance for control testing; Shared services management for a mandatory change) | no |

## Preconditions

1. Compliance has handed Standards the regulatory requirement, with its required controls (context map, Compliance to Standards; `mgmt:capability/obligations-register-publication`; scenario "Only a requirement Compliance has published is translated").
2. For approval: a draft (a working standard or a coverage finding) exists for that requirement (scenarios "A regulatory requirement becomes an approved working standard", "Existing standards already meet the requirement").
3. For approval: the Management Team has reached consensus and the CTO has agreed (Shared Operations 1; scenario "Without the CTO's agreement a draft is not approved").

## Guarantees

1. An approved working standard meets the requirement it was drafted from, and passes to Standards publication and versioning with that requirement recorded ("A regulatory requirement becomes an approved working standard").
2. Nothing passes to publication as a working standard until the Management Team has approved it by consensus with the CTO's agreement; an unapproved or declined draft binds no team ("A draft working standard binds no team until it is approved"; "Without the CTO's agreement a draft is not approved"; "A declined draft is not used"; domain map, "Only approved standards bind teams"; Shared Operations 1).
3. Where existing approved standards already meet the requirement, an approved finding records which, and no new working standard is drafted ("Existing standards already meet the requirement"; `mgmt:journey/regulatory-requirement-to-standard`, outcome).
4. Only a requirement from Compliance is translated as a regulatory requirement; any other is referred to Compliance ("Only a requirement Compliance has published is translated"; policy, point 1).
5. The translation does not restate, change or replace the obligation: the obligation and its required controls stay as Compliance published them (policy, point 2).
6. The capability publishes nothing itself and states no law (entry, opening; `mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 6).
7. Standards records each decision with its reasons (Shared Operations 1).
8. Translation starts only after the obligation is published; no draft is made from a requirement before publication ("Translation starts only after the obligation is published"; Risk & Compliance 12).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A requirement to translate is not in what Compliance has published or handed over | `mgmt.not-found.obligation-not-in-register` (existing) | Nothing is drafted (guarantee 4) | Ask Compliance to identify and publish it |
| A draft is to pass to publication without the Management Team's approval | `mgmt.not-ready.standard-not-approved` (existing) | Nothing passes to publication (guarantee 2) | Take the draft to approval |
| An approval is asked for without the CTO's agreement | `mgmt.not-ready.cto-agreement-not-given` | Nothing passes to publication (guarantee 2) | Take the draft to the CTO |
| *Proposed.* The Management Team declines a draft | `mgmt.declined.working-standard-draft-not-accepted` (new) | Nothing passes to publication; no finding is recorded | Change the draft and put it forward again |
| *Proposed.* Coverage is asked for a requirement Standards has not translated or assessed | `mgmt.not-found.requirement-translation-not-recorded` (new) | Nothing is returned; the absence is not a finding that no standard meets it | Hand the requirement to Standards for translation |
| The requirement reaches Standards before the obligation is published in versioned form | `mgmt.not-ready.obligations-version-not-approved` (existing; replaces `mgmt.undecided.translation-before-obligation-publication`, Risk & Compliance 12) | No draft is made or approved (guarantee 8) | Wait for Compliance to publish the obligation |
| *Proposed.* It must be decided whether Standards drafts the working standard or the Technical Team proposes it | `mgmt.undecided.working-standard-drafting-route` (new) | Open | Stop and raise the open question (entry, open question 2) |
| *Proposed.* A requirement reaches Standards from Business Support and no context-map row carries it | `mgmt.undecided.requirement-route-from-business-support` (new) | Nothing is translated on an assumed link | Stop and raise the open question (entry, open question 4) |
| *Proposed.* The requirement depends on a US state or Canadian province and the places are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stop and raise the open question (entry, open question 6) |
| *Proposed.* The obligation changes and an approved working standard rests on its earlier version; or a new version and teams' time to move are needed | `mgmt.undecided.standard-version-and-transition-rules` (existing) | The working standard is not revised on an assumed rule | Stop and raise the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1 and guarantee 4 (point 1, obligations sit in Compliance); guarantee 5 (point 2, consumed as is).
- From the Management domain map, Standards row ("Only approved standards bind teams"): guarantee 2. No catalog entry yet.

## Related capabilities

Only capabilities of `mgmt:journey/obligation-adoption`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Regulatory requirements translation | requires | Obligations register publication (`mgmt:capability/obligations-register-publication`) | Precondition 1 holds only because Compliance has handed over the regulatory requirement (register contract, output "Regulatory requirements" to Standards; context map, Compliance to Standards). It is the published version (Risk & Compliance 12) |
| Regulatory requirements translation | precedes | Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`) | Guarantee 1: the approved working standard passes to publication (both stage 4; publication's precondition 1 names "a sibling approving capability") |
| Regulatory requirements translation | precedes | Mandatory cross-team change coordination (`mgmt:capability/mandatory-cross-team-change-coordination`) | Stage 4 before stage 6; that contract names Standards as the source of a forcing change from a standard or a regulation. Not every working standard forces a mandatory change ("where one is needed") |

## Links

- Capability entry: [`../capabilities/regulatory-requirements-translation.md`](../capabilities/regulatory-requirements-translation.md)
- Specification: [`../specifications/regulatory-requirements-translation.feature`](../specifications/regulatory-requirements-translation.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Does Standards belong with governance or shared services?". No decision specific to this capability.
- Cross-domain contracts it relies on: none. Compliance to Standards is a context-map row with no cross-domain contract yet; Compliance owns what it exposes, so that contract is Compliance's to write.

## Open questions

1. Decided (Risk & Compliance 12): translation starts after publication (guarantee 8). The order of stages 4 and 5 of `mgmt:journey/obligation-adoption` is a graph change for the steward.
2. Who drafts the working standard, and whether its approval sits here or in Technical standards approval (entry, open question 2). For the steward: it may change where approval sits.
3. Decided (Shared Operations 1): the CTO's agreement is a condition of approval, with the Management Team's consensus.
4. Requirements from Business Support, and the boundary with Business Support's privacy requirements (entry, open questions 4 and 5).
