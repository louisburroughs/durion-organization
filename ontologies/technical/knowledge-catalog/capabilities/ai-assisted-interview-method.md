---
id: tech:catalog/capability/ai-assisted-interview-method
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/ai-assisted-interview-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason, owner and contributing role, and relations to pt:subdomain/knowledge-acquisition-practitioner-research and tech:subdomain/domain-agent-methods)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Practitioner research methods)
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, rows "practitioner evidence" and "interview & observation agents"; section 2, "Knowledge Engineering → Product Teams, Open host service" and "Knowledge Engineering ↔ AI & Agent Engineering, Partnership"; section 3, "Domain practitioners | Practitioner research methods | method pilots"; section 4, Product Teams row "Practitioner research methods | practitioner research methods | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Knowledge acquisition & practitioner research | practitioner research methods | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Equipping a new product ontology, stage 5; Releasing a practitioner research method, stage 1; Updating practitioner research safeguards after an outside change, stage 3; Adapting practitioner interviews for agents, stage 1)
  - guidelines/product-ontology/04-practitioner-research.md (introduction, "Probe past the screen" and "From evidence to approved knowledge", Established; Safeguards, Proposed)
  - mgmt:rag/organizational-operating-model
  - tech:catalog/capability/practitioner-research-safeguards
  - tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/capability/practitioner-interviews-and-observation
---

# AI-assisted interview method

Maintains the method for structured, AI-assisted interviews of domain practitioners (graph description).

## Where it sits

Subdomain **Practitioner research methods**, in the Technical Team's **Knowledge Engineering** domain: "Methods and safeguards for AI-assisted interviews and observation of domain practitioners" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The method reaches Product Teams on the row "Practitioner research methods | practitioner research methods | Out to the team" (Technical context map, section 4), which the Product Team map receives in **Knowledge acquisition & practitioner research** ("practitioner research methods | Into the Product Team"). The coupling is an **open host service**: "Methods, templates and coaching. Each team stays accountable for its own ontology" (section 2). The cross-domain contract for that row already exists and names the interview method among what it exposes. The graph relates the capability to the same Product Team subdomain ("interviews run with the method").

Inside the Technical Team, the method is carried to **Domain agent methods** (AI & Agent Engineering) on the row "Practitioner research methods | Domain agent methods | interview & observation agents" ("Agents conduct structured interviews and observation", section 1; graph relation "source of interview and observation agents"); the domains couple as a partnership (section 2). A cross-domain contract for that row is written with this entry. Interview findings feed the modeling lifecycle on the row "practitioner evidence" to Ontology engineering methods (section 1). Domain practitioners take part in method pilots ("method pilots | Two-way", section 3), through an anti-corruption layer as every external party does.

Not this capability: the method for observing practitioners at work sits in *Practitioner observation method*; the safeguards interviews must follow sit in *Practitioner research safeguards*; adapting the method so agents can run sessions sits in *Agent-conducted practitioner interviews* (Domain agent methods); running interviews sits in the Product Team's *Practitioner interviews and observation*.

## Roles

