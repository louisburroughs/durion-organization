---
id: tech:catalog/capability/ambiguity-detection
status: accepted
steward: tech:role/agent-methods-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/ambiguity-detection]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Domain agent methods; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (section 1, "Ontology engineering methods | Domain agent methods | knowledge-engineering method"; section 4, "Domain agent methods | domain agent methods | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Releasing a domain agent method; Learning from a rule found wrong)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles and journeys; basis "map")
  - guidelines/product-ontology/README.md (rules 5 and 6, Established; rules 16 and 17, Proposed)
  - guidelines/product-ontology/02-lifecycle.md (step 6, "Agent-assisted domain engineering", Established)
  - guidelines/product-ontology/07-domain-agents.md (Who may invent; Who decides; Asking the steward; Agents on the same topic cross-reference each other; Proposed)
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - tech:catalog/capability/rule-proposal-for-stewards
  - tech:catalog/contract/domain-modeling-and-context-mapping-method
  - tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
  - tech:catalog/capability/ambiguity-criteria-writing
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-071)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-84, tech3-067)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-26, tech4-078)
---

# Ambiguity detection

Defines how domain agents find ambiguous or conflicting terms and rules and raise them as open questions (graph description). It is a method: it says how a domain agent recognizes and reports an ambiguity or a conflict and where it stops; it resolves no ambiguity, decides no meaning and approves nothing in any team's catalog.

## Where it sits

Subdomain **Domain agent methods**, in the Technical Team's **AI & Agent Engineering** domain ("How domain agents research, find ambiguities and propose rules, with human stewards deciding meaning"). The subdomain says where the responsibility sits; it does not act.

- **Ontology engineering methods** (Knowledge Engineering): the context map carries "Ontology engineering methods | Domain agent methods | knowledge-engineering method | Domain agents follow the knowledge-engineering lifecycle". The domain modeling and context mapping method names Domain agent methods as a receiver on that row ([contract](../contracts/domain-modeling-and-context-mapping-method.md), outputs). The graph relates the Ontology methodologist to this capability for "Criteria for ambiguous or conflicting terms and rules from ontology engineering"; no such criteria are written yet (Open questions 1).
- **Same domain:** Agent-led domain research and [Rule proposal for stewards](rule-proposal-for-stewards.md) sit beside it in Domain agent methods; *Agent tooling from methods* in Automation & agent tooling turns a published method into tooling ("agent tooling" row).
- **Product Teams:** the method goes out on "Domain agent methods | domain agent methods | Out to the team" (Technical context map, section 4), received in **Knowledge acquisition & practitioner research** ("Into the Product Team", Product Team context map). Cross-domain contract: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md), which lists the ambiguity-detection method as exposed but open until this capability's contract was written.
- **External party:** AI model providers ("AI model providers | Domain agent methods | models, APIs | Two-way"), reached only through an anti-corruption layer (Technical context map, section 3). The method names no model or provider.

## Roles

