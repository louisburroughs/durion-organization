---
id: tech:catalog/capability/rule-proposal-for-stewards
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/rule-proposal-for-stewards]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Domain agent methods; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Is there a method for building an ontology from a product that already exists ...?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Ontology engineering methods | Domain agent methods | knowledge-engineering method"; section 2, AI & Agent Engineering shared kernel and Knowledge Engineering partnership; section 4, "Domain agent methods | domain agent methods | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Releasing a domain agent method)
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 13)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; basis "map"; none agreed)
  - guidelines/product-ontology/README.md (rules 5 and 6, Established; rule 16, Proposed)
  - guidelines/product-ontology/03-knowledge-authority.md (Evidence is not policy; Four kinds of rule; Human semantic stewardship; all Established)
  - guidelines/product-ontology/07-domain-agents.md (Who may invent; Asking the steward; Proposed)
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - tech:catalog/capability/agent-tooling-from-methods
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
---

# Rule proposal for stewards

Defines how domain agents draft candidate rules, labelled as proposals, for human stewards to decide meaning (graph description). It is a method: it says how a proposal is written, labelled and classified and where it stops; it drafts no team's rules, decides no meaning and approves nothing in any team's catalog.

## Where it sits

Subdomain **Domain agent methods**, in the Technical Team's **AI & Agent Engineering** domain ("How domain agents research, find ambiguities and propose rules, with human stewards deciding meaning"). The subdomain says where the responsibility sits; it does not act.

- **Ontology engineering methods** (Knowledge Engineering, partnership "Domain agents apply the knowledge-engineering methods"): the context map carries "Ontology engineering methods | Domain agent methods | knowledge-engineering method | Domain agents follow the knowledge-engineering lifecycle". The four kinds of rule a proposal is classified into come from that lifecycle (guide 3).
- **Same domain** (shared kernel "Agent, tool, generator, permission mapping"): Agent-led domain research and Ambiguity detection sit beside it in Domain agent methods; *Agent tooling from methods* in Automation & agent tooling turns a published method into tooling ("agent tooling" row).
- **Product Teams:** the method goes out on "Domain agent methods | domain agent methods | Out to the team" (Technical context map, section 4), received in **Knowledge acquisition & practitioner research** ("Into the Product Team", Product Team context map). The graph also relates this capability to **Catalog stewardship & change control** ("decision by human stewards on which proposals become accepted meaning"), which says where proposals are used, not where the method crosses: both subdomains sit in the Product Team's Product Ontology domain and may share a model (Open questions 3). Cross-domain contract: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md).
- **External party:** AI model providers ("AI model providers | Domain agent methods | models, APIs | Two-way"), reached only through an anti-corruption layer (Technical context map, section 3). The method names no model or provider.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent methods engineer (`tech:role/agent-methods-engineer`): "the methods by which domain agents research, find ambiguities and propose rules for human stewards to decide".
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Fit of agent rule proposals with the ontology lifecycle and steward decisions".
- **Named in this journey's stage 13** (`pt:journey/existing-product-ontology-build`): Catalog steward, Domain modeler and Product engineer (Product Team). The Agent methods engineer is not named in the stage (Open questions 5).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI drafts how proposals are written and labelled; a role holder approves, because the method fixes where human stewards decide." The graph does not name the role holder; this entry takes the accountable role, the Agent methods engineer (Open questions 4).

## Starts when

- In `tech:journey/domain-agent-method-release`: stage 3, "Design of the research, ambiguity-detection and rule-proposal steps", after alignment with the knowledge-engineering lifecycle (stage 2); and stage 5, "Check that stewards, not agents, decide meaning", with Meaning approval (Product Team).
- In this journey (`pt:journey/existing-product-ontology-build`), stage 13, "Classification of rules, decision records and state models": a Product Team classifying the rules found in its existing product (with Rule classification and state modeling, Model decision record, ADR and DDR practice and Reverse engineer existing product) uses the approved method for how its agents put those rules to its stewards. The Technical Team supplies the method; the team applies it.

## Ends when

The Agent methods engineer has approved a version of the rule-proposal method, and it is available to Product Teams on the "domain agent methods" link; or has declined it, and it does not stand. In this journey the capability's part ends when the team has the approved method to apply in stage 13; the proposals the team's agents draft go on to evidence gathering (stage 14), team agreement (stage 15) and Meaning approval (stage 16), which are the team's own.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate), a guideline or a catalog rule:

