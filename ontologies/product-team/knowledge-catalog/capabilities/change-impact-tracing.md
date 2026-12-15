---
id: pt:catalog/capability/change-impact-tracing
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/change-impact-tracing]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Ontology, Catalog stewardship & change control)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md (Taking an imposed change into the roadmap)
  - guidelines/product-ontology/README.md (rules 2, 3 and 5, Established)
  - guidelines/product-ontology/03-knowledge-authority.md (Change control, Established)
  - guidelines/product-ontology/02-lifecycle.md (step 5)
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/roadmap-prioritization
  - pt:catalog/capability/production-ai-agent-oversight
  - pt:catalog/capability/approved-knowledge-publishing
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
---

# Change impact tracing

Tracing what a change of meaning affects across contracts, code, help content and positioning.

## Where it sits

Subdomain **Catalog stewardship & change control**, in the Product Team's **Product Ontology** domain (`pt:subdomain/catalog-stewardship-change-control`). The domain map gives the subdomain "The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact." (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to **Contracts & MCP tool catalog** (`pt:subdomain/contracts-mcp-tool-catalog`, same domain): "destination of rules to enforce". The context map carries the row "Catalog stewardship & change control | Contracts & MCP tool catalog | rules to enforce | Contracts make catalog rules enforceable".

Product ontology guidelines, guide 3, Change control (Established), places the step: "1. Consult the catalog. 2. Resolve and approve the rule. 3. Update the catalog. 4. Trace the affected capabilities through the knowledge graph. 5. Update the specifications, backend contracts, tests, code and affected tool metadata." It adds: "Knowledge-first change control applies to changes in **business meaning**. Ordinary implementation fixes don't need a new domain rule." This capability is step 4. Updating the catalog (step 3) is Catalog change control (`pt:capability/catalog-change-control`); the updates of step 5 sit in the subdomains that hold what is updated.

## Roles

