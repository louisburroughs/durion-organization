---
id: bss:catalog/contract/contract-template-maintenance
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/contract-template-maintenance
graph_nodes: [bss:capability/contract-template-maintenance]
sources: [bss:catalog/capability/contract-template-maintenance, bss:catalog/specification/contract-template-maintenance, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, bss:catalog/contract/contract-drafting, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)"]
---

# Contract template maintenance: capability contract

Promises a team that asks for a contract the current standard template for that kind of contract as a starting point, where one exists; and promises that a template or clause changes only on the third-party expert service's drafting and the Contract counsel's approval. It sits in Contract support. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The kind of contract asked for | Whether the contract is with a customer, a partner or a vendor, and for what | The team that asks, through the contract request (`bss:journey/contract-request-to-signature`, stage 1). Open: no context-map row carries a template request (open question 2) | no | for a choice of template |
| The reason for a change | That a review falls due, the law or an obligation changed, or negotiations showed a clause no longer works | Contract support; for a law or obligation change, Compliance's obligations register (Management Team; the single source, Legal 14) with Regulatory & compliance advisory's assessment (`bss:journey/contract-template-upkeep`, stage 1) | no | for a change |
| The assessment of the law change | That the law change behind a template's regulatory terms has been assessed | Regulatory & compliance advisory (`bss:capability/legal-obligation-tracking`; Legal 4) | no | for a change to a template carrying regulatory terms |
| The regulatory terms | The terms a kind of contract must carry | Regulatory & compliance advisory (context map, section 1, "regulatory terms") | no | when a template must carry them |
| The outside service's drafted wording | The template or clause as drafted, in the service's own terms | External party: the third-party expert service | no | for a change |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafting instruction | What is to be drafted or changed, and why | External party: the third-party expert service | no |
| The current standard template or clause | The wording as last approved, in Durion's own terms; a starting point, not a contract | The team that asked; the Contract counsel, for contract drafting. Open: where it is published (entry, open question 4) | no |
| The standard IP ownership clauses | The standard clauses that decide who owns intellectual property | Intellectual property support (context map, section 1, "IP clauses") | no |
| The record of the Contract counsel's approval | That the Contract counsel approved the change before it took effect | Contract support | no |

A template holds no personal data: it names no counterparty and no signatory. Should one ever do so, it is an open question, not a design (entry, Open questions).

## Preconditions

1. For a choice of template: a team has asked for a contract and has said what kind (entry, "Starts when"; scenario "A contract request starts from the current standard template"). The request is the team's; nothing obliges a team to start from a template.
2. For a change: the third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
3. Before a change takes effect: the Contract counsel has approved it (scenario "A change to a template or clause takes effect only after the Contract counsel has approved it").
4. Where a template must carry regulatory terms: Regulatory & compliance advisory has supplied them (scenario "Standard regulatory clauses and IP ownership clauses follow their own subdomains").
5. For a change to a template carrying regulatory terms: the law change behind those terms has been assessed (Legal 4; scenario "A template carrying regulatory terms is held until the law change is assessed"). No other template waits on an assessment.

## Guarantees

