---
id: tech:catalog/capability/practitioner-observation-method
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/practitioner-observation-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason, owner, contributing roles and relations to pt:subdomain/knowledge-acquisition-practitioner-research and tech:subdomain/ontology-engineering-methods)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Practitioner research methods)
  - ontologies/technical/domain-models/context-map.md (design principles 1, 2 and 4; section 1, "Practitioner research methods | Ontology engineering methods | practitioner evidence" and "Practitioner research methods | Domain agent methods | interview & observation agents"; section 2, "Knowledge Engineering → Product Teams, Open host service" and "Knowledge Engineering ↔ AI & Agent Engineering, Partnership"; section 3, "Domain practitioners | Practitioner research methods | method pilots"; section 4, Product Teams row "Practitioner research methods | practitioner research methods | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Knowledge acquisition & practitioner research | practitioner research methods | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Running a round of practitioner research, stage 2)
  - ontologies/technical/domain-models/journey-map.md (Releasing a practitioner research method, stage 1; Updating practitioner research safeguards after an outside change, stage 3; Adapting practitioner interviews for agents, stage 1)
  - guidelines/product-ontology/04-practitioner-research.md (opening paragraph, "Probe past the screen" and "From evidence to approved knowledge", Established; Safeguards, Proposed)
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - tech:catalog/capability/practitioner-research-safeguards
  - tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods
  - pt:catalog/capability/practitioner-interviews-and-observation
---

# Practitioner observation method

Maintains the method for observing domain practitioners at work and turning observations into evidence for the domain model (graph description, meaning unchanged).

## Where it sits

Subdomain **Practitioner research methods**, in the Technical Team's **Knowledge Engineering** domain: "Methods and safeguards for AI-assisted interviews and observation of domain practitioners" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

- **To Product Teams.** The method reaches them on the row "Practitioner research methods | practitioner research methods | Out to the team" (Technical context map, section 4), received in **Knowledge acquisition & practitioner research** ("practitioner research methods | Into the Product Team", Product Team context map). The coupling is an **open host service** ("Methods, templates and coaching. Each team stays accountable for its own ontology", section 2). The cross-domain contract for the row exists; it lists "the interview and observation methods" as exposed but open, because no method contract had been written.
- **To the modeling lifecycle.** "Practitioner research methods | Ontology engineering methods | practitioner evidence | Research methods feed the modeling lifecycle" (section 1). Both subdomains are in Knowledge Engineering, which shares a model (shared kernel, section 2), so no cross-domain contract is needed. The graph relates the capability to Ontology engineering methods as the "destination of practitioner evidence".
- **To agents.** "Practitioner research methods | Domain agent methods | interview & observation agents | Agents conduct structured interviews and observation" (section 1). This crosses from Knowledge Engineering to AI & Agent Engineering (partnership, section 2). The cross-domain contract for this row, written the same day with the AI-assisted interview method, now covers the observation method too.
- **Practitioners.** "Domain practitioners | Practitioner research methods | method pilots | Two-way" (section 3), through an anti-corruption layer. Only method pilots touch practitioners here; a team's research does not.

## Roles

- **Accountable:** Practitioner research methodologist (`tech:role/practitioner-research-methodologist`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`), "Fit of observation evidence into the domain-model lifecycle"; Agent methods engineer (`tech:role/agent-methods-engineer`), "Observation agents built on the method".
- Named with it at stage 2 of `pt:journey/practitioner-research-round`: the Practitioner researcher (`pt:role/practitioner-researcher`, Product Team), who chooses the research method for the team's round.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Deciding how to observe people at work and what counts as evidence needs human judgement; AI helps structure and summarise." An AI agent may draft or summarise in a session a person is driving; a version of the method stands only once a person holding the Practitioner research methodologist role has approved it.

## Starts when

- In `pt:journey/practitioner-research-round`, stage 2 ("Choice of research method"): a research question has been framed (stage 1) and the team's Practitioner researcher, with the Practitioner research methodologist, chooses how to answer it. Here the capability supplies the approved method; the choice is the team's.
- In `tech:journey/practitioner-research-method-release`, stage 1 ("Design of the interview or observation method"): a need for a new or improved observation method is found.
- In `tech:journey/practitioner-safeguard-update`, stage 3: the safeguards changed and the method is revised to match.
- In `tech:journey/agent-interview-method-adaptation`, stage 1: the method is taken in for agent-run sessions.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: an approved version of the observation method, carrying the practitioner research safeguards and, if new, piloted (Knowledge Engineering 8), is available to Product Teams and to Domain agent methods; for this journey, the team's Practitioner researcher has it to choose from. Running the observation sits in the Product Team's Practitioner interviews and observation (stage 5); turning findings into catalog knowledge sits in the team's Evidence handoff and Meaning approval.

## Exceptions

Settled by a domain map, a context map, an *Established* guideline or a catalog rule:

- **Compare what people say with what they do.** The method has observed work compared with what practitioners say, records differences for investigation, and does not take current software to define the future process (guide 4, "Probe past the screen", *Established*).
- **Probe past the screen.** What is observed is taken past screens, clicks and procedures to the business goal, value, decisions, inputs, outcomes, exceptions and constraints (guide 4, *Established*).
- **Evidence, not rules.** Observations are recorded as attributed evidence; interpretations are validated by human stewards and practitioners before they become approved catalog knowledge ([Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md); guide 4, "From evidence to approved knowledge", *Established*).
- **Under the safeguards.** The method carries the practitioner research safeguards: informed consent and authorization before recording, minimal sensitive data, restricted access, defined retention, personal details kept out of the catalog and the graph ([policy](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md), points 1 to 5; *Proposed*, not ratified).
- **A draft is not the method.** A version drafted with AI help stands only once the Practitioner research methodologist has approved it (graph mode reason; candidate).
- **The Product Team runs the research.** "The Technical Team owns the research methods and the interview-agent tooling. The Product Team runs the research" (guide 4). The Technical Team observes no team's practitioners, approves or stops no team's research, and holds no research records ([Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3; Technical context map, design principles 1 and 2).
- **Adopted by choice.** A team uses the method because it helps; it binds a team only once Standards approves it as part of the product-ontology guidelines (design principle 2; policy above, point 3).
- **Piloted before offered.** A new observation method is piloted before it is offered, against success criteria written before the pilot starts (Knowledge Engineering 8).

Not settled; each is an open question:

- How consent to be observed is obtained and recorded (open question 1).
- What "attributed" evidence from observation names, given that personal details stay out of the catalog (open question 2).
- How teams learn of a new version (open question 4).
- Which jurisdictions' law applies to observing and recording practitioners at work (open question 5).

## Rules it depends on

- [Practitioner research safeguards: consent, minimal data, restricted access, defined retention](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md) (Technical Team, draft).
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).

## Jurisdiction

No law is stated here. The RAG holds no source on consent to observe or record a person at work, or on the privacy of research participants: not for the US (federal, Delaware for the entity, or the states where practitioners are, which are not recorded) and not for Canada (federal or any province). Observation in a practitioner's workplace may also need the authorization of the practitioner's employer; no source says so or otherwise. Each point is listed in the run notes as evidence needed. Beyond the US and Canada (for example the EU or the UK), observing practitioners there would bring further privacy and workplace-monitoring law; not researched.

## Used by

- `pt:journey/practitioner-research-round`, "Running a round of practitioner research", stage 2, Choice of research method (with Agent-conducted practitioner interviews). The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/practitioner-research-method-release` (stage 1), `tech:journey/practitioner-safeguard-update` (stage 3), `tech:journey/agent-interview-method-adaptation` (stage 1). Not examined beyond what Starts when says.

## Specification

[`../specifications/practitioner-observation-method.feature`](../specifications/practitioner-observation-method.feature)

## Contract

[`../contracts/practitioner-observation-method.md`](../contracts/practitioner-observation-method.md) (draft), and the cross-domain contract for the row "interview & observation agents", extended with this entry to cover the observation method: [`../contracts/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md`](../contracts/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md) (draft). It relies on the existing [`practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`](../contracts/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md).

## Personal data

None in the method: it says how practitioners are observed and how observations become evidence, by kind, and names no person. The observation records a team makes under it (notes, recordings, consent) are personal data, held by the Product Team that runs the research, not here.

## Open questions

1. **Consent to be observed.** "How a practitioner's consent is obtained and recorded is not defined" (gap, `pt:journey/practitioner-research-round`, stage 3); existing code `tech.undecided.consent-recording-not-defined`. The method asks for consent and says no more.
2. **What attribution names.** Guide 4 (*Established*) asks for attributed evidence; its proposed safeguard keeps personal details out of the catalog and the graph. The Product Team asks the same (`pt:catalog/capability/practitioner-interviews-and-observation`, open question 5). New code `tech.undecided.observation-evidence-attribution-not-defined`. Needs agreement from `pt-product-ontology`.
4. **Notice of a new version.** No capability tells teams that a method changed, and "there is no record of which teams use which research method" (gap, `tech:journey/practitioner-safeguard-update`, stage 4); new code `tech.undecided.research-method-change-notice-not-defined`.
5. **Jurisdiction.** Which US states' (and, for practitioners in Canada, which Canadian) rules on observing and recording people at work apply; states are not recorded. Existing code `bss.undecided.privacy-jurisdictions-in-scope`.
6. **Choosing between observation and interview.** No criterion is recorded for when observation fits a research question better than an interview; the choice at stage 2 is the team's.
7. **Role question, parked:** who holds the Practitioner research methodologist role belongs in the Management domain map's open questions.
