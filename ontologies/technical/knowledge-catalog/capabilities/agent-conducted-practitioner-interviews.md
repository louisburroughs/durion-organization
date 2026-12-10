---
id: tech:catalog/capability/agent-conducted-practitioner-interviews
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/agent-conducted-practitioner-interviews]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its description, mode, mode reason, owner, contributing role and relation to tech:subdomain/practitioner-research-methods; basis "proposal"; none agreed)
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Domain agent methods; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Who owns AI governance for product AI agents?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, rows "interview & observation agents", "knowledge-engineering method" and "agent tooling"; section 2, "Knowledge Engineering ↔ AI & Agent Engineering, Partnership"; section 3, "AI model providers | Domain agent methods | models, APIs"; section 4, "Domain agent methods | domain agent methods | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Running a round of practitioner research, stage 2, and the gaps at stages 3 and 4)
  - ontologies/technical/domain-models/journey-map.md (Adapting practitioner interviews for agents; Releasing a practitioner research method, stage 3; Updating practitioner research safeguards after an outside change, stage 3)
  - guidelines/product-ontology/04-practitioner-research.md (introduction and "From evidence to approved knowledge", Established; Safeguards, Proposed; last paragraph)
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/practitioner-research-safeguards
  - tech:catalog/capability/ai-assisted-interview-method
  - tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/capability/practitioner-interviews-and-observation
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
---

# Agent-conducted practitioner interviews

Adapts interview and observation methods so that agents can run structured sessions with domain practitioners (graph description, meaning unchanged). It is a method: it says how an agent takes part in a structured session under the practitioner research safeguards; it runs no session, recruits no practitioner and holds no research records.

## Where it sits

Subdomain **Domain agent methods**, in the Technical Team's **AI & Agent Engineering** domain ("How domain agents research, find ambiguities and propose rules, with human stewards deciding meaning", Technical domain map). The subdomain says where the responsibility sits; it does not act.

