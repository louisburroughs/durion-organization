---
id: tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
status: accepted
steward: tech:role/agent-methods-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/domain-agent-methods
  to: pt:subdomain/knowledge-acquisition-practitioner-research
  carries: "domain agent methods"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/domain-agent-methods, pt:subdomain/knowledge-acquisition-practitioner-research]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/domain-models/journey-map.md, guidelines/product-ontology/README.md, guidelines/product-ontology/03-knowledge-authority.md, guidelines/product-ontology/07-domain-agents.md, tech:catalog/capability/rule-proposal-for-stewards, tech:catalog/specification/rule-proposal-for-stewards, tech:catalog/contract/rule-proposal-for-stewards, tech:catalog/contract/agent-led-domain-research, tech:catalog/contract/ambiguity-detection, tech:catalog/contract/agent-conducted-practitioner-interviews, pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog, "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-055)", pt:catalog/contract/practitioner-interviews-and-observation, pt:catalog/contract/rule-classification-and-state-modeling]
---

# Domain agent methods to Knowledge acquisition & practitioner research, domain agent methods: cross-domain contract

Promises every Product Team the approved domain agent methods (the research, ambiguity-detection and rule-proposal methods, and the agent-conducted interview method), made available once and applied by the team's choice to its own ontology work; and promises that nothing on this link decides meaning, approves a rule, runs an agent for the team or requires anything of it.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Domain agent methods | domain agent methods | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically and agree on its direction. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. Decided (second confirmation cycle, 10 December 2026, Q-055): the receiving subdomain stays Knowledge acquisition & practitioner research and no row goes to Catalog stewardship & change control. Both are subdomains of the Product Team's Product Ontology domain, which may share a model, so Rule classification and state modeling may use a method the domain received on this row. The graph edge `tech:capability/rule-proposal-for-stewards` `relates_to` Catalog stewardship & change control stays; it says where proposals are used, not where the method crosses (open question 1).

## Owner

Domain agent methods (Technical Team, AI & Agent Engineering) owns the meaning of each method: how domain agents research, find ambiguities and propose rules. Knowledge acquisition & practitioner research (Product Team, Product Ontology) is its customer; the team's own ontology, its proposals and every decision of meaning stay with the team. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities: `tech:capability/rule-proposal-for-stewards`, `tech:capability/agent-led-domain-research` and `tech:capability/ambiguity-detection` (same subdomain; Technical domain map, "research, find ambiguities and propose rules"), each with its capability contract. `tech:capability/agent-conducted-practitioner-interviews` also emits its published method on this contract (its tool design, event `agent-interview-method-published`).