- **Accountable:** Agent methods engineer (`tech:role/agent-methods-engineer`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Criteria for ambiguous or conflicting terms and rules from ontology engineering".
- **Named in stage 3** of `tech:journey/domain-agent-method-release`: Agent methods engineer and Ontology methodologist.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI drafts the detection method and trial results; a role holder approves it, since missed ambiguities mislead stewards." The graph does not name the role holder; this entry takes the accountable role, the Agent methods engineer.

## Starts when

- In `tech:journey/domain-agent-method-release`: stage 3, "Design of the research, ambiguity-detection and rule-proposal steps", after alignment with the knowledge-engineering lifecycle (stage 2). The journey's trigger: "A Product Team, the Knowledge Engineering domain or the Technical Team's own experiments show that domain agents need a new or revised method".
- In `tech:journey/wrong-rule-lesson-feedback`: stage 4, "Alignment of agents' rule proposal and pick-up", after the review and correction methods are revised (not taken through phase 5 here).

## Ends when

The Agent methods engineer has approved a version of the ambiguity-detection method, after it passed a trial and a missed-ambiguity test (AI & Agent Engineering 10), and it is available to Product Teams on the "domain agent methods" link; or has declined it, and it does not stand. In `tech:journey/domain-agent-method-release` the method then goes to trial in a tools-development sandbox (stage 4).

## Exceptions

Settled by a guideline, a catalog rule, a domain or context map or the graph (candidate):

- **An ambiguity is raised, not resolved.** Domain agents "research alternatives, find ambiguities and propose"; "human stewards resolve meaning" (guide 2, step 6, Established; rule 5, Established; [Product Team policy](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md), statement 1). Under the method an agent raises an ambiguous or conflicting term or rule as an open question and does not pick a meaning.
- **A question names its item and offers options.** "Each question names the item it is about, offers a few options and recommends one" (guide 7, "Asking the steward", Proposed).
- **A contradiction across agents or maps is a cross-team conflict.** The agent "doesn't pick a winner" and says what the answer would change (rule 17, Proposed; guide 7, Proposed).
- **Ask only what changes the model.** A point goes to the steward only where its answer would change a journey's stages, a capability's owner or a specification's outcome; the rest is parked in the owning domain map (guide 7, Proposed).
- **No gap is filled with a plausible rule.** Where nothing supports a meaning, the point stays open; a plausible AI-generated rule is not an established fact (rule 6, Established; guide 7, "Who may invent").
- **A drafted method version is not an approved one.** Nothing goes to Product Teams until a role holder has approved it (graph mode reason).
- **Criteria first, then trial and test.** The Ontology methodologist role writes the ambiguity criteria first, and a method version must pass a trial and a missed-ambiguity test in Domain agent methods before the Agent methods engineer role approves it (decisions-steward-survey, AI & Agent Engineering 10; needs agreement from `tech-knowledge-engineering`).
- **Six kinds, and the test's pass mark** (P-84, The Board, 10 December 2026; draft). A domain agent flags six kinds of ambiguity: a term with two meanings, an undefined term, a rule without an actor, condition or limit, a contradiction, "where" written as "who", and an unnamed jurisdiction. The missed-ambiguity test runs on seeded passages; a version passes if it finds every seeded case of three of the kinds and at least 80% of the rest. The three are a contradiction, a rule without an actor, condition or limit, and an unnamed jurisdiction: the three most likely to turn into a wrong binding rule or a legal mistake if missed (P-26, The Board, fourth open register, 11 December 2026, tech4-078; draft).
- **It binds no team and runs nothing.** The Technical Team runs no domain agent for a team and decides no meaning in a team's catalog; a team applies the method by its own choice; only standards approved by the Management Team's Standards subdomain bind (Technical domain map, purpose).

Not settled; each is an open question:

- The written criteria beyond the six kinds (Open questions 1).
- What happens to open questions raised under a method version that is later revised (Open questions 3).

## Rules it depends on

- [Domain agents propose; human stewards decide meaning](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md) (Product Team, draft).
- [Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- Product ontology guidelines, [rules 5 and 6](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page) (Established) and rules 16 and 17 (Proposed); guide 2, step 6 (Established); guide 7, "Who may invent", "Who decides", "Asking the steward" and "Agents on the same topic cross-reference each other" (Proposed). No catalog entry.
- Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"). No catalog entry.
- No law is stated here.

## Used by

- `tech:journey/domain-agent-method-release`, "Releasing a domain agent method", stage 3. The specification and contract are written for this journey.
- `tech:journey/domain-agent-method-release`, stage 5, "Missed-ambiguity test of the ambiguity-detection method".
- Also, in the graph, not taken through phase 5 here: `tech:journey/wrong-rule-lesson-feedback` (stage 4).

## Specification

[`../specifications/ambiguity-detection.feature`](../specifications/ambiguity-detection.feature)

## Contract

[`../contracts/ambiguity-detection.md`](../contracts/ambiguity-detection.md) (draft). Cross-domain: [`../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md) (draft), for the "domain agent methods" row.

## Personal data

None is needed to define the method. A team applying it may find ambiguities in practitioner evidence; that evidence stays with the team under its own research safeguards.

## Open questions

1. **Criteria.** Decided: the Ontology methodologist role writes the criteria first (decisions-steward-survey, AI & Agent Engineering 10). Closed as to where they are written (open-register tech-040): the candidate capability [Ambiguity criteria writing](ambiguity-criteria-writing.md) (`tech:capability/ambiguity-criteria-writing`, Ontology engineering methods; mode and owner role are Proposals) writes them, and this capability `requires` it; it is used at stage 2 of `tech:journey/domain-agent-method-release`. Decided (P-84, third open register, tech3-067; draft): the kinds the method must catch are six: a term with two meanings, an undefined term, a rule without an actor, condition or limit, a contradiction, "where" written as "who", and an unnamed jurisdiction. The written criteria, in Ambiguity criteria writing, are still to be written by the Ontology methodologist against these kinds.
2. **Route of publication.** The journey publishes through Adoption documentation and Adoption support (stage 7, Packaging & dissemination); no context-map row runs from Domain agent methods to Packaging & dissemination.
3. **Revision.** Whether open questions raised under an earlier version are re-checked when the method is revised is not recorded.
4. **Lessons from a rule found wrong.** `tech:journey/wrong-rule-lesson-feedback`, stage 4, carries the gap "Needs agreement from tech-ai-agent-engineering"; no context-map row carries a lesson from Ontology quality & validation tooling into Domain agent methods.
5. **Role question, parked:** who holds the Agent methods engineer role is a role question for the Management domain map's open questions.