- **Accountable:** Catalog steward (`pt:role/catalog-steward`): "tracing the impact of each change" is in the role's description.
- **Contributing:** Contract and tool curator (`pt:role/contract-and-tool-curator`): "Effect on contracts, permissions and MCP tools". Education content author (`pt:role/education-content-author`): "Effect on help content and training". Product marketer (`pt:role/product-marketer`): "Effect on positioning and marketing material".
- **In `pt:journey/external-change-into-roadmap`, stage 2** ("Assessment of the effect on the product"), the journey names the Product engineer, the Site reliability engineer and the Roadmap steward. None of the three has a graph edge to this capability, and the Catalog steward is not named at the stage (open question 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **mode** AI-autonomous, with deterministic as the secondary mode; **provider** in-house. Reason given there: "Tracing follows graph edges and text references without a decision per case; a role reviews the impact reports and missed links afterwards."

*Proposed* (shape only): what tracing produces is called here the **impact report**: the parts of the product a change of meaning reaches, by kind (contracts, code, help content, positioning). The name comes from the graph's mode reason ("impact reports").

## Starts when

A change of meaning is to be traced: in guide 3's order, after the rule has been approved and the catalog updated. A proposed change may also be traced before approval, to inform it (steward survey, Product Evolution 16).

In `pt:journey/external-change-into-roadmap` the graph still has it at stage 2: a change the team did not choose (a mandatory cross-team change, a retired standard, or a model that is changing or ending) has been received at stage 1, and its effect on the product is assessed. It was decided on 7 December 2026 that Product engineering assesses such a change (Product Evolution 3); this capability traces only a change of meaning that follows from it (open question 1).

## Ends when

An impact report for the change exists, has been made available to the contributing roles, and has been reviewed afterwards by the Catalog steward, including links it missed (graph, mode reason). The updates the report points to are not this capability: they are guide 3's step 5, in the subdomains that hold the contracts, code, help content and positioning.

In `pt:journey/external-change-into-roadmap` the input to stage 3, "Re-prioritization of the roadmap", is Product engineering's assessment of the imposed change, not this report (Product Evolution 3); the order is the team's collective decision (`pt:capability/roadmap-prioritization`; [Consensus, never voting](../invariants/consensus-not-voting.md)). The report orders nothing.

## Exceptions

Settled by the sources:

- **Tracing is asked to make the change.** It does not: the updates are step 5 of guide 3, after tracing, and sit where what is updated is held (contracts in Contracts & MCP tool catalog, help content in Customer onboarding & education, positioning in Marketing, code in Product engineering; domain map).
- **The report is taken for a roadmap decision.** It is not: "The roadmap is a collective decision" (context map, Consensus decisions & escalation to Product roadmap & improvement).
- **The report is taken for approved meaning.** It is not: only the approved catalog is authoritative (guidelines rule 2, Established).
- **The report is wrong or incomplete.** A role reviews it, and missed links, afterwards (graph, mode reason). What follows a finding of the review is not recorded (open question 4).

Decided 7 December 2026 (steward survey, Product Ontology 14; needs agreement from `pt-customer-experience`): Help content currency (`pt:capability/help-content-currency`, Customer onboarding & education) finds the help content a change affects; the content is rewritten there, approved in step with the catalog and published at release; on a rollback the help content reverts, and the catalog reverts only if the meaning is withdrawn.

Decided 7 December 2026 (steward survey, Product Evolution 3 and 16): an imposed change is assessed in Product engineering, whose report is a required input to Roadmap prioritization, and is not traced here unless it changes meaning; a proposed change of meaning may be traced to inform approval, its version is recorded at approval, and it is in force from release.

Not settled; each is an open question:

- A part of the product that cannot be read for tracing (open question 5).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`, invariant, draft): the report informs a re-prioritization the team decides by consensus; it settles nothing itself.

No other catalog policy or invariant governs this capability, and this entry adds none. It rests on these recorded statements, which it does not turn into rules:

- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rule 2 (the catalog is authoritative), rule 3 (update the catalog before changing business behavior) and rule 5 (human stewards decide meaning). All Established; the guidelines are `status: draft`.
- [Guide 3](../../../../guidelines/product-ontology/03-knowledge-authority.md), Change control (Established), steps 3 to 5.
- [Guide 2](../../../../guidelines/product-ontology/02-lifecycle.md), step 5: the graph is extended "so agents can navigate dependencies and assess change impact".

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/external-change-into-roadmap`, Taking an imposed change into the roadmap | 2, Assessment of the effect on the product |
| `pt:journey/catalog-first-behavior-change`, Changing product behavior through the catalog first | 2 |
| `pt:journey/help-content-update` | 1 |
| `pt:journey/catalog-change-to-market-material` | 1 |
| `pt:journey/product-launch` | 2 |
| `pt:journey/product-scope-change`, Changing the product's scope | 2 |
| `pt:journey/shared-asset-change-response` | 2 |
| `pt:journey/guideline-change-adoption` | 2 |
| `pt:journey/rag-source-lifecycle` | 6 |
| `pt:journey/scope-change-remodeling` | 6 |
| `tech:journey/product-technology-transfer-support` (Technical graph) | 5 |
| `tech:journey/shared-model-fault-or-withdrawal` (Technical graph) | 4 |

This entry, its specification and its contract were written for the first row. The others were read for the stage only; what they ask of the capability has not been examined (open question 7).

## Specification

[`../specifications/change-impact-tracing.feature`](../specifications/change-impact-tracing.feature)

## Contract

[`../contracts/change-impact-tracing.md`](../contracts/change-impact-tracing.md) (draft)

## Open questions

1. **Does this capability assess an imposed change that changes no meaning?** *Decided* (Product Evolution 3): no; Product engineering assesses it. Stage 2 of `pt:journey/external-change-into-roadmap` still uses this capability in the graph; the Product engineering capability that replaces it is not yet named (Product Evolution survey knock-on notes).
2. **Who assesses at stage 2.** The journey names the Product engineer, the Site reliability engineer and the Roadmap steward; the graph makes the Catalog steward accountable for this capability and gives none of the three an edge to it. Role question, parked in the Management domain map's open questions; the stage's roles may change with question 1.
3. **Tracing before approval.** *Decided* (Product Evolution 16): a proposed change may be traced to inform its approval; the report approves nothing.
4. **What follows a review that finds a missed link or a wrong report** (a new report, who is told). Not recorded.
5. **A part that cannot be read.** What the report says when code, a contract or help content cannot be traced. Not recorded.
6. **How the change reaches the capability, and how the report leaves it.** In this journey the change arrives in Product engineering (model-change notice, approved standards) or Project management (mandatory changes); no context-map row brings it into Catalog stewardship & change control. No row carries the report to Product roadmap & improvement or to Product engineering. The rows to Marketing ("accurate positioning") and Customer onboarding & education ("approved knowledge") carry the published language, and whether they also carry an impact report is not recorded. Reported in the run's notes.
7. **The other journeys.** Not examined.
8. **The roles are candidates.** Who holds "Catalog steward" is a role question, parked in the Management domain map's open questions.
9. **Personal data.** The report names parts of the product, not people; nothing in the repository states that as a rule. No legal point is stated in this entry.
