---
id: tech:catalog/capability/business-decision-traceability
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/business-decision-traceability]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its description, mode, secondary mode, mode reason, roles and relation to tech:subdomain/architecture-decision-practice-adrs; tech:journey/architecture-decision-recording)
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Architecture decision practice (ADRs); Knowledge Engineering, Specification & contract methods; scope decision "Architecture & platform services"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (design principles 1, 2 and 4; section 1, row "Architecture decision practice (ADRs) | Technical standards | decisions"; section 2, Architecture & Standards shared kernel "Pattern, decision, standard, component")
  - ontologies/technical/domain-models/journey-map.md (Recording an architecture decision, stages 1 to 4 and their gaps)
  - "guidelines/product-ontology/03-knowledge-authority.md (Human semantic stewardship, Established; Decision records: ADRs Established, DDRs Proposed)"
  - guidelines/product-ontology/01-structure.md (decisions/ holds DDRs, "business decisions")
  - guidelines/product-ontology/08-how-to-build.md (step 16, item 2)
  - guidelines/product-ontology/README.md (rules 10 and 12)
  - mgmt:rag/organizational-operating-model
  - tech:catalog/capability/adr-method-and-templates
  - tech:catalog/capability/adr-and-ddr-practice
  - tech:catalog/capability/decision-input-to-standards
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/capability/architecture-and-framework-selection
  - pt:catalog/capability/model-decision-record
  - pt:catalog/policy/rules-classified-by-kind
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-057)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-46, R-49)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-050)
---

# Business decision traceability

Linking each recorded architecture decision to the business decision it implements (graph description, meaning unchanged).

## Where it sits

Subdomain **Architecture decision practice (ADRs)**, in the Technical Team's **Architecture & Standards** domain: "How architecture decisions are recorded and linked to the business decisions they implement" (Technical domain map). The subdomain says where the responsibility sits; it does not act. Inside Architecture & Standards the subdomains share one model ("Pattern, decision, standard, component"; Technical context map, section 2), so the link it keeps can be read in Technical standards with no cross-domain contract.

The graph relates the capability to no subdomain outside its own. Two other places hold the same responsibility in some form, and only the DDR–ADR link row (Specification & contract methods, both ways, identifiers only; tech-057) joins one of them to this subdomain:

- **Specification & contract methods** (Knowledge Engineering), where DDR practice sits; ADR practice sits in Architecture decision practice (ADRs), with an agreed link between the two (Technical steward-survey decisions, Knowledge Engineering 10). The graph's contributing role on this capability comes from there (below).
- **Product engineering** (Product Team). Its *Architecture and framework selection* records each choice "with the business decision it implements" (`pt:catalog/capability/architecture-and-framework-selection`; contract guarantee 1), and the Product Team's policy on rule kinds keeps architecture decisions apart, "with links to the business decisions they implement" (`pt:catalog/policy/rules-classified-by-kind`, point 4). It was decided that this capability covers only the Technical Team's own decisions; a Product Team links its own (steward survey, Architecture & Standards 2).

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`).
- **Contributing:** Specification practice coach (`tech:role/specification-practice-coach`): "Links from ADRs to the DDR records of the business decisions".
- In `tech:journey/architecture-decision-recording`, stage 3, "Linking to the business decision implemented": the same two roles. The Board's answer R-46 (third open register) makes the role that owns a stage's capability accountable; for stage 3 that is the Reference architect, as the graph already has.
- The reason for a "no business decision" mark is always written by the Reference architect, from what the team tells it (The Board, R-49).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, secondary mode **deterministic**; provider **in-house**. Reason given there: "Matching a decision record to its business decision is pattern work AI can do, with link checks in code and sampled review." Agreed in the fourth open register (tech4-050 (b), 11 December 2026), not yet in the graph: the main mode stays AI-autonomous, the secondary modes become **deterministic** and **human-only**, and the mode reason gains "...; when no business decision exists, the Reference architect always writes the reason from what the team tells it, and an AI agent never writes it (R-49)." An AI agent may make a link with no person present; a check in code tells whether each link resolves; the Reference architect reviews a sample of the links afterwards. How large the sample is, and what follows a link the review finds wrong, are not recorded (Open questions 5 and 6).

A link is not a decision. Guide 3 (*Established*) says "AI must not make consequential decisions on its own"; making a link changes, approves or rejects neither the architecture decision nor the business decision (Exceptions).

## Starts when

- In `tech:journey/architecture-decision-recording`, stage 3: an architecture decision has been recorded (stage 2, "Recording of the decision by the team") and is to be linked to the business decision it implements. The journey's trigger is "A team makes an architecture decision for its product or tooling".

It links only the Technical Team's own recorded decisions (decided; steward survey, Architecture & Standards 2). A Product Team's architecture decisions are linked by that team; a Product Team may share its records, and shared records feed *Decision input to standards*, not this capability.

## Ends when

*Proposed* boundary, drawn from the graph description and the journey, not from a decision: the architecture decision record carries a link that resolves to the recorded business decision it implements, or it is marked "no business decision" with a reason (decided; steward survey, Architecture & Standards 3), or the check reports it as not linked. Passing recurring or significant decisions on to standards is the next stage and another capability (*Decision input to standards*, stage 4); defining how an ADR is recorded is *ADR method and templates* (stage 1).

## Exceptions

Settled by the guidelines, a domain map, a context map, the graph or a catalog rule:

- **Every link runs from a recorded architecture decision.** The graph description says "each recorded architecture decision"; an architecture decision that is not in a decision record is not linked.
- **A link resolves or is not kept.** The mode reason names "link checks in code"; a link to a business decision that cannot be found is not kept as a link, and the architecture decision is reported as not linked.
- **Linking changes neither decision and binds no team.** The Technical Team owns practices and tooling, not execution: "Practices and tooling only. Product Teams carry out the work for their own products" (Technical domain map, scope decision "Architecture & platform services"); only standards approved in the Management Team's Standards subdomain bind (Decisions from review, "Who approves technical standards?"; context map, design principle 2). A team stays accountable for its own records ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2, written for Knowledge Engineering and applied here by analogy; Open questions 8).
- **A DDR is not required for a link.** DDRs are "*Proposed*: favored, not yet mandated" (guide 3; rule 12). The capability never treats the absence of a DDR as a fault in the team's records.
- **No person waits before a link is made.** Review is afterwards and by sample (graph mode and mode reason; candidate).
- **Only the Technical Team's own decisions are linked here.** A Product Team's architecture decision is not linked by this capability (steward survey, Architecture & Standards 2).
- **What a link may point to.** Any recorded decision with a stable id: a domain map's Decisions from review row, a team decision record or a DDR (steward survey, Architecture & Standards 1). A reference with no stable id is not a link.
- **An architecture decision with no business decision is recorded, not returned.** It is marked "no business decision" with a reason, and may still go to standards marked as unlinked (steward survey, Architecture & Standards 3). The Reference architect always writes the reason, from what the team tells it (The Board, R-49, third open register).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft): by analogy only (Open questions 8).
- [Rules classified by kind](../../../product-team/knowledge-catalog/policies/rules-classified-by-kind.md) (Product Team, draft), point 4: architecture decisions are kept in architecture decision records with links to the business decisions they implement. It governs a Product Team's own records, not this capability.
- Product ontology guidelines, rule 10 (ADRs, *Established*) and rule 12 (DDRs, *Proposed*). No Technical Team catalog entry states either.
- [Engineering principles: AI](../policies/engineering-principles-ai.md) (accepted), EP-AI-10.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, Decisions from review). Recorded; no catalog entry.
- No law is stated here.

## Used by

- `tech:journey/architecture-decision-recording`, "Recording an architecture decision", stage 3, Linking to the business decision implemented. The specification and contract are written for this journey.

## Specification

[`../specifications/business-decision-traceability.feature`](../specifications/business-decision-traceability.feature)

## Contract

[`../contracts/business-decision-traceability.md`](../contracts/business-decision-traceability.md) (draft). No cross-domain contract: no context-map row carries a decision record, or a link, across a domain boundary from Architecture decision practice (ADRs).

## Personal data

None is needed. A link names two records. A decision record may name the people who decided; the link does not need to carry them. Where a record does, that is personal data held where the record sits (Architecture decision practice (ADRs), or the team that recorded it), never in this repository.

## Jurisdiction

No legal point arises: linking is internal practice. Whether decision records and their links must be kept for a period is a records question for Business Support's Records management & retention, not stated here, for the US, Canada or elsewhere.

## Open questions

1. **Whose architecture decisions are linked.** Decided (steward survey, Architecture & Standards 2): only the Technical Team's own; a Product Team may share its records, which feed *Decision input to standards* over the context-map row "Architecture decision records the team chooses to share" (Product Teams, into the Technical Team). Stage 3 of `tech:journey/architecture-decision-recording` for a Product Team's own decision is that team's: the journey's stage 2 and 3 roles may need revising (survey knock-on notes).
2. **What counts as the record of a business decision.** Decided (steward survey, Architecture & Standards 1): any recorded decision with a stable id, a domain map's Decisions from review row, a team decision record or a DDR. DDRs stay *Proposed* (rule 12) and are not required.
3. **An architecture decision with no business decision.** Decided (steward survey, Architecture & Standards 3): it is recorded, marked "no business decision" with a reason, and may still go to standards marked as unlinked. Who writes the reason: decided by The Board (R-49, third open register, 10 December 2026; The Board's own choice, not the recommended option): the Reference architect always writes it, from what the team tells it. An AI agent making links never writes it.
4. **ADR practice overlap.** Settled: ADR practice sits in Architecture decision practice (ADRs), DDR practice in Specification & contract methods, with an agreed link (Knowledge Engineering 10). The ADR-DDR link carries identifiers only, in both directions, and no text; the ADR's link to its business decision stays in this capability (decided 9 December 2026, tech-057). A Product Team's architecture decision links to the team's consensus record as its business decision (Product Team steward-survey decisions, Product Development 16); that link is kept in the team's own records, not here (Architecture & Standards 2).
5. **Size of the sampled review.** The mode reason says "sampled review"; how many links, and how often, is not recorded.
6. **What follows a review that finds a link wrong.** Whether the link is withdrawn, corrected, or the recording team told is not recorded (`tech.undecided.decision-link-found-wrong-at-review`).
7. **Which Product Team capability records ADRs.** Stage 2 names `pt:capability/model-decision-record`, which may record model (DDR) decisions rather than architecture decisions (journey gap); `pt:capability/architecture-and-framework-selection` records architecture choices but is not in this journey.
8. **A rule for Architecture & Standards.** The accountability policy is written for Knowledge Engineering; no catalog rule states the same for Architecture & Standards.
9. **Role question, parked:** who holds the Reference architect role belongs in the Management domain map's open questions.