- **A proposal is labelled and kept apart from fact.** Invented material is labelled as a proposal, kept apart from facts, with what it builds on and what must be decided to adopt it (guide 7, "Who may invent", Proposed; rule 16, Proposed).
- **Every proposed rule has a kind.** It is classified as an external constraint, a domain invariant, an application policy or a configurable policy (guide 3, "Four kinds of rule", Established).
- **No source, no external constraint or invariant.** An external constraint or invariant needs a cited source, and an external constraint records the jurisdiction it applies in; a plausible AI-generated rule is not treated as an established industry fact (guide 3, Established; rule 6, Established). Without a source the point stays an open question, which in this journey goes to stage 14, "Gathering of evidence for unsupported rules".
- **Stewards decide meaning.** "Domain agents propose; human stewards decide meaning" (rule 5, Established); a proposal becomes knowledge only when a steward approves it into the catalog (guide 3; guide 7; [Product Team policy](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md)). AI must not make consequential decisions on its own (guide 3, Human semantic stewardship, Established).
- **A rule found in an existing product is a draft.** What Reverse engineer existing product draws from an existing product's code, decision records, stories and business-rule documents is an ontology draft "that the Product Team reviews and agrees" (Technical domain map, Decisions from review); under this method a rule found there is put to the stewards as a proposal like any other.
- **Ask only what changes the model.** An agent puts a point to the steward only where its answer would change a journey's stages, a capability's owner or a specification's outcome, and parks the rest (guide 7, "Asking the steward", Proposed).
- **A drafted method version is not an approved one.** Nothing goes to Product Teams until a role holder has approved it (graph mode reason).
- **It binds no team and runs nothing.** The Technical Team runs no domain agent for a team and decides no meaning in a team's catalog; a team applies the method by its own choice; only standards approved by the Management Team's Standards subdomain bind (Technical domain map, purpose).

Not settled; each is an open question:

- How a method version is tested for keeping proposals labelled and leaving decisions to human stewards (Open questions 1).
- Whether a rule proposal also carries the decision behind the rule into Model decision record (Open questions 2).
- What happens to proposals drafted under a method version that is later revised (Open questions 6).

## Trial and test

A version of this method is tried in a tools-development sandbox (stage 4 of `tech:journey/domain-agent-method-release`) before it is approved; a version put for approval before its trial has run is not approved (`tech.not-ready.method-version-not-trialled`, second confirmation cycle, Q-120). The missed-ambiguity test applies to Ambiguity detection only; no test is invented for rule proposal (open-register tech-041).

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- Product ontology guidelines, [rules 5 and 6](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page) (Established) and rule 16 (Proposed); guide 3, "Four kinds of rule" and "Human semantic stewardship" (Established); guide 7, "Who may invent" and "Asking the steward" (Proposed). No catalog entry.
- Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"). No catalog entry.
- No law is stated here. The method requires that an external constraint name its jurisdiction; it states none itself.

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 13. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/domain-agent-method-release` (stages 3 and 5), `tech:journey/ontology-method-development` (stage 4), `tech:journey/wrong-rule-lesson-feedback` (stage 4), `pt:journey/meaning-approval` (stage 1) and `pt:journey/initial-ontology-establishment` (stage 12).

## Specification

[`../specifications/rule-proposal-for-stewards.feature`](../specifications/rule-proposal-for-stewards.feature)

## Contract

[`../contracts/rule-proposal-for-stewards.md`](../contracts/rule-proposal-for-stewards.md) (draft). Cross-domain: [`../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md) (draft), for the "domain agent methods" row.

## Personal data

None is needed to define the method. A team applying it may draft proposals from practitioner evidence; that evidence stays with the team under its own research safeguards.

## Open questions

1. **Testing the method.** Decided: no separate test is defined for keeping proposals labelled and leaving decisions to human stewards; the version's sandbox trial (stage 4 of `tech:journey/domain-agent-method-release`) and the Agent methods engineer's approval are the check (open-register tech-041). `tech.undecided.proposal-labelling-check-not-defined` is no longer raised (open-register-2 CONFIRMATIONS point 16). The graph no longer carries the earlier stage 5 gap (checked 10 December 2026).
2. **Decision behind a rule.** "Whether Model decision record also holds the decision behind each business rule, or only modeling and context-boundary choices, is not stated" (gap, this journey, stage 13). Whether a rule proposal must name where its decision is recorded depends on it. Needs agreement from `pt-product-ontology`.
3. **Receiving subdomain.** Decided (second confirmation cycle, 10 December 2026, Q-055, agreed with `pt-product-ontology`): the method goes to Knowledge acquisition & practitioner research on the "domain agent methods" row, and no row goes to Catalog stewardship & change control; Rule classification and state modeling uses the method inside the Product Ontology domain. The graph edge to Catalog stewardship & change control stays. `tech.undecided.rule-proposal-method-receiver-not-agreed` is retired with no replacement.
4. **Approver.** The mode reason says "a role holder"; this entry takes the accountable role. Whether the Ontology methodologist also approves is not recorded.
5. **Stage 13 roles.** The stage names no Technical Team role although it uses two Technical Team method capabilities beside this one.
6. **Revision.** Whether proposals drafted under an earlier version of the method are re-checked when the method is revised is not recorded.
7. **Drafting agents and the AI agent standards.** "Whether the approved AI agent standards apply to the agents that draft the ontology, or only to the product's agent in production, is not stated" (gap, this journey, stage 21). The agents that follow this method are drafting agents.
8. **Role question, parked:** who holds the Agent methods engineer role is a role question for the Management domain map's open questions.
