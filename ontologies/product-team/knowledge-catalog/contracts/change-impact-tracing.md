---
id: pt:catalog/contract/change-impact-tracing
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/change-impact-tracing
graph_nodes: [pt:capability/change-impact-tracing]
sources:
  - pt:catalog/capability/change-impact-tracing
  - pt:catalog/specification/change-impact-tracing
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/roadmap-prioritization
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
---

# Change impact tracing: capability contract

Promises the team, and the roles who keep contracts, help content and positioning, that a change of meaning is traced to the parts of the product it reaches and set out in an impact report, issued without a decision on each link and reviewed afterwards by the Catalog steward; and that tracing changes nothing it finds and decides no roadmap order. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). `pt:journey/external-change-into-roadmap` uses it at stage 2. It states no law. The grouping of inputs and outputs, and the name "impact report", are *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The change to trace | The catalog entries whose meaning has changed, and how; or a proposed change of meaning, traced to inform its approval (Product Evolution 16) | Catalog stewardship & change control (Catalog change control, `pt:capability/catalog-change-control`; Meaning approval, `pt:capability/meaning-approval`, for a proposed change; guide 3, step 3) | no | always. An imposed change that changes no catalog meaning is not a change to trace: Product engineering assesses it (Product Evolution 3) |
| The knowledge graph | The typed relationships the change is traced through | Catalog stewardship & change control; the product's ontology (guide 2, step 5) | no | always |
| The text references | What contracts, code, help content and positioning say that refers to the changed entries | *Proposed:* Contracts & MCP tool catalog; Product engineering; Customer onboarding & education; Marketing. Open: no context-map row brings these into Catalog stewardship & change control (open question 2) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The impact report | The contracts, code, help content and positioning the change reaches, by kind | Contract and tool curator (`pt:role/contract-and-tool-curator`), Education content author (`pt:role/education-content-author`), Product marketer (`pt:role/product-marketer`) (graph role edges); Catalog steward (`pt:role/catalog-steward`) for the review | no |
| The changed entries, for help content | The catalog change, so that the help content it affects is found | Help content currency (`pt:capability/help-content-currency`), Customer onboarding & education, which finds the affected content; it is rewritten there, approved in step with the catalog and published at release (Product Ontology 14). Row "approved knowledge" | no |
| The report for a proposed change | The impact report of a change not yet approved, to inform its approval; it is not approved meaning (Product Evolution 16) | Catalog steward, for Meaning approval | no |
| The review afterwards | That the Catalog steward has reviewed the report, with any missed links found | Catalog steward | no |

No input or output is personal data as the sources describe them.

## Preconditions

