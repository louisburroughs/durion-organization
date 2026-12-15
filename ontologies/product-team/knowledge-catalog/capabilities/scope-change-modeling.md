---
id: pt:catalog/capability/scope-change-modeling
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/scope-change-modeling]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/strategic-domain-modeling
  - pt:catalog/capability/bounded-context-mapping
  - pt:catalog/capability/change-impact-tracing
  - pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-078)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-009)
---

# Scope change modeling

Reworking the product's domain model first, when the roadmap changes the scope of an existing product. (Reworded 9 December 2026, open register pt-078, to Product Evolution 2: Scope change modeling stays for changes to an existing product; a new product idea's ontology outline is drafted in Strategic domain modeling. The graph description was reworded to match by the Product Team steward, open register 2, pt2-009.)

## Where it sits

Subdomain **Domain modeling & context mapping**, in the Product Team's **Product Ontology** domain (`pt:subdomain/domain-modeling-context-mapping`). The domain map gives the subdomain "Strategic domain modeling, subdomains, bounded contexts and their relationships". (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to two subdomains of the Product Evolution domain:

- **Product roadmap & improvement** (`pt:subdomain/product-roadmap-improvement`): "source of scope changes". The context map carries the row "Product roadmap & improvement | Domain modeling & context mapping | scope changes | A change of scope starts with the model", and between domains "Product Evolution → Product Ontology | Customer–supplier | Scope changes and new proposals start with the model."
- **New product & ontology proposals** (`pt:subdomain/new-product-ontology-proposals`): "source of the proposed ontology". Under Product Evolution 2 (open register pt-078) a proposed ontology is modeled in Strategic domain modeling, not here, so the graph relation was removed. The context map carries "New product & ontology proposals | Domain modeling & context mapping | proposed ontology | A new product starts with a proposed ontology", realized by the cross-domain contract [`proposed ontology`](../contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md), owned by New product & ontology proposals.

Both rows cross between two domains of the team, so only agreed messages cross. The reworked model leaves on the row inside Product Ontology: "Domain modeling & context mapping | Catalog stewardship & change control | agreed model | Agreed models are recorded in the catalog".

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Domain modeler (`pt:role/domain-modeler`): "Responsibility for the product's strategic domain model: its subdomains, bounded contexts and the relationships between them, kept consistent with the product ontology guidelines."
- **Contributing:** Catalog steward (`pt:role/catalog-steward`): "Impact of the reworked model on catalog entries". The Venture proposer (`pt:role/venture-proposer`) no longer contributes: its edge was removed from the graph under Product Evolution 2 (open register pt-078; open register 2, pt2-009).
- **In the journeys:** `pt:journey/product-scope-change`, stage 2, names the Domain modeler and the Catalog steward; `pt:journey/scope-change-remodeling`, stage 2, names the Domain modeler, the Contract and tool curator (`pt:role/contract-and-tool-curator`) and the Product engineer (`pt:role/product-engineer`). The last two have no graph edge to this capability; they contribute to Bounded context mapping, used at the same stage (open question 7).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Reworking the model for a scope change needs the same human judgement as the original modeling, with AI drafting the revised model."

"First" rests on the product ontology guidelines: rule 3, "Update the catalog before changing business behavior", and rule 4, "Work domain-first: model the domain and its boundaries before implementation, and treat the lifecycle as iterative, not a waterfall" (both *Established*). `pt:journey/scope-change-remodeling` describes the same work as reworking the model "before any dependent work starts".

*Proposed* (shape only): what this capability produces is called here the **reworked model**: the product's domain model and its division into subdomains, revised for one scope change or one proposed ontology. Once the team has agreed it, it is the product's agreed model (glossary, "Agreed model"). Redrawing bounded contexts is Bounded context mapping (`pt:capability/bounded-context-mapping`), used at the same stage.

## Starts when

The trigger below. The graph's description also names a second trigger, "a new ontology is proposed"; it is withdrawn here (Product Evolution 2; open register pt-078), because the outline of a new product idea's ontology is drafted in Strategic domain modeling (`pt:catalog/capability/strategic-domain-modeling`), kept as `status: draft` in the proposing team's product ontology repository.

1. **The roadmap changes scope.** A scope change has been recognised and confirmed in Scope change initiation (`pt:capability/scope-change-initiation`; graph description "Recognising when an improvement changes the product's scope and starting that change with the domain model"; mode reason "a role holder confirms before the change starts") and reaches the subdomain on the "scope changes" row. In `pt:journey/product-scope-change` this is stage 1, "Recognition of a scope change", before stage 2, "Modelling of the change".
2. ~~A new ontology is proposed.~~ *Decided (Product Evolution 2; open register pt-078):* not a trigger of this capability.

A model of the product's domain, draft or agreed, exists to be reworked: the model of an existing product.

## Ends when

The team has agreed the reworked model by consensus, and it is available to Catalog stewardship & change control as the agreed model (context map, "agreed model"). In `pt:journey/product-scope-change` the team's decision is stage 5, "Team decision and model record"; in `pt:journey/scope-change-remodeling` it is stage 4, "Team agreement of the reworked model".

