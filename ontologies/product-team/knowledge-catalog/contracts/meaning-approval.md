---
id: pt:catalog/contract/meaning-approval
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/meaning-approval
graph_nodes: [pt:capability/meaning-approval]
sources:
  - pt:catalog/capability/meaning-approval
  - pt:catalog/specification/meaning-approval
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/catalog-version-history
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
---

# Meaning approval: capability contract

Promises the team, and everything that relies on the approved catalog (version history, catalog change control, contracts, publishing), that a proposed term, policy, invariant, state model or specification becomes authoritative meaning only when a person approves it, that AI never gives that approval, and that no external constraint or invariant is approved without a cited source. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 16. Who approves is open, so no input or guarantee names the approver. The grouping of inputs and outputs, and the name "proposed entry", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proposed entry | A term, policy, invariant, state model or specification, put forward as a proposal, with its kind of rule where it is one | Domain modeling & context mapping (for example Glossary drafting, `pt:capability/glossary-drafting`; row "agreed model"); Catalog stewardship & change control; Knowledge acquisition & practitioner research (Evidence handoff, `pt:capability/evidence-handoff`; row "evidence") | no | always |
| The evidence behind it | The sources and findings it rests on, with provenance | Knowledge acquisition & practitioner research (Practitioner researcher; row "evidence") | no | always for an external constraint or invariant; open for other kinds (open question 3) |
| The team's agreement of the model | That the team has agreed the model the entry belongs to | Consensus decisions & escalation (Management domain). Open: whether it is needed, and no context-map row carries it (open question 2) | no | open |
| Consistency checks and evidence summary | AI-prepared checks of the entry against the catalog and a summary of its evidence | Catalog stewardship & change control, with the Technical Team's validation tooling (row "ontology validation tooling") | no | always, before the decision |
| The approval or decline | A person's decision on the proposed entry | Open: the Catalog steward or the team by consensus (open question 1) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved entry | The entry, now part of the approved catalog, with who approved it | Catalog stewardship & change control (Catalog version history, `pt:capability/catalog-version-history`; Catalog change control; Approved knowledge publishing); Contracts & MCP tool catalog (row "rules to enforce") | Open: no if a role or the team is recorded as approver; yes if a person is (held in Catalog stewardship & change control; `pt:catalog/contract/catalog-version-history`, open question 4) |
| That an entry is declined | The decision not to approve, with the reason | The proposer (Domain modeler or Practitioner researcher) | no |

## Preconditions

1. A proposed entry exists, put forward as a proposal (scenario "A proposed entry becomes authoritative only when it is approved"; made true by the drafting capabilities, for example Glossary drafting, or by Evidence handoff).
2. A proposed external constraint or invariant cites a source the product's RAG holds, and a proposed external constraint records the jurisdiction it applies in (scenarios "An external constraint or invariant without a cited source is not approved" and "An external constraint records where it applies"; guide 3, *Established*).

## Guarantees