- **Accountable:** Practitioner research methodologist (`tech:role/practitioner-research-methodologist`).
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`): "Interview agents built on the method".
- Named with it at stage 5 of `tech:journey/new-product-ontology-start`: the Practitioner researcher (Product Team), who uses the method in the team's own research. At stage 1 of `tech:journey/practitioner-research-method-release`: the Ontology methodologist.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Designing how practitioners are interviewed needs a person's judgement about people and trust; AI helps draft guides and analyse results." An AI agent may draft interview guides and compare or analyse in a session a person drives; a person holding the Practitioner research methodologist role sets the method.

## Starts when

- In `tech:journey/new-product-ontology-start` (stage 5, "Set-up of practitioner research"): a newly authorized venture or a Product Team starting its ontology has been introduced to the ontology methods, has begun its domain model and searched the registry (stages 2 to 4), and sets up its practitioner research.
- In `tech:journey/practitioner-research-method-release` (stage 1, "Design of the interview or observation method"): a need for a new or improved interview method is found.
- In `tech:journey/practitioner-safeguard-update` (stage 3): the safeguards are revised after an outside change and the method is brought into line with them.
- In `tech:journey/agent-interview-method-adaptation` (stage 1): the method is taken in for adaptation to agent-run sessions.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: a person holding the Practitioner research methodologist role has set the method, new or revised, carrying the practitioner research safeguards that have been set; a new method has been piloted against success criteria written beforehand (Knowledge Engineering 8); and it is available to Product Teams on the open host service and to Domain agent methods. In `tech:journey/new-product-ontology-start`, the Product Team has the method it needs to set up its practitioner research. What follows is not this capability: running the interviews sits in the Product Team's *Practitioner interviews and observation*; telling teams that the method changed has no capability (open question 4).

## Exceptions

Settled by a domain map, a context map, the guidelines, the operating model or a catalog rule:

- **What the method asks of an interview.** Interviews follow the knowledge needs identified in the domain model, capabilities and specifications; the interviewer probes past screens, clicks and existing procedures to the business goal, value, decisions, inputs, outcomes, exceptions and constraints; for each task it asks what outcome is sought, why it matters, what triggers it, who is involved, what information is needed, how success is measured and whether it could be automated, assisted, accelerated or enriched; what people say is compared with what they do, and current software is not assumed to define the future process (guide 4, introduction and "Probe past the screen", *Established*; operating model, section on practitioner research). Guide 4 tags these *Established*; the guidelines as a whole are draft (open question 5).
- **What becomes of the findings.** Findings are recorded as attributed evidence in RAG; domain agents compare accounts with references and other interviews; human stewards and practitioners validate interpretations before they become approved catalog knowledge (guide 4, "From evidence to approved knowledge", *Established*). Findings are evidence, not policy ([Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md), Product Team; operating model: "Research findings are evidence, not automatically policy").
- **A draft is not the method.** An interview guide or method revision drafted with AI help stands only once the Practitioner research methodologist has set it (graph mode reason; candidate).
- **The method carries the safeguards and sets none.** What interviews must follow on consent, data, access and retention sits in *Practitioner research safeguards* ([policy](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md), *Proposed*). The method states which safeguards it carries and adds no privacy requirement, retention period or jurisdiction of its own.
- **The Product Team runs the research.** "The Technical Team owns the research methods and the interview-agent tooling. The Product Team runs the research" (guide 4). The method approves or stops no team's research, runs no interview, obtains no consent and holds no research records; the Technical Team runs nothing in production (Technical context map, design principles 1 and 2; [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md)). Teams take the method up because it helps; only a standard approved in the Management Team's Standards subdomain binds a team.

Not settled; each is an open question:

- How consent is obtained and recorded in an interview (open question 1).
- Which jurisdictions' law applies to interviewing and recording practitioners (open question 2).
- What "attributed" evidence names when personal details stay out of the catalog and the graph (open question 3).
- How teams and Domain agent methods learn that the method changed (open questions 4 and 6).

## Rules it depends on

- [Practitioner research safeguards: consent, minimal data, restricted access, defined retention](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md) (Technical Team, draft; the safeguards are *Proposed*).
- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).

## Jurisdiction

No law is stated here. The method describes how interviews are structured; the legal points they raise (consent to record, research participants' privacy) are carried by the safeguards, and the RAG holds no source on them for the US (federal, Delaware or the states where practitioners are, which are not recorded) or Canada (federal or any province). Beyond the US and Canada (for example the EU or the UK), interviewing practitioners there would bring further privacy law; not researched.

## Used by

- `tech:journey/new-product-ontology-start`, "Equipping a new product ontology", stage 5, Set-up of practitioner research. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/practitioner-research-method-release` (stage 1), `tech:journey/practitioner-safeguard-update` (3), `tech:journey/agent-interview-method-adaptation` (1).

## Specification

[`../specifications/ai-assisted-interview-method.feature`](../specifications/ai-assisted-interview-method.feature)

## Contract

[`../contracts/ai-assisted-interview-method.md`](../contracts/ai-assisted-interview-method.md) (draft), and the cross-domain contract for the row "interview & observation agents", written with this entry: [`../contracts/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md`](../contracts/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md) (draft). The row to Product Teams is carried by the existing [`practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`](../contracts/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md).

## Personal data

None in the method: it describes how interviews are structured and names no person. Interview guides it offers hold questions, not answers. Recordings, transcripts and consent are research records, personal data held by the Product Team that runs the research, not here.

## Open questions

1. **Consent.** How a practitioner's consent is obtained and recorded is not defined (gap, `pt:journey/practitioner-research-round`, stage 3); the method cannot say at what point of an interview it is asked (`tech.undecided.consent-recording-not-defined`).
2. **Jurisdiction.** Which US states' (and, if practitioners there are interviewed, Canadian) privacy and recording-consent rules apply is not recorded (gap, `tech:journey/practitioner-research-method-release`, stage 2); `bss.undecided.privacy-jurisdictions-in-scope`.
3. **Attributed evidence.** Guide 4 (*Established*) records findings as "attributed evidence", while its proposed safeguard keeps personal details out of the catalog and the graph; what the attribution names is not defined (`pt:catalog/capability/practitioner-interviews-and-observation`, open question 5). Needs agreement from `pt-product-ontology`.
4. **Notice of a changed method.** No capability covers telling teams that a research method changed, and there is no record of which teams use which research method (gap, `tech:journey/practitioner-safeguard-update`, stage 4); `tech.undecided.interview-method-change-notice-not-defined`.
5. **Standing of the method.** Guide 4 tags the interview practice *Established*, but the guidelines are draft and approved in Standards only as far as recorded; whether any part binds a team is read from the accountability policy, not from the tag. Needs agreement from `mgmt-shared-operations`.
6. **Hand-off to agent methods.** How a revised method reaches Domain agent methods is not defined beyond the context-map row; needs agreement from `tech-ai-agent-engineering`.
7. **Role question, parked:** who holds the Practitioner research methodologist role belongs in the Management domain map's open questions.