1. Where an approved standard template exists for the kind of contract, the team that asks has the current one as its starting point (scenario "A contract request starts from the current standard template").
2. A template is a starting point only: it binds nobody and is never a draft contract for a deal or a signed contract (same scenario; `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`, point 1).
3. A template or clause changes only when the Contract counsel has approved the change; until then teams start from the wording as last approved (scenario "A change to a template or clause takes effect only after the Contract counsel has approved it").
4. The legal wording is what the third-party expert service drafted, kept in Durion's own terms; the service's own terms never become Business Support's model (scenario "Template wording is the outside service's drafting in Durion's own terms").
5. A standard template carries the regulatory terms supplied, and the standard clauses that decide who owns intellectual property are made known to Intellectual property support (scenario "Standard regulatory clauses and IP ownership clauses follow their own subdomains").
6. It decides nothing about a deal: whether to enter it, with whom and on what commercial terms stays with the team (entry, Exceptions; no scenario of its own).
7. No template is a precondition of drafting: where none fits, drafting goes ahead without one (Legal 4; scenario "Drafting goes ahead where no template fits").
8. A template carrying regulatory terms keeps its wording as last approved until the law change behind it is assessed; templates without regulatory terms are not held (Legal 4; scenario "A template carrying regulatory terms is held until the law change is assessed").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No approved standard template exists for the kind of contract | `bss.not-found.no-standard-template-for-contract-kind` | Nothing is put forward as a template (guarantee 1); drafting goes ahead without one (guarantee 7) | Takes the request to contract drafting |
| A changed template or clause is asked for and the Contract counsel has approved no change | `bss.not-ready.template-change-not-approved` | The wording as last approved stands (guarantee 3) | Uses the current template; asks the Contract counsel |
| *Proposed.* The Contract counsel does not accept a drafted change | `bss.declined.template-change-not-accepted` | The change does not stand; the wording as last approved stands. Open: what happens next | The Contract counsel has it drafted again or goes back to the service |
| *Proposed.* The outside service does not deliver the drafted wording | `bss.provider-unavailable.legal-expert-service-not-delivered` | No change takes effect, and no wording is written in its place (guarantee 4). Open: what happens next | Open |
| A template is to be treated as a signed contract, or this capability is asked to sign | `bss.not-permitted.signing-outside-signature-authority` | Nobody is bound (guarantee 2) | Takes the final contract to Signature routing |
| A change to a template carrying regulatory terms is to take effect before the law change behind it is assessed | `bss.not-ready.regulatory-template-awaiting-law-assessment` | The wording as last approved stands (guarantee 8) | Waits for the assessment from Regulatory & compliance advisory |
| *Proposed.* A template is to be published, or used by a team with no contract drafting, and no source says where or whether | `bss.undecided.standard-template-publication` | Nothing is assumed | Stops and raises the open question (entry, open questions 3 to 5) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 4 and the provider-unavailable error.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 2 and the not-permitted error.
- Context map, section 3 (anti-corruption layer): guarantee 4. Not a catalog rule.
- Context map, design principles ("Product Teams are customers"; "Enable, don't gate"): precondition 1 and guarantee 6. Not a catalog rule.
- Guarantee 3 rests on the decided scenario "A change to a template or clause takes effect only after the Contract counsel has approved it", not on a catalog rule.

## Related capabilities

Only edges to capabilities of `bss:journey/contract-request-to-signature`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `bss:capability/contract-template-maintenance` | Stage 1, "Intake of the contract request", before stage 2, "Choice of a starting template". Order only |
| `bss:capability/contract-template-maintenance` | precedes | `bss:capability/contract-drafting` | Stage 2 before stage 4, "Drafting of the contract". Not `requires`: no template is a precondition of drafting (Legal 4) |
| `bss:capability/contract-template-maintenance` | requires | `bss:capability/legal-obligation-tracking` | Steward survey Legal 4 and 14: a template carrying regulatory terms is held until the law change behind it is assessed (only those templates; the graph edge's note scopes it). From `bss:journey/contract-template-upkeep`, stage 1 before stage 3 |

No edge is reported to the capabilities of stage 3 (`bss:capability/legal-constraint-explanation`, `bss:capability/trade-compliance-advice`, `bss:capability/privacy-requirements-publication`, `bss:capability/vendor-security-requirements`): no source says whether the terms a contract must carry are identified after the template is chosen or independently of it.

## Links

- Capability entry: [`../capabilities/contract-template-maintenance.md`](../capabilities/contract-template-maintenance.md)
- Specification: [`../specifications/contract-template-maintenance.feature`](../specifications/contract-template-maintenance.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: none. The row "contract drafts for deals" ([`contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md`](contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md)) carries drafts, not templates.

## Open questions

1. *Closed by Legal 4:* keeping standard templates is part of drafting in Contract support.
2. No context-map row carries a template, or a request for one, between Contract support and a Product Team; the Product Team's self-service subscription journey uses a template with no drafting (entry, open question 3).
3. *Partly closed by Legal 4:* drafting goes ahead when no template fits; whether a new template follows is open (entry, open question 2).
4. Where templates are published and who may read or use them without Contract support (entry, open questions 4 and 5).
5. What the Contract counsel's approval covers (entry, open question 6); guarantee 3 says only that it comes first.
6. Whether the third-party expert service is the context map's "External law firms" party, and how this capability relates to Outside counsel engagement, which precedes it in `bss:journey/contract-template-upkeep`.
7. What happens when the service cannot deliver or a change is not accepted, and whether any review interval applies.
8. The `requires` edge from this capability to `bss:capability/legal-obligation-tracking` that Legal 4 implies holds only for templates carrying regulatory terms; the graph edge's note scopes it to those templates (closed).