1. A proposed entry is part of the approved catalog only once it is approved; until then nobody acts on it as a rule of the product (scenario "A proposed entry becomes authoritative only when it is approved"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`; guidelines rules 2 and 5).
2. The approval is given by a person; AI prepares checks and summaries and gives no approval (scenario "AI supports the approval but does not give it"; graph mode reason; guide 3).
3. No external constraint or invariant is approved without a cited source, and no external constraint without its jurisdiction (scenarios "An external constraint or invariant without a cited source is not approved" and "An external constraint records where it applies").
4. A declined entry is not part of the approved catalog, and the meaning approved before it is unchanged (scenario "A declined entry leaves the approved catalog unchanged").
5. The consistency checks and the evidence summary are before the person deciding (scenario "AI supports the approval but does not give it"; graph mode reason).
6. Where the team itself approves, it does so by consensus, never by voting (`pt:catalog/invariant/consensus-not-voting`; guide 3). Whether the team approves is open (open question 1). No scenario.
7. It records no version, updates no contract or code, and publishes nothing; those are Catalog version history, Catalog change control and Approved knowledge publishing (`pt:catalog/contract/catalog-version-history`, guarantee 6). No scenario.

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A proposed entry is looked for and none exists | `pt.not-found.proposed-entry-not-found` (*new*) | Nothing is approved | Check which entry is meant, or have it drafted |
| A proposed entry is to be used as approved meaning and has not been approved | `pt.not-ready.proposed-entry-not-approved` (*new*) | It is not treated as approved (guarantee 1) | Put it for approval |
| The proposed entry is declined | `pt.declined.proposed-entry-not-accepted` (*new*) | It is not part of the approved catalog (guarantee 4) | Change it and propose it again, or leave it as a proposal |
| An external constraint or invariant cites no source the RAG holds | `pt.not-ready.rule-source-not-cited` (*new*) | It is not approved (guarantee 3) | Find and add the source through RAG source curation, then put it again |
| An external constraint does not record its jurisdiction | `pt.not-ready.external-constraint-jurisdiction-not-recorded` (*new*) | It is not approved (guarantee 3) | Record the jurisdiction, then put it again |
| An AI agent would give the approval | `pt.not-permitted.meaning-approved-by-ai` (*new*) | Nothing is approved (guarantee 2) | Put it to a person |
| Evidence is to be used as approved meaning without approval | `pt.not-permitted.rag-source-is-not-a-rule` (existing) | Nothing is treated as a rule | Put the meaning for approval |
| Who approves must be known and is not decided | `pt.undecided.approver-of-meaning-not-defined` (existing) | Nothing is approved on an assumed authority | Stop and raise the open question (open question 1) |
| Whether the team's agreement of the model is a condition of approval must be known | `pt.undecided.model-agreement-before-meaning-approval` (*new*) | Nothing is approved or held on an assumption | Stop and raise the open question (open question 2) |
| The consistency checks cannot be prepared | `pt.provider-unavailable.consistency-checks-unavailable` (*new*) | The entry is not put for approval as checked | Restore the tooling and check again |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 1 and the errors `pt.not-ready.proposed-entry-not-approved` and `pt.not-permitted.rag-source-is-not-a-rule`.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 6, where the team itself approves.
- Guide 3 and guidelines rules 2, 5 and 6 (*Established*): guarantees 2 and 3. No catalog entry restates them.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build`. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/consensus-decision-making` | precedes | `pt:capability/meaning-approval` | Stage 15 before stage 16. Not `requires`: whether the team's agreement is a condition is open (open question 2) |
| `pt:capability/evidence-handoff` | precedes | `pt:capability/meaning-approval` | Stage 14 before stage 16; evidence reaches approval through the catalog (row "evidence"). Not `requires`: entries may be proposed without new evidence |
| `pt:capability/catalog-version-history` | requires | `pt:capability/meaning-approval` | Catalog version history records a version only of approved meaning (`pt:catalog/contract/catalog-version-history`, error `pt.not-ready.meaning-not-approved-for-version`); same stage 16 |

## Links

- Capability entry: [`../capabilities/meaning-approval.md`](../capabilities/meaning-approval.md)
- Specification: [`../specifications/meaning-approval.feature`](../specifications/meaning-approval.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); guide 3 (`guidelines/product-ontology/03-knowledge-authority.md`)
- Decisions (domain map "Decisions from review", ADR or DDR): none recorded.
- Cross-domain contracts it relies on: none. The hand-overs it takes and gives are inside the Product Ontology domain; the team's agreement of the model would cross from the Management domain by no recorded row.

## Open questions

1. Who approves meaning (entry, open question 1).
2. Whether the team's agreement of the model is a condition, and how it reaches this subdomain (entry, open question 2).
3. Whether application and configurable policies need a cited source (entry, open question 3).
4. Whether passing the consistency check is a condition, or its result is only put before the approver (entry, open question 4).
5. Whether a DDR is needed for material behavioural choices (entry, open question 5).