Not this capability: deciding whether the change stays within the product mandate (stage 3 of `pt:journey/product-scope-change`, Roadmap prioritization), referring a reserved change to the Management Team (stage 4), recording the reasons behind the rework (Model decision record, `pt:capability/model-decision-record`), tracing the impact on catalog entries and what depends on them (Change impact tracing, `pt:capability/change-impact-tracing`), recording the model in the catalog (Catalog stewardship & change control) and changing the roadmap (Product roadmap & improvement).

## Exceptions

Settled by the sources:

- **The team has not agreed the reworked model.** It is a draft, whoever or whatever drafted it (graph, mode reason: "AI drafting the revised model"; guidelines rule 5, *Established*: "AI-generated work stays subject to human accountability"). It does not pass as the agreed model.
- **The team cannot reach consensus, or a vote is proposed.** The reworked model stays undecided; a vote settles nothing. Business Support can coach and advise, and an unresolved issue goes to the Management Team ([Consensus, never voting](../invariants/consensus-not-voting.md), points 2 and 3).
- **The change replaces the product mandate.** Replacing the product mandate with an entirely new product is reserved outside the Product Team (domain map, "What the team decides, and what is reserved"; operating model: a team "may improve its ontology within the scope of the existing product and propose a new ontology or application"). A reworked model for such a change does not by its agreement authorize it; in `pt:journey/product-scope-change` the referral to the Management Team (stage 4) comes before the team's decision (stage 5).
- **The reworked model is taken for approved meaning.** It becomes part of the authoritative catalog only through Catalog stewardship & change control (context map; guidelines rule 2, *Established*).
- **A proposed ontology is taken for an authorized venture.** It authorizes no venture and approves no meaning (cross-domain contract, Permitted interactions; domain map: "The Management Team decides whether to authorize a new venture").

Not settled; each is an open question:

- Where a scope change stops being an improvement and becomes a replacement of the product mandate (gap on stage 3 of `pt:journey/product-scope-change`; open question 1).
- What the team does with a reworked model when the Management Team declines a reserved change (open question 4).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`, invariant, draft): the reworked model is agreed by the team, never by vote.

No other catalog policy or invariant governs this capability, and this entry adds none. It rests on these recorded statements, which it does not turn into rules:

- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rules 2, 3, 4 and 5 (*Established*).
- [Guide 3](../../../../guidelines/product-ontology/03-knowledge-authority.md), Change control (*Established*): the catalog is updated, and the impact traced, in Catalog stewardship & change control.
- Product Team domain map, "What the team decides, and what is reserved": replacing the product mandate is reserved.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-scope-change`, Changing the product's scope | 2, Modelling of the change |
| `pt:journey/scope-change-remodeling`, Remodeling the domain for a change of scope | 2, Rework of the model and contexts |

This entry, its specification and its contract were written for the first; the second was read for its stages only.

## Specification

[`../specifications/scope-change-modeling.feature`](../specifications/scope-change-modeling.feature)

## Contract

[`../contracts/scope-change-modeling.md`](../contracts/scope-change-modeling.md) (draft).

## Open questions

1. **Where a scope change becomes a replacement of the product mandate.** Not defined (gap on stage 3 of `pt:journey/product-scope-change`; `pt.undecided.new-product-scope-boundary`). This capability models the change; it does not judge whether it is reserved. No scenario covers an unclear case.
2. *Decided (Product Evolution 2; open register pt-078):* Strategic domain modeling drafts a new product idea's ontology outline; Scope change modeling stays for changes to an existing product. The graph description is reworded, and the relation to New product & ontology proposals and the Venture proposer edge are removed (carried through by the Product Team steward; open register 2, pt2-009).
3. **What agreement a reworked model needs, and whether every rework needs the whole team's consensus** or only a change of the division (`pt:catalog/capability/strategic-domain-modeling`, open question 3). The specification follows the journeys, which put a team decision after the modelling.
4. **A declined reserved change.** What becomes of a reworked model when the Management Team does not authorize a change referred at stage 4 is not recorded; no capability names that decision (gap on stage 4).
5. **Order with Change impact tracing.** Both are at stage 2 of `pt:journey/product-scope-change`. Guide 3 orders tracing after the catalog is updated; whether a reworked model is traced before the team agrees it, to inform the decision, is that entry's open question 3. Not settled here.
6. **How the team's consensus reaches this capability.** No context-map row runs from Consensus decisions & escalation to Domain modeling & context mapping (same as Strategic domain modeling, open question 10).
7. **The roles are candidates.** Who holds "Domain modeler", "Venture proposer" and "Catalog steward", and whether the Contract and tool curator and the Product engineer contribute here as well as to Bounded context mapping, are role questions, parked in the Management domain map's open questions.
8. **No cross-domain contract for "scope changes".** The row is owned on the Product roadmap & improvement side, which exposes the scope change; no cross-domain contract for it exists yet. Reported in the run's notes.
