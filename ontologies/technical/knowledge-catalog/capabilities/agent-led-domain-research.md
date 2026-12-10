---
id: tech:catalog/capability/agent-led-domain-research
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/agent-led-domain-research]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Domain agent methods; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (section 1, "Ontology engineering methods | Domain agent methods | knowledge-engineering method" and "Domain agent methods | Automation & agent tooling | agent tooling"; section 2, AI & Agent Engineering shared kernel and Knowledge Engineering partnership; section 3, "AI model providers | Domain agent methods"; section 4, "Domain agent methods | domain agent methods | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Developing an ontology engineering method, stage 4; Releasing a domain agent method)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; basis "map"; none agreed)
  - guidelines/product-ontology/README.md (rules 2, 5 and 6, Established; rules 16 and 18, Proposed)
  - guidelines/product-ontology/02-lifecycle.md (step 4, Knowledge acquisition)
  - guidelines/product-ontology/03-knowledge-authority.md (Evidence is not policy, Established)
  - guidelines/product-ontology/07-domain-agents.md (Research; Jurisdiction; Proposed)
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/rule-proposal-for-stewards
  - tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
---

# Agent-led domain research

Defines how domain agents gather and cite evidence about a domain, following the knowledge-engineering lifecycle (graph description). It is a method: it says where an agent may look, how what it finds is cited and kept as evidence, and where it stops. It researches no team's domain, puts nothing into any team's RAG or catalog and decides no meaning.

## Where it sits

Subdomain **Domain agent methods**, in the Technical Team's **AI & Agent Engineering** domain ("How domain agents research, find ambiguities and propose rules, with human stewards deciding meaning"). The subdomain says where the responsibility sits; it does not act.

- **Ontology engineering methods** (Knowledge Engineering; partnership "Domain agents apply the knowledge-engineering methods"): the context map carries "Ontology engineering methods | Domain agent methods | knowledge-engineering method | Domain agents follow the knowledge-engineering lifecycle". The graph relates this capability to that subdomain as "source of the knowledge-engineering method agents follow". No cross-domain contract is written for that row; its owner is Knowledge Engineering.
- **Same domain** (shared kernel "Agent, tool, generator, permission mapping"): Ambiguity detection and Rule proposal for stewards sit beside it in Domain agent methods; *Agent tooling from methods* in Automation & agent tooling turns a published method into tooling ("agent tooling" row).
- **Product Teams:** the method goes out on "Domain agent methods | domain agent methods | Out to the team" (Technical context map, section 4), received in **Knowledge acquisition & practitioner research** ("Into the Product Team", Product Team context map). The graph relates this capability to the same subdomain ("receipt and application of the agent research methods"), so map and graph agree here. Cross-domain contract: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md).
- **External party:** AI model providers ("AI model providers | Domain agent methods | models, APIs | Two-way"), reached only through an anti-corruption layer (Technical context map, section 3). The method names no model or provider.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent methods engineer (`tech:role/agent-methods-engineer`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Alignment of the research method with the knowledge-engineering lifecycle".
- **Named in this journey's stage 4** (`tech:journey/ontology-method-development`): Agent methods engineer and Ontology methodologist.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft and test the research method on real domains; a role holder approves each version before teams rely on it." The graph does not name the role holder; this entry takes the accountable role, the Agent methods engineer (Open questions 3). Whose "real domains" a version is tested on is not recorded (Open questions 4).

## Starts when

- In this journey (`tech:journey/ontology-method-development`), stage 4, "Alignment with domain agent methods": an ontology engineering method has been drafted or revised (stage 3, Domain modeling and context mapping method, Knowledge graph and catalog method, Reverse engineer existing product), and the research method agents follow is to be aligned with it. The method change reaches Domain agent methods as an agreed "method revised" message on the existing row "knowledge-engineering method" (Technical decisions-steward-survey, Knowledge Engineering 11; Open questions 1).
- Also in `tech:journey/domain-agent-method-release`, stage 3, "Design of the research, ambiguity-detection and rule-proposal steps", after alignment with the knowledge-engineering lifecycle (stage 2).

## Ends when

The Agent methods engineer has approved a version of the research method, and it is available to Product Teams on the "domain agent methods" link and to Automation & agent tooling on the "agent tooling" row; or has declined it, and it does not stand, and a version approved earlier is unchanged. In this journey the capability's part ends there; validation beyond its origin (stage 5), packaging (stage 6) and the offer with coaching (stage 7) follow in other capabilities.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate), a guideline or a catalog rule:

- **What an agent finds is evidence.** Research findings are evidence, never policy on their own; they become knowledge only when a steward approves them into the catalog (rule 2, Established; guide 3, Established; [Product Team policy](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md)).
- **Every external fact is cited.** Each is cited with its source; useful documents become RAG candidates, added with provenance and licence (guide 7, Research, Proposed; guide 2, step 4, "Index them in RAG with provenance").
- **Only allowed sources.** Agents research only from an allow-list of sources recorded with the ontology, each agent with its own list chosen for its domain (guide 7, Research, Proposed). A source not on the list is not used.
- **Binding points from regulators and standards bodies, with a jurisdiction.** For anything that binds the product, regulators, the law itself and standards bodies are preferred; practitioner sites are for methods and ideas, not requirements; the jurisdiction is named, US first, then where Canada differs, and one country's rule is never presented as universal (guide 7, Research and Jurisdiction, Proposed; rule 18, Proposed).
- **A plausible AI-generated rule is not a fact.** No finding is put forward as an established industry fact without a source (rule 6, Established); turning findings into candidate rules is *Rule proposal for stewards*.
- **A drafted method version is not an approved one.** Nothing goes to Product Teams until a role holder has approved it (graph mode reason).
- **It binds no team and runs nothing.** The Technical Team runs no domain agent for a team and decides no meaning in a team's catalog; a team applies the method by its own choice; only standards approved by the Management Team's Standards subdomain bind (Technical domain map, purpose; [policy](../policies/product-teams-stay-accountable-for-their-ontologies.md)).

Not settled; each is an open question:

- How a change of an ontology engineering method reaches Domain agent methods (Open questions 1).
- On whose domains a version of the research method is tried (Open questions 4); the sandbox trial before approval is decided (Open questions 2).
- Whether research the method guides with practitioners falls under the practitioner research safeguards (Open questions 5).

## Trial and test

A version of this method is tried in a tools-development sandbox (stage 4 of `tech:journey/domain-agent-method-release`) before it is approved. The missed-ambiguity test applies to Ambiguity detection only; no test is invented for domain research (open-register tech-041).

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- [Domain agents propose; human stewards decide meaning](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md) (Product Team, draft).
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- Product ontology guidelines, [rules 2, 5 and 6](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page) (Established), rules 16 and 18 (Proposed); guide 3, "Evidence is not policy" (Established); guide 7, "Research" and "Jurisdiction" (Proposed). No catalog entry.
- No law is stated here. The method requires that a binding point name its jurisdiction; it states none itself.

## Used by

- `tech:journey/ontology-method-development`, "Developing an ontology engineering method", stage 4. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/domain-agent-method-release` (stage 3), `tech:journey/agent-requirements-proposal` (stage 1), `tech:journey/agent-incident-learning` (stage 3) and `pt:journey/practitioner-research-round` (stage 5).

## Specification

[`../specifications/agent-led-domain-research.feature`](../specifications/agent-led-domain-research.feature)

## Contract

[`../contracts/agent-led-domain-research.md`](../contracts/agent-led-domain-research.md) (draft). Cross-domain: [`../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md) (draft), for the "domain agent methods" row; its "Exposed" table still lists the research method as open.

