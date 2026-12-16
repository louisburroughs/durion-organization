---
id: bss:catalog/contract/legal-obligation-tracking
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/legal-obligation-tracking
graph_nodes: [bss:capability/legal-obligation-tracking]
sources: [bss:catalog/capability/legal-obligation-tracking, bss:catalog/specification/legal-obligation-tracking, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/privacy-requirements-published-once-for-every-team, mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-076)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)"]
---

# Legal obligation tracking: capability contract

Promises the Management Team's Compliance that changes in the law that bind Durion are watched for, assessed by the third-party expert service, approved by the Regulatory advisor and passed to it; Compliance's obligations register is the single source (decided 7 December 2026, Legal 14). Promises everyone that tracking keeps no view or register of its own and publishes or changes nothing: not the register, not a privacy requirement, not a template. It sits in Regulatory & compliance advisory. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The change in the law | That a law, regulation or binding obligation affecting Durion has been enacted, amended or newly applies, where it comes from and its jurisdiction | Watched for here (Legal 14). Open: which sources and how often (entry, open question 2) | no | always |
| The published version of the obligations register | Obligations and their required controls, as Compliance has published them | Compliance (Management Team); [cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Exposed | no | when a version is published |
| *Proposed.* Obligations arising from signed contracts | That a signed contract binds Durion to something beyond the law | Contract support, Contract counsel (graph; inside Legal) | Open: a contract may name a person (entry, open question 5) | when one arises |
| *Proposed.* The jurisdictions involved | Which US states, and whether Canada, Durion's people and customers are in | Open: the states are not listed (entry, open question 3) | no | when known |
| The outside service's assessment | Whether and how the change binds Durion, in the service's own terms | External party: the third-party expert service | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question as put to the outside service | The change, and what is asked about it | External party: the third-party expert service | no |
| New or changed obligations Business Support has come to know of | That something may bind the corporation, where it comes from and its jurisdiction, as assessed and approved | Compliance (Management Team), which updates the register and declares any mandatory change (Legal 14); [cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Required | no |
| The assessment for templates | That the law change behind a template's regulatory terms has been assessed | Contract support (context map, section 1, "regulatory terms"; inside Legal, shared model; Legal 4) | no |
| *Proposed.* The record of the Regulatory advisor's approval | That the Regulatory advisor approved the assessment before it was passed on | Regulatory & compliance advisory | no |

Privacy & data protection reads privacy obligations from Compliance's register (Legal 14); the earlier direct output of "legal requirements for privacy" to it is withdrawn. The cross-domain contract [`regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md`](regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md) is narrowed to an explanation of a legal requirement, given on request (Legal 14, Legal 6); the context-map row is drawn separately.

## Preconditions

1. A law, regulation or binding obligation affecting Durion has been enacted, amended or newly applies (journey `bss:journey/legal-obligation-tracking`, trigger; scenario "A change in the law is assessed and passed to Compliance").
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
3. Before an assessment is passed on: the Regulatory advisor has approved it (scenario "An assessment is passed on only after the Regulatory advisor has approved it").

## Guarantees

1. *Proposed.* An approved change names the jurisdiction it comes from. Where the answer depends on a US state that is not recorded, that is named as an open point and no state is chosen (scenario "A change in the law is assessed and passed to Compliance"; repository jurisdiction convention).
2. Whether and how a change binds Durion is what the third-party expert service said, and nothing is passed on until the Regulatory advisor has approved it (scenario "An assessment is passed on only after the Regulatory advisor has approved it").
3. Each approved new or changed obligation is passed to Compliance, with where it comes from (scenario "A change in the law is assessed and passed to Compliance").
4. Tracking keeps no view or register of its own and never publishes or changes the obligations register; the register is the single source, and any mandatory change from a legal obligation is declared by Compliance and published by Shared services management (Legal 14; conflict 13; scenario "Tracking keeps no view or register of its own").
5. A change in privacy law goes to Compliance, and Privacy & data protection reads it from the register; no privacy requirement is set or published here (Legal 14; scenario "A change in privacy law reaches Privacy & data protection through the register").
6. Contract support has the assessment a template carrying regulatory terms waits for; no template or clause is changed here (Legal 4; scenario "A template carrying regulatory terms waits for the assessment of the law change behind it").
7. It promises nothing about completeness: the repository does not record which laws bind Durion or which states are involved (entry, Evidence; no scenario).
8. Advice on an obligation is given only on request; the obligation binds whether or not advice was asked (Legal 6; scenario "An obligation binds whether or not advice was asked").
9. A changed obligation is passed only to Compliance (and, for a template's regulatory terms, to Contract support inside Legal). Security policy & risk, Marketing methods & training, Records management & retention, the Management Team's Standards and every other reader take it from Compliance's published register; no other hand-over is made from here (Legal 14). `bss.undecided.obligation-view-handover-message` no longer applies here (second open register, confirmation 16, 10 December 2026). No scenario of its own; it follows from "Tracking keeps no view or register of its own".

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A change is put forward without saying what changed or where it comes from | `bss.not-ready.obligation-change-not-identified` (*new*) | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | Says what changed and where it comes from, then asks again |
| An assessment the Regulatory advisor has not approved is relied on | `bss.not-ready.obligation-change-not-approved` (renamed by open register bss-076 from `bss.not-ready.obligation-view-change-not-approved`) | Nothing has been passed on (guarantee 2) | Waits; asks the Regulatory advisor |
| *Proposed.* The Regulatory advisor does not accept the service's assessment or the proposed change | `bss.declined.obligation-view-change-not-accepted` (*new*) | The change does not stand and is not passed on. Open: what happens next | The Regulatory advisor has it assessed again or goes back to the service |
| This capability is asked to publish or change the obligations register | `bss.not-permitted.obligations-register-published-in-compliance` (*new*) | The register is unchanged (guarantee 4) | Takes it to Compliance |
| This capability is asked to set or publish a privacy requirement, or to change a template | `bss.not-permitted.obligation-tracking-changes-only-the-view` (*new*) | Nothing is changed (guarantees 5 and 6) | Takes it to Privacy & data protection or Contract support |
| A register version that is not approved is taken as published | `mgmt.not-ready.obligations-version-not-approved` | The last published version stands | Uses the last published version |
| *Proposed.* The outside service does not deliver its assessment | `bss.provider-unavailable.legal-expert-service-not-delivered` | Nothing is passed on, and no assessment is made in its place (guarantee 2). Open: what happens next | Open (entry, open question 6) |
| *Proposed.* A change applies in a US state or a Canadian province and it is not recorded whether Durion is there | `bss.undecided.jurisdictions-involved-not-listed` (*new*) | No state or province is assumed (guarantee 1) | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 2 and the provider-unavailable error.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain` (points 1 and 2): guarantee 4 and the register error.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantee 5.
- Repository jurisdiction convention (`CLAUDE.md`: name the jurisdiction of every rule; an unknown US state stays an open question): guarantee 1. Not a catalog rule.
- No external constraint is enforced: this contract states no law, and no register of obligations is in the RAG.

## Related capabilities

Only edges to capabilities of `bss:journey/contract-template-upkeep`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/legal-obligation-tracking` | precedes | `bss:capability/outside-counsel-engagement` | Stage 1 (collection of changes) before stage 2 (specialist drafting where needed) |
| `bss:capability/contract-template-maintenance` | requires | `bss:capability/legal-obligation-tracking` | Stage 1 before stage 3; the context-map row "regulatory terms" (guarantee 6). Steward survey Legal 4 and 14: only a template carrying regulatory terms is held until the law change behind it is assessed (the graph edge's note scopes it so). Replaces the earlier `precedes` row |
| `bss:capability/legal-obligation-tracking` | triggers | `mgmt:capability/obligations-register-publication` | Steward survey Legal 14: an assessed change in the law goes to Compliance, which updates the obligations register, the single source |

No edge is reported to `bss:capability/privacy-requirements-publication`: after Legal 14 Privacy & data protection reads Compliance's register, so the link runs through `mgmt:capability/obligations-register-publication` (the earlier `precedes` row is removed). No edge is reported to `bss:capability/contract-negotiation-support`.

## Links

- Capability entry: [`../capabilities/legal-obligation-tracking.md`](../capabilities/legal-obligation-tracking.md)
- Specification: [`../specifications/legal-obligation-tracking.feature`](../specifications/legal-obligation-tracking.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md`](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations`](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md) (Management catalog; this capability is its return flow); [`regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md`](regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md), narrowed to an explanation of a legal requirement, given on request (Legal 14, Legal 6).

## Open questions

1. *Closed by Legal 14:* there is no view beside the register; the register is the single source. How this capability relates to `mgmt:capability/obligations-register-publication`, which also "identifies" obligations, stays open (entry, open question 7).
2. *Closed by Legal 14 (second open register, confirmation 16, 10 December 2026):* no row is needed from here to Security policy & risk, Marketing methods & training, Records management & retention (for the retention schedule) or the Management Team's Standards; they read Compliance's published register (guarantee 9). Whether each of them needs a context-map row to the register is Compliance's and theirs, not this capability's.
3. How a change in the law comes to be known (entry, open question 2); precondition 1 says only that one exists.
4. Which US states and Canadian provinces the tracking must cover (entry, open question 3).
5. Whether obligations arising from signed contracts are passed to Compliance for the register (entry, open question 5).
6. What the Regulatory advisor's approval covers, what happens when the service cannot deliver, and whether any time limit applies.
