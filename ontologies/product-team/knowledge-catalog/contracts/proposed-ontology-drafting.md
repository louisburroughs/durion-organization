---
id: pt:catalog/contract/proposed-ontology-drafting
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/proposed-ontology-drafting
graph_nodes: [pt:capability/proposed-ontology-drafting]
sources:
  - pt:catalog/capability/proposed-ontology-drafting
  - pt:catalog/specification/proposed-ontology-drafting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 7)
---

# Proposed ontology drafting: capability contract

Promises the proposing team, and Domain modeling & context mapping, that the proposed ontology a new product would start from is an outline the Venture proposer has reviewed and approved, and that it is never more than a proposal: it authorizes no venture and approves no meaning.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The new product idea | What the idea is, who it serves and why it falls outside the existing product's scope | New product & ontology proposals (New product idea referral; Opportunity assessment) | no | always |
| The product ontology guidelines | The rules every product ontology follows | Published in the organization ontology (approved in the Management Team's Standards subdomain, proposed by the Technical Team). *Proposed:* Open: no context-map row brings them into New product & ontology proposals (question 4) | no | always |
| Modelling of the proposed ontology's subdomains and contexts | The outline of the new product idea's ontology: a draft division of the new product's domain | Strategic domain modeling (`pt:capability/strategic-domain-modeling`), Domain modeling & context mapping; Domain modeler (`pt:role/domain-modeler`), who drafts it alone (Product Evolution 1 and 2). Scope change modeling is not used: it stays for changes to an existing product. *Proposed:* Open: no context-map row runs this way (question 4) | no | always (Product Evolution 2) |
| The Venture proposer's review of the outline | Approved, or not approved with what is to change | Venture proposer (`pt:role/venture-proposer`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed ontology | The approved outline of the ontology the new product would start from, kept as `status: draft` in the proposing team's product ontology repository and moved to the new product's own repository once the venture is authorized (Product Evolution 2). *Proposed:* Open: what it contains (entry, open question 1) | Domain modeling & context mapping of the proposing team (context map, "proposed ontology"; Product Evolution 2); the new product's team after authorization, through Authorized venture handover | no |
| The proposed ontology, as support for the proposal | The same outline | New product & ontology proposals (New venture proposal; Authorized venture handover) | no |
| *Proposed.* An outline returned for change | That the outline is not approved, and what is to change | The Domain modeler, in Strategic domain modeling (Domain modeling & context mapping) | no |

No input or output is personal data as the sources describe them. If an outline came to rest on practitioner research, the privacy requirements for that research would apply where the research sits (Knowledge acquisition & practitioner research); nothing recorded says it does.

## Preconditions

1. An idea for a new product has been taken up in New product & ontology proposals, through `pt:capability/new-product-idea-referral` for an innovation or straight for a customer need or a scope review (Product Evolution 7; context map, "Local innovation | New product & ontology proposals | new product ideas"; trigger of `pt:journey/new-product-proposal`). Specification, first scenario, first Given.
2. The idea falls outside the existing product's scope (specification, "An idea inside the existing product's scope is not given a proposed ontology"; domain map, Product roadmap & improvement). Where that line falls is Open (entry, open question 2).

## Guarantees

1. An outline the Venture proposer has reviewed and approved is the proposed ontology ("An outline the Venture proposer approves is the proposed ontology").
2. Nothing is the proposed ontology, supports a new venture proposal or passes to Domain modeling & context mapping until the Venture proposer has approved it ("An outline that is not approved supports no proposal").
3. The proposed ontology is available to Domain modeling & context mapping and can support the new venture proposal ("An outline the Venture proposer approves is the proposed ontology"; context map, "proposed ontology").
4. The capability never authorizes a venture and never approves meaning: the decision remains the Management Team's, and the proposed ontology remains a draft model ("The proposed ontology authorizes nothing and approves no meaning").
5. No proposed ontology is drafted for an idea inside the existing product's scope ("An idea inside the existing product's scope is not given a proposed ontology").
6. The outline is drafted in Strategic domain modeling, kept as `status: draft` in the proposing team's product ontology repository, and moved to the new product's repository only once the venture is authorized ("The outline is drafted in Strategic domain modeling and kept as a draft with the proposing team"; Product Evolution 2).
7. The Venture proposer's approval of the outline is enough; the team's consensus is needed only to submit the proposal it supports ("An outline the Venture proposer approves is the proposed ontology"; Product Evolution 1).

## Error behaviour

Every code below is new with this contract and is reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An outline is asked for and no new product idea has been taken up | `pt.not-ready.new-product-idea-not-taken-up` | Nothing is drafted (precondition 1) | Has the idea taken up in New product & ontology proposals first: through New product idea referral for an innovation, straight for a customer need or a scope review (Product Evolution 7) |
| The idea falls inside the existing product's scope | `pt.declined.idea-within-existing-product-scope` | No proposed ontology is drafted (guarantee 5) | Takes the idea to Product roadmap & improvement |
| *Proposed.* It cannot be said whether the idea is inside or outside the existing product's scope | `pt.undecided.new-product-scope-boundary` | Nothing is settled by this capability | Stops and raises the open question (entry, open question 2) |
| The Venture proposer does not approve the outline | `pt.declined.ontology-outline-not-approved` | The outline is not the proposed ontology and supports no proposal (guarantee 2) | Changes the outline and puts it to the Venture proposer again |
| The proposed ontology is asked for and the only outline was declined by the Venture proposer | `pt.declined.ontology-outline-not-approved` | Nothing is passed on as the proposed ontology (guarantee 2) | Changes the outline and puts it to the Venture proposer again |
| *Proposed.* The caller asks whether an outline holds what a proposed ontology must hold | `pt.undecided.proposed-ontology-content` | The Venture proposer's approval stands as a judgement; no test is applied | Stops and raises the open question (entry, open question 1) |

An outline that has not yet been reviewed has no code: nothing is passed on as the proposed ontology until the Venture proposer approves it (guarantee 2). This replaces `pt.not-ready.proposed-ontology-not-approved` (The Board's answer C-08 B, second confirmation cycle, 10 December 2026).

## Rules enforced

No catalog policy or invariant exists for this capability (entry, "Rules it depends on"). The contract shows these recorded statements, without adding a rule:

- Product Team domain map, New product & ontology proposals ("The Management Team decides whether to authorize a new venture"): guarantee 4.
- Product ontology guidelines, rule 5 (Established; human stewards decide, AI-generated work stays subject to human accountability), and the graph's mode reason: guarantees 1 and 2.
- Product ontology guidelines, rule 2 (Established; the catalog is authoritative): guarantee 4.
- Product Team domain map, Product roadmap & improvement ("within its existing scope"): precondition 2 and guarantee 5.

## Related capabilities

Edges in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Opportunity assessment (`pt:capability/opportunity-assessment`) | precedes | Proposed ontology drafting | Order only: `pt:journey/new-product-proposal` has the assessment at stage 2 and the drafting at stage 3. The assessment states "why it falls outside the existing product's scope", but no source makes it a condition of drafting |
| Proposed ontology drafting | precedes | Product business model outline (`pt:capability/product-business-model-outline`) | Order only: stages 3 and 4 of `pt:journey/new-product-proposal` |
| Proposed ontology drafting | requires | Strategic domain modeling (`pt:capability/strategic-domain-modeling`) | Strategic domain modeling drafts the outline this capability has approved (Product Evolution 2; stage 3 of `pt:journey/new-product-proposal`); now in the graph |
| New product idea referral (`pt:capability/new-product-idea-referral`) | precedes | Proposed ontology drafting | Order only, replacing the earlier `requires`: an idea from a customer need or a scope review does not pass through the referral (Product Evolution 7); now in the graph |
| Customer discovery research (`pt:capability/customer-discovery-research`) | precedes | Proposed ontology drafting | Product Team journey map (`pt:journey/new-product-proposal`, stages 2 and 3). Stage 2 before stage 3; mere order |
| Market and competitor analysis (`pt:capability/market-and-competitor-analysis`) | precedes | Proposed ontology drafting | Product Team journey map. Stage 2 before stage 3; mere order |

The `parallel_with` edge between Strategic domain modeling and this capability is not listed: the `requires` edge above stands (Product Evolution 2; round 6 consent, R2-11), and the `parallel_with` edge is to be removed from the graph.

Not reported from this side: Authorized venture handover passes on "the drafted ontology" (its own contract reports that edge). The edge New venture proposal `requires` this capability is in the graph and reported in the [new venture proposal contract](new-venture-proposal.md) (its precondition 1; "A new product starts with a proposed ontology", context map); whether every proposal needs a proposed ontology stays open there (its open question 2) and in this entry (open question 9).

## Links

- Capability entry: [`../capabilities/proposed-ontology-drafting.md`](../capabilities/proposed-ontology-drafting.md)
- Specification: [`../specifications/proposed-ontology-drafting.feature`](../specifications/proposed-ontology-drafting.feature)
- Rules: none in a catalog; see "Rules enforced".
- Decisions: decisions from the steward survey, Product Evolution 1, 2 and 7; second confirmation cycle C-08 B (10 December 2026)
- Cross-domain contracts it relies on: [`new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology`](new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md)

## Open questions

1. What a proposed ontology must contain (entry, open question 1): outputs and the approval have no stated test.
2. Where the line between an improvement within the existing scope and a new product falls (entry, open question 2): precondition 2 cannot be checked in an unclear case.
3. *Settled (Product Evolution 1):* the Venture proposer's approval is enough; consensus is needed to submit the proposal (guarantee 7).
4. Two inputs cross a domain boundary with no context-map row: the product ontology guidelines into New product & ontology proposals, and the Domain modeler's modelling from Domain modeling & context mapping (the only row runs from New product & ontology proposals to Domain modeling & context mapping). Reported in the run's notes; no link is invented here.
5. What becomes of the proposed ontology when the proposal is declined or withdrawn (entry, open question 5): no `withdrawn` code is defined because no source describes the case.
6. Where a proposed ontology is drafted when the Technical Team or the Management Team proposes (entry, open question 7). For a Product Team, Product Evolution 2 settles it: in the proposing team's product ontology repository.