## Personal data

None is needed to define the method. A team applying it may gather evidence that holds personal data, for example from practitioners; that evidence stays with the team under its own safeguards.

## Open questions

1. **Hand-off from ontology methods.** Decided: a revised ontology engineering method reaches Domain agent methods as an agreed "method revised" message on the existing row "knowledge-engineering method", with no new capability (Knowledge Engineering 11; this domain agrees). Still open: what a revision obliges the agent methods to change.
2. **Testing the method.** Decided: the trial in a tools-development sandbox (stage 4 of `tech:journey/domain-agent-method-release`) is the check, and no separate test is invented for research (open-register tech-041); a version put for approval before its trial has run is not approved (`tech.not-ready.method-version-not-trialled`, second confirmation cycle, Q-120). Nothing beyond the trial is recorded.
3. **Approver.** The mode reason says "a role holder"; this entry takes the accountable role. Whether the Ontology methodologist also approves is not recorded.
4. **Trial domains.** The mode reason says AI tests the method "on real domains". Whether that means the Technical Team's own sandboxes (`tech:journey/domain-agent-method-release`, stage 4) or a Product Team's domain, and on what consent, is not recorded.
5. **Practitioner evidence.** Interviews and observation by agents sit in *Agent-conducted practitioner interviews* (row "interview & observation agents"); whether the research method also covers evidence from practitioners, and so the practitioner research safeguards, is not recorded.
6. **Revision.** Whether evidence gathered under an earlier version of the method is re-checked when the method is revised is not recorded.
7. **Role question, parked:** who holds the Agent methods engineer role is a role question for the Management domain map's open questions.
