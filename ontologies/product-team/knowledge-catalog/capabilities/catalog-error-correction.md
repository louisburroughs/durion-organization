---
id: pt:catalog/capability/catalog-error-correction
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/catalog-error-correction]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/capability/catalog-version-history
  - pt:catalog/contract/catalog-version-history
  - pt:catalog/capability/meaning-approval
  - pt:catalog/contract/production-ai-agent-oversight
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
  - guidelines/product-ontology/03-knowledge-authority.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-007)
---

# Catalog error correction

The team can correct an approved catalog entry found to be wrong, and tell everything that relies on it (contracts, the product's AI agent tools, support answers, help content) what was wrong and since when (graph description, meaning unchanged).

## Where it sits

Subdomain **Catalog stewardship & change control**, in the Product Team's **Product Ontology** domain (`pt:subdomain/catalog-stewardship-change-control`): "The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact" (Product Team domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to four other subdomains:

- **Contracts & MCP tool catalog** (Product Team, same domain): "destination of the corrected rule; regeneration of contracts and tools". Inside one domain the subdomains share a model; the context-map row is "rules to enforce".
- **SRE** (Product Team, Product Development): "handling of the product incident the wrong rule caused". No context-map row links Catalog stewardship & change control with SRE (Open questions, 6).
- **Customer support** (Product Team, Customer Experience): "correction of answers given from the wrong entry". Row "grounded answers", carried by [`catalog-stewardship-change-control-to-customer-support-grounded-answers`](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md).
- **Customer onboarding & education** (Product Team, Customer Experience): "correction of help content written from the wrong entry". Row "approved knowledge", carried by [`catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge`](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md).

Neither cross-domain contract lists a notice of what was wrong and since when in its "Exposed" table; each lists only "That the published language has changed" (Open questions, 5).

## Roles

- **Accountable:** Catalog steward (`pt:role/catalog-steward`).
- **Contributing:** Contract and tool curator (`pt:role/contract-and-tool-curator`), "Regeneration of contracts and MCP tools from the corrected rule"; Education content author (`pt:role/education-content-author`), "Correction of help content written from the wrong entry"; Product engineer (`pt:role/product-engineer`), "Correction of product behaviour built on the wrong entry".
- **In the journeys, from other roles:** at stage 4 of `pt:journey/ai-agent-misbehaviour` ("Finding the cause: rule, tool exposure or model"), the Catalog steward with the Contract and tool curator and the Product engineer. In `pt:journey/catalog-error-correction`, the Support specialist reports the suspected error (stage 1) and the Practitioner researcher and Domain modeler confirm it against evidence with the Catalog steward (stage 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft the correction and notify everything that relies on the entry; a role holder approves the corrected meaning and the notice." The graph names no approver beyond "a role holder"; the accountable role is the Catalog steward (Open questions, 1).

## Starts when

- The cause of a wrong action by the product's AI agent is found to be an approved rule (`pt:journey/ai-agent-misbehaviour`, stage 4, "Finding the cause: rule, tool exposure or model"; that journey hands to "Catalog error correction (pt-product-ontology)"). Written for this journey.
- A rule review, incident, support question or customer dispute shows an approved catalog entry is wrong, the error has been confirmed against evidence and it has been established when the error was in force (`pt:journey/catalog-error-correction`, trigger and stages 2 and 3; correction at stage 5).
- A product defect is found to lie in the catalog rather than the code (`pt:journey/defect-resolution`, stage 3, "Check whether the catalog or the code is wrong").
- A shared model a product adopted is found faulty or withdrawn by its governing team (`tech:journey/shared-model-fault-or-withdrawal`, stages 1 and 4).

## Ends when

The corrected entry stands in the approved catalog, the wrong version stays in the catalog history with when it was in force, and a notice of what was wrong and since when has gone to what relies on the entry: the Contract and tool curator (contracts and the product's AI agent tools), Customer support (support answers), Customer onboarding & education (help content) and Product engineering (product behaviour built on the entry). Or the Catalog steward has declined the drafted correction and the catalog is unchanged.

Regenerating contracts and tools (Contract definition, MCP catalog generation), correcting support answers and help content, changing the product's code, and halting or restoring the agent are done where they sit, not here.

## Exceptions

Settled by a source:

- **AI does not approve.** AI drafts the correction and the notice; nothing stands or is sent until a person approves (graph mode reason; [domain agents propose, stewards decide](../policies/domain-agents-propose-stewards-decide.md), point 2).
- **The entry is not approved meaning.** A draft, proposal or piece of evidence is not corrected here: the capability corrects "an approved catalog entry" (graph description). A draft changes in its own approval.
- **The wrong version is not erased.** The correction adds a version; the earlier one stays in the history as it was approved, with when it ceased to be in force (`pt:catalog/contract/catalog-version-history`, guarantee 3).
- **The catalog comes first.** Contracts, tools, code and help content follow the corrected entry, never ahead of it ([the catalog is updated before the product's behaviour changes](../policies/catalog-updated-before-behavior-changes.md), points 1 and 2).
- **Halting, restoring and reporting the agent's risk are not done here.** They sit in Production AI agent oversight, in SRE (`pt:catalog/contract/production-ai-agent-oversight`, guarantee 7; [the team owns and oversees its own AI agent](../policies/team-owns-and-oversees-its-own-ai-agent.md)).

Decided 7 December 2026 (steward survey):

- The Catalog steward approves the corrected meaning under the team's decision rights agreed in Ontology bundle setup (Product Ontology 1).
- The Technical Team's rule correction method is optional coaching; a correction does not wait for it (Product Ontology 12). It is offered at stage 5, "Correction of the entry", of `pt:journey/catalog-error-correction`, not at stage 2 (open register pt-007).
- A correction takes Data governance's approved assessment (Business Support, `bss:subdomain/data-governance-stewardship`) as input; the correction notice crosses to Customer support on the "grounded answers" row; Support request handling tells the customers given a wrong answer; a rule needing remodeling goes in as a scope change through Product roadmap & improvement, not remodeled here (Product Ontology 13; needs agreement from `pt-customer-experience`).
- A version is in force from release, so the notice's "since when" is the release that carried the wrong version (Product Evolution 16).

Not settled; each is an open question:

- When a catalog error counts as product risk to report to Enterprise risk (journey gap, same journey, stage 8) (4).

## Rules it depends on

- [The catalog is updated before the product's behaviour changes](../policies/catalog-updated-before-behavior-changes.md) (Product Team, draft, application policy).
- [Domain agents propose; human stewards decide meaning](../policies/domain-agents-propose-stewards-decide.md) (Product Team, draft, application policy).
- [The team owns and oversees its own AI agent](../policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft, application policy): where the agent's halt and its risk report sit.
- Guidelines rules 2, 3 and 5 (*Established*) and guide 3, "Change control" (*Established*). No catalog entry restates them.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/ai-agent-misbehaviour`, Halting and correcting the product's AI agent | 4, Finding the cause: rule, tool exposure or model (written for this one) |
| `pt:journey/catalog-error-correction`, Correcting a wrong catalog entry | 5, Correction of the entry |
| `pt:journey/wrong-answer-correction` | 1, Receipt of the correction notice |
| `pt:journey/catalog-change-to-market-material` | 1, Notice of the change and its impact |
| `pt:journey/defect-resolution` | 3, Check whether the catalog or the code is wrong |
| `tech:journey/shared-model-fault-or-withdrawal` | 1, Raising of the fault by the governing team; 4, Correction in each adopting product |
| `tech:journey/wrong-rule-lesson-feedback` | 1, Review and correction in the product |
| `bss:journey/data-quality-issue` | 4, Fixing at source by the owner |

Only the first journey was examined for this entry; the second was read for the order of its stages. What the others ask of the capability has not been examined beyond their stage names (Open questions, 9).

## Specification

[`../specifications/catalog-error-correction.feature`](../specifications/catalog-error-correction.feature)

## Contract

[`../contracts/catalog-error-correction.md`](../contracts/catalog-error-correction.md) (draft)

## Open questions

1. *Decided* (Product Ontology 1): the Catalog steward approves under the team's decision rights.
2. **"Since when."** The notice states since when the error was in force, which Catalog version history establishes. *Decided* (Product Evolution 16): a version is in force from release, so "since when" is the release that carried the wrong version. In `pt:journey/ai-agent-misbehaviour` no stage uses Catalog version history.
3. *Decided* (Product Ontology 13): Support request handling tells them; how is Customer support's side, in `pt:journey/wrong-answer-correction`.
4. **Risk.** When a catalog error counts as product risk to report to Enterprise risk is not stated (gap on stage 8 of `pt:journey/catalog-error-correction`). For an agent's wrong action, the risk report goes from SRE (`pt:catalog/contract/sre-to-enterprise-risk-risk-from-own-ai-agents`).
5. **What the published-language contracts carry.** The notice crosses on "grounded answers" (Product Ontology 13), but that row's cross-domain contract, and those to Customer onboarding & education and Marketing, expose only "That the published language has changed", not what was wrong and since when. No row yet carries Data governance's assessment in, or a scope change to Product roadmap & improvement.
6. **Rows that do not exist.** No context-map row carries a suspected error into Catalog stewardship & change control (from SRE, Incident response or Customer support), or the correction notice out to SRE or Product engineering (`pt:catalog/contract/production-ai-agent-oversight`, open question 8).
7. **What counts as confirmation.** In `pt:journey/catalog-error-correction` the error is confirmed against evidence (stage 2) before correction; in `pt:journey/ai-agent-misbehaviour` the cause is found at stage 4 by three roles, and who settles that the rule, and not the tool exposure or the model, is the cause is not recorded.
8. **Evidence and personal data.** The evidence that an entry is wrong may include an agent's action trail or a customer's question; whether either holds personal data is not defined (Product Team glossary, "Action trail").
9. **The other journeys** were not examined, including the Technical Team's shared-model fault and lesson journeys and Business Support's data-quality journey.
10. **The roles are candidates.** Who holds "Catalog steward" is a role question, parked in the Management domain map's open questions.
11. **No law is stated.** Whether any US federal or state law (states not listed) or Canadian law requires a business to correct or disclose a wrong rule its product or AI agent applied has no source in the RAG.
