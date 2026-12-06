---
id: tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/domain-agent-methods
  to: pt:subdomain/knowledge-acquisition-practitioner-research
  carries: "domain agent methods"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/domain-agent-methods, pt:subdomain/knowledge-acquisition-practitioner-research]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/domain-models/journey-map.md, guidelines/product-ontology/README.md, guidelines/product-ontology/03-knowledge-authority.md, guidelines/product-ontology/07-domain-agents.md, tech:catalog/capability/rule-proposal-for-stewards, tech:catalog/specification/rule-proposal-for-stewards, tech:catalog/contract/rule-proposal-for-stewards, pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog]
---

# Domain agent methods to Knowledge acquisition & practitioner research, domain agent methods: cross-domain contract

Promises every Product Team the approved domain agent methods (so far written: the rule-proposal method), made available once and applied by the team's choice to its own ontology work; and promises that nothing on this link decides meaning, approves a rule, runs an agent for the team or requires anything of it.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Domain agent methods | domain agent methods | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically and agree on its direction. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. The graph relates `tech:capability/rule-proposal-for-stewards` to Catalog stewardship & change control instead ("decision by human stewards on which proposals become accepted meaning"); no context-map row carries the method there (open question 1).

## Owner

Domain agent methods (Technical Team, AI & Agent Engineering) owns the meaning of each method: how domain agents research, find ambiguities and propose rules. Knowledge acquisition & practitioner research (Product Team, Product Ontology) is its customer; the team's own ontology, its proposals and every decision of meaning stay with the team. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities written so far: `tech:capability/rule-proposal-for-stewards`. The same row carries the methods of Agent-led domain research and Ambiguity detection (same subdomain; Technical domain map, "research, find ambiguities and propose rules"), whose capability contracts are not written yet.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved rule-proposal method | How a domain agent writes, labels and classifies a candidate rule and where it stops, leaving meaning to human stewards | no | Once the Agent methods engineer has approved the version (`tech:catalog/contract/rule-proposal-for-stewards`, guarantee 4) |
| The research and ambiguity-detection methods | How domain agents gather and cite evidence, and find ambiguous or conflicting terms and rules | no | Open: their capability contracts are not written |

## Required

Nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to take a method. Nothing of a team's proposals or decisions is required on this link (open question 2).

## Permitted interactions

Kind of interface: a service offered once to every team (an **open host service** under the Technical context map's design principle 2, "Product Teams adopt Technical Team assets because they work"; section 2 names no coupling row for AI & Agent Engineering → Product Teams, open question 3). It is never an approval gate (context-map design rules), and it is not a published constraint: only standards approved by the Management Team's Standards subdomain and Business Support's security and privacy policies bind a team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Domain agent methods | Make approved versions of its methods available; say what each requires of a proposal | Draft or classify the team's own rules; decide meaning or approve a rule into the team's catalog; run a domain agent for the team; require the team to apply a method; pass on an unapproved version |
| Knowledge acquisition & practitioner research | Take a version or not; apply it to its own ontology work; have its own stewards decide every proposal | Nothing on this link binds the team; whether a method becomes required is a matter for the standards path, not this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Domain agent method | Technical Team | In the glossary (draft) |
| Rule proposal | none | Proposed in this run's notes for the Technical glossary |
| Approved catalog | Product Team | In the glossary (draft); where a proposal becomes meaning |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team asks for a method and no version has been published to Product Teams | `tech.not-ready.domain-agent-method-not-published` | Waits for, or asks for, a published version |
| A drafted version would be passed to a team before the Agent methods engineer has approved it | `tech.not-ready.rule-proposal-method-not-approved` | Nothing reaches the team; nothing changes for it |
| The Technical Team is asked through this link to draft or decide the team's rules, approve meaning, run an agent for the team or require the method | `tech.declined.outside-rule-proposal-for-stewards` | The team's agents draft and its stewards decide, in its own catalog work |
| The method is to go to Catalog stewardship & change control rather than the mapped receiver | `tech.undecided.rule-proposal-method-receiver-not-agreed` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: [`rule-proposal-for-stewards.md`](rule-proposal-for-stewards.md). Product Team: none named; Rule classification and state modeling (`pt:capability/rule-classification-and-state-modeling`) and Meaning approval (`pt:capability/meaning-approval`) are where proposals are drafted and decided in `pt:journey/existing-product-ontology-build` (open question 1).
- Specifications: [`../specifications/rule-proposal-for-stewards.feature`](../specifications/rule-proposal-for-stewards.feature)
- Rules: [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md); guidelines rule 5 (Established).
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police").

## Open questions

1. **Receiving subdomain.** The context maps carry the methods to Knowledge acquisition & practitioner research; the graph relates the rule-proposal capability to Catalog stewardship & change control, and in this journey the capabilities that use proposals (Rule classification and state modeling, Meaning approval) sit in Catalog stewardship & change control. Needs agreement from `pt-product-ontology`.
2. **What comes back.** The row runs one way; whether teams' experience of the method returns to Domain agent methods, and on what consent, is not recorded.
3. **Coupling pattern.** Section 2 of the Technical context map records "open host service" for Knowledge Engineering and Delivery Practices & Tooling to Product Teams, not for AI & Agent Engineering; this contract relies on design principle 2.
4. **Route of publication.** `tech:journey/domain-agent-method-release` publishes a method through Adoption documentation and Adoption support (stage 6, Packaging & dissemination), while this row runs straight from Domain agent methods; no row runs from Domain agent methods to Packaging & dissemination.
5. Needs agreement from `pt-product-ontology`: the Product Team side is stated only as its context map states it.