- **From Knowledge Engineering** (partnership, "Domain agents apply the knowledge-engineering methods"): the interview and observation methods and their safeguards arrive on "Practitioner research methods | Domain agent methods | interview & observation agents | Agents conduct structured interviews and observation" (Technical context map, section 1; graph relation "source of the interview and observation methods and safeguards"). The knowledge-engineering lifecycle arrives on the row "knowledge-engineering method". The AI-assisted interview method entry names a cross-domain contract for the first row (`practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`), owned by Practitioner research methods; it was not in the catalog when this entry was written (Open questions 7).
- **Out to Product Teams:** the method goes on "Domain agent methods | domain agent methods | Out to the team" (Technical context map, section 4), received in **Knowledge acquisition & practitioner research** ("Into the Product Team", Product Team context map). Cross-domain contract: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md); its Exposed table does not yet name this method (Open questions 8).
- **Same domain:** Automation & agent tooling turns a published method into tooling teams run themselves ("agent tooling" row; *Agent tooling from methods*).
- **External party:** AI model providers ("AI model providers | Domain agent methods | models, APIs | Two-way", section 3), reached only through an anti-corruption layer. The method names no model or provider.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent methods engineer (`tech:role/agent-methods-engineer`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Fit of agent-run interview output with how evidence enters the ontology".
- Named with it in the journeys but not related to it in the graph: the Practitioner research methodologist (`tech:role/practitioner-research-methodologist`), at stage 2 of `pt:journey/practitioner-research-round` and stage 3 of `tech:journey/practitioner-research-method-release`; the Practitioner researcher (`pt:role/practitioner-researcher`, Product Team), who chooses a research method at stage 2 of `pt:journey/practitioner-research-round`.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Adapting interviews for agents depends on practitioners' trust and consent, so a person designs and trials it with AI help." An AI agent may draft or compare in a session a person drives; a version of the method stands only once a person holding the Agent methods engineer role has completed it. Trialling with practitioners sits in *Research method piloting* (Knowledge Engineering), not here.

## Starts when

- In `pt:journey/practitioner-research-round` (stage 2, "Choice of research method"): a research question has been framed (stage 1), and a Product Team's Practitioner researcher, with the Practitioner research methodologist, chooses how to gather the evidence. This capability's part is a published agent-conducted method the team may choose.
- In `tech:journey/agent-interview-method-adaptation` (stage 3): the interview and observation methods and safeguards have been taken in (stage 1) and checked against privacy and retention rules (stage 2).
- In `tech:journey/practitioner-research-method-release` (stage 3) and `tech:journey/practitioner-safeguard-update` (stage 3): a method or the safeguards are new or revised and the agent-run form is brought into line.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: a version of the agent-conducted method, carrying the practitioner research safeguards that have been set, has been completed by the Agent methods engineer and is available to Product Teams on the "domain agent methods" row; in `pt:journey/practitioner-research-round`, the team has chosen its method, this one or another. What follows is not this capability: running sessions with practitioners sits in the Product Team's *Practitioner interviews and observation*; piloting sits in *Research method piloting*; building runnable tooling sits in Automation & agent tooling.

## Exceptions

Settled by a domain map, a context map, the guidelines or a catalog rule:

- **The method carries the safeguards and sets none.** It is built on the safeguards set in Practitioner research methods: informed consent before recording, minimal sensitive data, restricted access, defined retention, personal details kept out of the catalog and the graph ([policy](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md), points 1 to 5, *Proposed*). It adds no privacy requirement, retention period or jurisdiction of its own (same policy, point 6; Business Support policies). Agent logs of a session are reached by the retention schedule and legal holds, which cover "AI agent logs" (Technical domain map, Decisions from review; [retention policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **A draft is not the method.** A version drafted with AI help stands only once the Agent methods engineer has completed it (graph mode reason; candidate).
- **The Product Team runs the research and its agent.** "The Technical Team owns the research methods and the interview-agent tooling. The Product Team runs the research" (guide 4). Each Product Team owns and oversees its own agent ([policy](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)). The Technical Team runs no session, recruits no practitioner, obtains no consent, holds no research records and approves or stops no team's research (Technical context map, design principles 1 and 2; [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md)).
- **A new version is piloted before it is offered.** The pilot runs inside a willing Product Team's research, is judged against success criteria written before it starts, and the judgement is recorded in Practitioner research methods (decisions-steward-survey, Knowledge Engineering 8, with Knowledge Engineering 7); this capability does not run the pilot (*Research method piloting*).
- **Chosen, not required.** A team chooses the method or not; only a standard approved in the Management Team's Standards subdomain binds a team, and the requirements for agent behaviour, autonomy and checks follow the standards path (Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?"). None is approved yet.
- **A person leads the relationship.** In the team's research, a person leads the relationship with practitioners; AI helps run, transcribe and analyse sessions (`pt:catalog/contract/practitioner-interviews-and-observation`, guarantee 4; Product Team graph mode reason). The method keeps that relationship with the team's Practitioner researcher.
- **Findings are evidence.** What an agent-run session yields is evidence, not a rule of the product, until stewards and practitioners validate it ([policy](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md); guide 4, *Established*).

Not settled; each is an open question:

- Whether an agent may conduct a session with no person present (open question 1).
- What a pilot must cover beyond the success criteria written beforehand, and what counts as a new version (open question 2).
- How consent is obtained and recorded, and which jurisdictions' law applies (open questions 3 and 4).

## Trial and test

The pilot of a new version (Knowledge Engineering 8), judged against criteria written beforehand, is the trial of this method. The missed-ambiguity test applies to Ambiguity detection only; no test is invented for the interview method (open-register tech-041).

## Rules it depends on

- [Practitioner research safeguards: consent, minimal data, restricted access, defined retention](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md) (Technical Team, draft; the safeguards are *Proposed*).
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [The team owns and oversees its own AI agent, within approved AI standards](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft).
- [Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- [Privacy requirements are published once, for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) and [the retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft), carried through the safeguards.

## Jurisdiction

No law is stated here. The RAG holds no source on consent to record an interview or observation, on research participants' privacy, on telling a person they are speaking with an AI agent, or on AI systems generally: not for the US (federal, Delaware or the states where practitioners are, which are not recorded) and not for Canada (federal or any province). Each point is listed in the run notes as evidence needed. Beyond the US and Canada (for example the EU or the UK), privacy and AI law there could change the answer; not researched.

## Used by

- `pt:journey/practitioner-research-round`, "Running a round of practitioner research", stage 2, Choice of research method. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/agent-interview-method-adaptation` (stage 3), `tech:journey/practitioner-research-method-release` (3), `tech:journey/practitioner-safeguard-update` (3).

## Specification

[`../specifications/agent-conducted-practitioner-interviews.feature`](../specifications/agent-conducted-practitioner-interviews.feature)

## Contract

[`../contracts/agent-conducted-practitioner-interviews.md`](../contracts/agent-conducted-practitioner-interviews.md) (draft). Out to Product Teams through the existing cross-domain contract [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](../contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md).

## Personal data

None in the method: it describes how an agent takes part in a session, by kind, and names no person. The research records and agent logs of a team's sessions are personal data, held by the Product Team that runs the research (Knowledge acquisition & practitioner research), not here.

## Open questions

1. **An agent alone with a practitioner.** The capability lets "agents ... run structured sessions"; the Product Team's contract promises that AI "never leads them alone" (`pt:catalog/contract/practitioner-interviews-and-observation`, guarantee 4). Whether the method may let an agent conduct a session with no person present is not decided (`tech.undecided.unattended-agent-session-not-decided`). Needs agreement from `pt-product-ontology`.
2. **Pilot before choice.** Decided: a new version is piloted before it is offered, judged against success criteria written beforehand, and the judgement is recorded in Practitioner research methods (decisions-steward-survey, Knowledge Engineering 8). Still open: `pt:journey/practitioner-research-round` names no pilot at stage 2, and what counts as a new version (against a revised one) is not stated.
3. **Consent.** How a practitioner's consent is obtained and recorded is not defined (gap, `pt:journey/practitioner-research-round`, stage 3); the method cannot say at what point an agent asks for it (`tech.undecided.consent-recording-not-defined`).
4. **Jurisdiction.** Which US states' (and, if practitioners there take part, Canadian) privacy, recording-consent and AI-disclosure rules apply is not recorded (gap, `tech:journey/agent-interview-method-adaptation`, stage 2); `bss.undecided.privacy-jurisdictions-in-scope`. No source in the RAG.
5. **Order in this journey.** The method carries the safeguards set in Practitioner research methods, but `pt:journey/practitioner-research-round` names the safeguards at stage 3, after the choice at stage 2. Needs agreement from `pt-product-ontology`.
6. **Request route.** `tech:journey/agent-interview-method-adaptation` starts when "a Product Team or Practitioner research methods asks"; no context-map row carries a Product Team's request into Domain agent methods.
7. **Inbound contract.** The cross-domain contract for "interview & observation agents" is owned by Practitioner research methods (`tech-knowledge-engineering`): `tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents` (found 10 December 2026); the tool design now consumes its two events. Closed.
8. **Outbound contract.** The existing "domain agent methods" contract exposes the rule-proposal, research and ambiguity-detection methods, not this one; adding it is a change to that contract.
9. **Role question, parked:** who holds the Agent methods engineer role, and whether the Practitioner research methodologist also completes a version, belong in the Management domain map's open questions.