1. A change of meaning to trace, approved or proposed, is identified by the catalog entries it concerns (entry, "Starts when"; scenarios "A change of meaning is traced to what it affects" and "A proposed change of meaning may be traced to inform its approval", Given; made true by Catalog change control in guide 3's order, or by a change put for Meaning approval; Product Evolution 16).
2. The knowledge graph and the text references are available to trace through (graph, mode reason: "follows graph edges and text references"; scenario "A change of meaning is traced to what it affects", When).

## Guarantees

1. The impact report names the contracts, code, help content and positioning the change reaches through the graph's edges and the text references (scenario "A change of meaning is traced to what it affects"; graph description).
2. The report is available to the Contract and tool curator, the Education content author and the Product marketer (same scenario; graph role edges).
3. The report is issued without a decision on each link, and the Catalog steward reviews it, including the links it missed, afterwards; the report does not wait for that review (scenario "The impact report is reviewed after it is issued"; graph mode reason).
4. Tracing changes no contract, code, help content, positioning or catalog entry; each is updated where it is held, after the tracing (scenario "Tracing changes nothing it finds"; guide 3, steps 4 and 5).
5. The report decides no roadmap order: the order is set only by the team's consensus (scenario "The impact report decides no roadmap order"; `pt:catalog/invariant/consensus-not-voting`).
6. Help content is not traced to the last item here: the change goes to Help content currency, which finds the affected help content; the rewritten content is approved in step with the catalog and published at release (scenario "Help content currency finds the help content a change affects"; Product Ontology 14).
7. A proposed change of meaning may be traced to inform its approval; the report then approves nothing, and the change's version is recorded only at approval and is in force only from release (scenario "A proposed change of meaning may be traced to inform its approval"; Product Evolution 16).
8. An imposed change (a mandatory cross-team change, a retired standard, an ending AI model) is not assessed here: Product engineering assesses it and its report is the required input to Roadmap prioritization. A change of meaning that follows from it is traced here like any other (scenario "An imposed change is assessed in Product engineering, not traced here"; Product Evolution 3).

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The change named is not in the catalog, or no entry is named; this includes an imposed change that changes no catalog meaning | `pt.not-found.change-to-trace-not-found` | Nothing is traced (guarantee 8) | Name the catalog entries the change concerns; take an imposed change to Product engineering's assessment |
| *Proposed.* An impact report is asked for and none exists for that change | `pt.not-found.impact-report-not-found` | Nothing is returned as a report | Check which change is meant, or have it traced |
| *Proposed.* The graph, or a contract, code, help content or positioning, cannot be read for tracing | `pt.provider-unavailable.trace-source-not-readable` | No report is given as complete. Open: whether a partial report is issued (open question 3) | Restore access to what could not be read and trace again |
| Tracing is asked to change a contract, code, help content, positioning, a catalog entry or the roadmap | `pt.not-permitted.tracing-changes-nothing` | Nothing is changed (guarantees 4 and 5) | Take the update where it is held, or the order to the team's consensus |
| *Proposed.* The review afterwards finds a missed link or a wrong report | `pt.undecided.missed-link-follow-up` | The finding of the review stands as recorded; nothing else is assumed | Stop and raise the open question (open question 1) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 5 and the error `pt.not-permitted.tracing-changes-nothing` (for the roadmap).

Recorded statements the contract shows, without adding a rule:

- Guide 3, Change control, steps 3 to 5 (Established): precondition 1 and guarantee 4.
- Guidelines rule 2 (Established): the report is not approved meaning.
- Specification scenario "The impact report is reviewed after it is issued" (decided, approval round 5c): guarantee 3.
- Steward survey, Product Evolution 16: precondition 1 and guarantee 7; Product Evolution 3: guarantee 8.

## Related capabilities

Edges to capabilities of `pt:journey/external-change-into-roadmap` only, as in the teams' graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/mandatory-cross-team-change-coordination` | precedes | `pt:capability/change-impact-tracing` | Order only: stage 1 before stage 2 |
| `mgmt:capability/standards-publication-and-versioning` | precedes | `pt:capability/change-impact-tracing` | Order only: stage 1 before stage 2 |
| `tech:capability/model-provider-watch` | precedes | `pt:capability/change-impact-tracing` | Order only: stage 1 before stage 2; the notice lands in Product engineering, not here, so not `triggers` |
| `pt:capability/change-impact-tracing` | parallel_with | `pt:capability/production-ai-agent-oversight` | Both used at stage 2, with no order given |
| `pt:capability/change-impact-tracing` | triggers | `pt:capability/help-content-currency` | When the catalog changes ahead of behaviour, Help content currency finds the affected content (steward survey, Product Ontology 14); outside this journey, listed because the graph holds it |
| `pt:capability/imposed-change-assessment` | requires | `pt:capability/change-impact-tracing` | Open register pt-053 |

The earlier proposed edge `pt:capability/change-impact-tracing` precedes `pt:capability/roadmap-prioritization` is withdrawn: Product engineering's assessment of an imposed change, not the impact report, is the input to re-prioritization (Product Evolution 3; the graph change is listed in the Product Evolution survey knock-on notes).

Not reported: Catalog change control (`pt:capability/catalog-change-control`) makes precondition 1 true in guide 3's order, but it is not used in this journey.

## Links

- Capability entry: [`../capabilities/change-impact-tracing.md`](../capabilities/change-impact-tracing.md)
- Specification: [`../specifications/change-impact-tracing.feature`](../specifications/change-impact-tracing.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): steward survey, Product Ontology 14 (`ontologies/product-team/domain-models/decisions-steward-survey.md`; needs agreement from `pt-customer-experience`), Product Evolution 3 and 16 (same file). Settled questions: Product Evolution 3: an imposed change is not assessed here; Product engineering assesses it (guarantee 8). The imposed-change input and the report for re-prioritization have left this contract; stage 2 of `pt:journey/external-change-into-roadmap` uses Imposed change assessment (`pt:capability/imposed-change-assessment`, Product engineering). Product Evolution 16: a proposed change may be traced to inform approval (precondition 1, guarantee 7).
- Cross-domain contracts it relies on: none. The published-language contracts owned by Catalog stewardship & change control ([to Marketing](catalog-stewardship-change-control-to-marketing-accurate-positioning.md), [to Customer onboarding & education](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md)) carry the published language, not an impact report (open question 2).

## Open questions

1. What follows a review that finds a missed link or a wrong report (entry, open question 4).
2. No context-map row brings the change or the text references into Catalog stewardship & change control, or carries the report to Product roadmap & improvement or Product engineering; whether the rows to Marketing and Customer onboarding & education carry it is not recorded (entry, open question 6). Reported in the run's notes.
3. What the report says of a part that cannot be read, and whether a partial report is issued (entry, open question 5).
4. The roles at stage 2 of the journey are not the capability's roles (entry, open question 2).
5. Written for `pt:journey/external-change-into-roadmap`; the other eleven journeys that use the capability have not been examined.
