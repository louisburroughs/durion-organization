---
id: bss:catalog/contract/legal-obligation-tracking
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/legal-obligation-tracking
graph_nodes: [bss:capability/legal-obligation-tracking]
sources: [bss:catalog/capability/legal-obligation-tracking, bss:catalog/specification/legal-obligation-tracking, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/privacy-requirements-published-once-for-every-team, mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)"]
---

# Legal obligation tracking: capability contract

Promises the Management Team's Compliance that changes in the law that bind Durion are watched for, assessed by the third-party expert service, approved by the Regulatory advisor and passed to it; Compliance's obligations register is the single source (decided 7 December 2026, Legal 14). Promises everyone that tracking keeps no view or register of its own and publishes or changes nothing: not the register, not a privacy requirement, not a template. It sits in Regulatory & compliance advisory. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The change in the law | That a law, regulation or binding obligation affecting Durion has been enacted, amended or newly applies, where it comes from and its jurisdiction | Watched for here (Legal 14). Open: which sources and how often (entry, open question 2) | no | always |
| The published version of the obligations register | Obligations and their required controls, as Compliance has published them | Compliance (Management Team); [cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Exposed | no | when a version is published |
| Obligations arising from signed contracts | That a signed contract binds Durion to something beyond the law | Contract support, Contract counsel (graph; inside Legal) | Open: a contract may name a person (entry, open question 5) | when one arises |
| The jurisdictions involved | Which US states, and whether Canada, Durion's people and customers are in | Open: the states are not listed (entry, open question 3) | no | when known |
| The outside service's assessment | Whether and how the change binds Durion, in the service's own terms | External party: the third-party expert service | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question as put to the outside service | The change, and what is asked about it | External party: the third-party expert service | no |
| New or changed obligations Business Support has come to know of | That something may bind the corporation, where it comes from and its jurisdiction, as assessed and approved | Compliance (Management Team), which updates the register and declares any mandatory change (Legal 14); [cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Required | no |
| The assessment for templates | That the law change behind a template's regulatory terms has been assessed | Contract support (context map, section 1, "regulatory terms"; inside Legal, shared model; Legal 4) | no |
| The record of the Regulatory advisor's approval | That the Regulatory advisor approved the assessment before it was passed on | Regulatory & compliance advisory | no |

Privacy & data protection reads privacy obligations from Compliance's register (Legal 14); the earlier direct output of "legal requirements for privacy" to it is withdrawn. The cross-domain contract [`regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md`](regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md) and the context-map row "legal requirements" now state an old position (survey knock-on notes, `bss-legal`).

## Preconditions

1. A law, regulation or binding obligation affecting Durion has been enacted, amended or newly applies, or Compliance has published a new version of the obligations register (journey `bss:journey/legal-obligation-tracking`, trigger; scenario "A change in the law is taken into the view and passed to Compliance").
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
3. Before a change stands in the view or is passed on: the Regulatory advisor has approved it (scenario "A change to the view stands only after the Regulatory advisor has approved it").

## Guarantees

1. The view of the legal obligations that bind Durion is current: an approved change is in it, with the jurisdiction it comes from. Where the answer depends on a US state that is not recorded, that is named as an open point and no state is chosen (scenario "A change in the law is taken into the view and passed to Compliance"; repository jurisdiction convention).
2. Whether and how a change binds Durion is what the third-party expert service said, and no change stands in the view or is passed on until the Regulatory advisor has approved it (scenario "A change to the view stands only after the Regulatory advisor has approved it").
3. Each approved new or changed obligation is passed to Compliance, with where it comes from (scenario "A change in the law is taken into the view and passed to Compliance").
4. Tracking never publishes or changes the obligations register: the register holds only what Compliance has published (scenario "Tracking does not publish or change the obligations register").
5. A legal requirement of privacy law is handed to Privacy & data protection with its jurisdiction; no privacy requirement is set or published here (scenario "Legal requirements for privacy go to Privacy & data protection, where privacy requirements are set").
6. Contract support has the regulatory terms the templates must carry; no template or clause is changed here (scenario "Changes in the law are collected for the upkeep of contract templates and change no template").
7. It promises nothing about completeness: the repository does not record which laws bind Durion or which states are involved (entry, Evidence; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is put forward without saying what changed or where it comes from | `bss.not-ready.obligation-change-not-identified` (*new*) | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | Says what changed and where it comes from, then asks again |
| The view is relied on for a change the Regulatory advisor has not approved | `bss.not-ready.obligation-view-change-not-approved` (*new*) | The view does not hold the change; nothing has been passed on (guarantee 2) | Waits; asks the Regulatory advisor |
| The Regulatory advisor does not accept the service's assessment or the proposed change | `bss.declined.obligation-view-change-not-accepted` (*new*) | The change does not stand and is not passed on. Open: what happens next | The Regulatory advisor has it assessed again or goes back to the service |
| This capability is asked to publish or change the obligations register | `bss.not-permitted.obligations-register-published-in-compliance` (*new*) | The register is unchanged (guarantee 4) | Takes it to Compliance |
| This capability is asked to set or publish a privacy requirement, or to change a template | `bss.not-permitted.obligation-tracking-changes-only-the-view` (*new*) | Nothing but the view is changed (guarantees 5 and 6) | Takes it to Privacy & data protection or Contract support |
| A register version that is not approved is taken as published | `mgmt.not-ready.obligations-version-not-approved` | The last published version stands | Uses the last published version |
| The view and the published register differ | `mgmt.undecided.register-and-advisory-view-differ` | The published version stands meanwhile (Management cross-domain contract) | Stops and raises the open question (open question 1) |
| The outside service does not deliver its assessment | `bss.provider-unavailable.legal-expert-service-not-delivered` | No change is made to the view, and none is made in its place (guarantee 2). Open: what happens next | Open (entry, open question 6) |
| A changed obligation is to pass to a subdomain no context-map row links to Regulatory & compliance advisory for that purpose | `bss.undecided.obligation-view-handover-message` (*new*) | Open | Stops and raises the open question (open question 2) |
| A change applies in a US state or a Canadian province and it is not recorded whether Durion is there | `bss.undecided.jurisdictions-involved-not-listed` (*new*) | No state or province is assumed (guarantee 1) | Stops and raises the open question (entry, open question 3) |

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
| `bss:capability/legal-obligation-tracking` | precedes | `bss:capability/contract-template-maintenance` | Stage 1 before stage 3; the context-map row "regulatory terms" carries what the templates must hold (guarantee 6). Not `requires`: a review falling due or negotiation experience also starts a revision |
| `bss:capability/legal-obligation-tracking` | precedes | `bss:capability/privacy-requirements-publication` | Stage 1 before stage 3; the row "legal requirements" (guarantee 5). Not `requires`: which capability hands the legal requirements over is open in the privacy contract |

No edge is reported to `mgmt:capability/obligations-register-publication` or `bss:capability/contract-negotiation-support`: the three share stage 1, the exchange with Compliance is two-way, and no source gives an order.

## Links

- Capability entry: [`../capabilities/legal-obligation-tracking.md`](../capabilities/legal-obligation-tracking.md)
- Specification: [`../specifications/legal-obligation-tracking.feature`](../specifications/legal-obligation-tracking.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md`](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations`](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md) (Management catalog; this capability is its return flow); [`regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md`](regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md), written in this run.

## Open questions

1. What the view is beside the obligations register, and which is the source when they differ (entry, open questions 1 and 7). Guarantee 4 holds either way; nothing else is assumed.
2. No context-map row carries a changed obligation to Security policy & risk, Marketing methods & training, Records management & retention (for the retention schedule) or the Management Team's Standards, though journeys use this capability for each (entry, open question 4). Reported, not invented.
3. How a change in the law comes to be known (entry, open question 2); precondition 1 says only that one exists.
4. Which US states and Canadian provinces the view must cover (entry, open question 3).
5. Whether obligations arising from signed contracts belong in the view (entry, open question 5).
6. What the Regulatory advisor's approval covers, what happens when the service cannot deliver, and whether any time limit applies.