Events on this link, each emitted by the approve or publish operation of its source capability: `tech:event/rule-proposal-for-stewards/rule-proposal-method-approved`, `tech:event/agent-led-domain-research/domain-research-method-approved`, `tech:event/ambiguity-detection/ambiguity-detection-method-approved` and `tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published`. The Product Team side consumes the first three (Q-055: in `rule-classification-and-state-modeling`, `rag-source-curation` and `evidence-handoff`; the receiving operations are the Product Team's choice).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved rule-proposal method | How a domain agent writes, labels and classifies a candidate rule and where it stops, leaving meaning to human stewards | no | Once the Agent methods engineer has approved the version (`tech:catalog/contract/rule-proposal-for-stewards`, guarantee 4) |
| The approved research method | How domain agents gather, cite and keep evidence from allowed sources, naming the jurisdiction of a binding point | no | Once the Agent methods engineer has approved the version (`tech:catalog/contract/agent-led-domain-research`, guarantee 4) |
| The approved ambiguity-detection method | How domain agents find ambiguous or conflicting terms and rules and report them without picking a winner | no | Once the Agent methods engineer has approved the version (`tech:catalog/contract/ambiguity-detection`, guarantee 5) |
| The agent-conducted interview method | How an agent takes part in structured practitioner sessions, with the safeguards it carries | no | Once the Agent methods engineer has completed the version and, for a new version, its pilot has been judged (`tech:catalog/contract/agent-conducted-practitioner-interviews`, guarantees 2 and 7) |

## Required

Nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to take a method. Nothing of a team's proposals or decisions is required on this link (open question 2).

## Permitted interactions

Kind of interface: a service offered once to every team (*Proposed:* an **open host service** under the Technical context map's design principle 2, "Product Teams adopt Technical Team assets because they work"; section 2 names no coupling row for AI & Agent Engineering → Product Teams, open question 3). It is never an approval gate (context-map design rules), and it is not a published constraint: only standards approved by the Management Team's Standards subdomain and Business Support's security and privacy policies bind a team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Domain agent methods | Make approved versions of its methods available; say what each requires of a proposal | Draft or classify the team's own rules; decide meaning or approve a rule into the team's catalog; run a domain agent for the team; require the team to apply a method; pass on an unapproved version |
| Knowledge acquisition & practitioner research | Take a version or not; apply it to its own ontology work; have its own stewards decide every proposal | Nothing on this link binds the team; whether a method becomes required is a matter for the standards path, not this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Domain agent method | Technical Team | In the glossary (draft) |
| *Proposed.* Rule proposal | none | Proposed in this run's notes for the Technical glossary |
| Approved catalog | Product Team | In the glossary (draft); where a proposal becomes meaning |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team asks for a method and no version has been published to Product Teams | `tech.not-ready.domain-agent-method-not-published` | Waits for, or asks for, a published version |
| A drafted version would be passed to a team before the Agent methods engineer has approved it | `tech.not-ready.rule-proposal-method-not-approved` | Nothing reaches the team; nothing changes for it |
| A drafted version of the research method would be passed to a team before the Agent methods engineer has approved it | `tech.not-ready.domain-research-method-not-approved` | Nothing reaches the team; nothing changes for it |
| A drafted version of the ambiguity-detection method would be passed to a team before the Agent methods engineer has approved it | `tech.not-ready.ambiguity-detection-method-not-approved` | Nothing reaches the team; nothing changes for it |
| The Technical Team is asked through this link to draft or decide the team's rules, approve meaning, run an agent for the team or require the method | `tech.declined.outside-rule-proposal-for-stewards` | The team's agents draft and its stewards decide, in its own catalog work |

## Links

- Capability contracts on the Technical side: [`rule-proposal-for-stewards.md`](rule-proposal-for-stewards.md), [`agent-led-domain-research.md`](agent-led-domain-research.md), [`ambiguity-detection.md`](ambiguity-detection.md), [`agent-conducted-practitioner-interviews.md`](agent-conducted-practitioner-interviews.md). Product Team: [`practitioner-interviews-and-observation.md`](../../../product-team/knowledge-catalog/contracts/practitioner-interviews-and-observation.md) (interview-agent tooling) and [`rule-classification-and-state-modeling.md`](../../../product-team/knowledge-catalog/contracts/rule-classification-and-state-modeling.md) (rule-proposal method); the consumers of the three method events are `pt:capability/rag-source-curation`, `pt:capability/evidence-handoff` and `pt:capability/rule-classification-and-state-modeling` (Q-055); Meaning approval (`pt:capability/meaning-approval`) is where proposals are decided in `pt:journey/existing-product-ontology-build`.
- Specifications: [`../specifications/rule-proposal-for-stewards.feature`](../specifications/rule-proposal-for-stewards.feature), [`../specifications/agent-led-domain-research.feature`](../specifications/agent-led-domain-research.feature), [`../specifications/ambiguity-detection.feature`](../specifications/ambiguity-detection.feature)
- Rules: [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md); guidelines rule 5 (Established).
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police").

## Open questions

1. **Receiving subdomain.** Decided (second confirmation cycle, 10 December 2026, Q-055, agreed by `pt-product-ontology`; `context-map-cartographer` confirms no new row): Knowledge acquisition & practitioner research receives every method on this row; no row to Catalog stewardship & change control; `tech.undecided.rule-proposal-method-receiver-not-agreed` is retired with no replacement.
2. **What comes back.** The row runs one way; whether teams' experience of the method returns to Domain agent methods, and on what consent, is not recorded.
3. **Coupling pattern.** Section 2 of the Technical context map records "open host service" for Knowledge Engineering and Delivery Practices & Tooling to Product Teams, not for AI & Agent Engineering; this contract relies on design principle 2.
4. **Route of publication.** `tech:journey/domain-agent-method-release` publishes a method through Adoption documentation and Adoption support (stage 6, Packaging & dissemination), while this row runs straight from Domain agent methods; no row runs from Domain agent methods to Packaging & dissemination.
5. Needs agreement from `pt-product-ontology`: the Product Team side is stated only as its context map states it.
