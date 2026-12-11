---
id: tech:catalog/capability/technology-transfer-experiments
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/technology-transfer-experiments]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, mode reason and roles; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Technology portability & migration methods and Tools-development sandboxes; purpose "Practices and tooling, not execution"; scope decision "Production operations"; Decisions from review "Lab environments", "Does the Technical Team run a mandatory cross-team change ...?" and "Which Technical Team subdomain supplies the method and tooling ...?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Technology research & experiments | Technology portability & migration methods | transfer experiments" and "Tools-development sandboxes | Technology research & experiments | sandboxes for experiments"; section 2, shared kernel of Experimentation & Innovation)
  - ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory cross-team change, stage 3; Developing a technology migration method, stages 2 to 4)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/capability/cross-team-migration-method
  - tech:catalog/capability/migration-method-development
  - tech:catalog/capability/sandbox-provisioning
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-043; P-78)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Technology transfer experiments

Trying application transfers between technologies in practice to learn which methods preserve the ontology (graph description).

## Where it sits

Subdomain **Technology portability & migration methods**, in the Technical Team's **Experimentation & Innovation** domain: "Ways to transfer applications between technologies without losing their ontology. Also the method for a mandatory change that every team must make by a fixed date" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The running of the experiments is shared with **Technology research & experiments**, in the same domain: the graph relates the capability to it ("running of the transfer experiments") and the context map records "Technology research & experiments | Technology portability & migration methods | transfer experiments" ("Experiments test moving applications between technologies"). Inside Experimentation & Innovation the subdomains share a model (Technical context map, section 2, shared kernel "Experiment, innovation, reusable asset, adoption"), so no cross-domain contract is needed for it. The sandboxes come from **Tools-development sandboxes**, the same domain ("sandboxes for experiments").

The same subdomain holds the capabilities whose methods are tried here: **Migration method development** (drafting a migration method) and **Cross-team migration method** (supplying the method for a declared mandatory change).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Portability method steward (`tech:role/portability-method-steward`).
- **Contributing:** Technology researcher (`tech:role/technology-researcher`): "Design and running of the transfer experiments"; Sandbox steward (`tech:role/sandbox-steward`): "Sandbox environments for the trial transfers".
- Named with it in `tech:journey/mandatory-change-method-supply`, stage 3: the Model provider watcher (`tech:role/model-provider-watcher`).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with **AI-assisted** as a secondary mode; provider **in-house**. Reason given there: "AI can carry out trial transfers in a sandbox; a role holder judges whether each one preserved the ontology." A trial an AI agent ran is a *trial result*, not a judgement, until a person holding the Portability method steward role has judged it.

## Starts when

- In `tech:journey/mandatory-change-method-supply`, stage 3, "Development and trial of the method": the Management Team has declared a change every team must make by a fixed date (stage 1), and the method for it is being developed in Cross-team migration method, in the same stage.
- In `tech:journey/migration-method-development`, stage 3, "Transfer experiments in a sandbox": a migration method has been drafted (stage 2).

In both, a method to try exists and a tools-development sandbox is ready for the trial (Sandbox provisioning is in the same stage of `tech:journey/migration-method-development`).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Portability method steward has judged the trial result, and the judged trial is recorded with the method it tried, so that the method can be shown as tried. What follows is not this capability: the check that the ontology survived sits in Ontology consistency checking and Ontology coverage measurement (`tech:journey/migration-method-development`, stage 4, Knowledge Engineering); supplying a method for a declared mandatory change in Cross-team migration method; capturing lessons in Portability pattern capture (`tech:journey/mandatory-change-method-supply`, stage 9).

## Exceptions

Settled by a recorded decision, a domain or context map or a catalog rule:

- **Only in a tools-development sandbox.** The Technical Team runs nothing in production; its tools-development sandboxes are the only environments it runs, and Product Teams keep their own sandboxes for product development ([policy](../policies/tools-development-sandboxes-are-non-production.md), points 1 and 2; Technical domain map, scope decision "Production operations"). No trial transfer runs in production, in a product's environment or in a Product Team's sandbox (existing code `tech.declined.trial-outside-tools-development-sandbox`). A trial does not start without a sandbox (existing code `tech.not-ready.trial-sandbox-not-available`).
- **A person judges.** A trial result is judged by the Portability method steward, not by the AI agent that ran it (graph mode reason; candidate).
- **A trial does no work of a change in any product.** For a mandatory change, each Product Team does the work in its own product and Shared services management tracks it ([Management policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 1 to 3; Technical domain map, Decisions from review). The existing code `tech.declined.running-or-tracking-a-mandatory-change` applies.
- **A trial supplies, recommends and requires nothing.** Supplying the method for a mandatory change sits in Cross-team migration method; a method is not a recommendation, and recommendations are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)); only Standards-approved standards bind (Technical domain map, purpose).
- **A method for a mandatory change is tried here before it is supplied.** Cross-team migration method supplies a method only after a trial here; a method whose trial is declined is revised, not supplied (steward survey decision, Experimentation & Innovation 8).
- **What "without losing its ontology" is measured against.** The product's catalog and graph before the transfer: the same concepts, rules and contracts, with their specifications still passing; ontology coverage states domain coverage and guide 6 completeness. For a Product Team's own transfer the Product Team runs the check, and Technology portability & migration methods supplies tooling and helps on request (steward survey decision, Experimentation & Innovation 9). A trial on a sample application, which has no product catalog, is marked "ontology check missing" (open register, tech-053).
- **This capability runs no ontology check.** Where a catalog exists, the ontology check in a Technical Team trial is run by Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering), as at stage 4 of `tech:journey/migration-method-development`; this capability only reads the result (open register 2, FINAL-SET tech2-041). Which role runs it is a role question (parked).

Not settled; each is an open question:

- What is transferred in a trial (Open questions 3).
- How the replacement vendor reaches this subdomain (Open questions 4). The declared change comes on the two-way row with Shared services management (tech3-043).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), points 1 and 2.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): why a tried method is not a recommendation.
- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft), points 1 to 3.
- No law is stated here. Whether a technology tried in a trial may be used under its licence for the trial has no source in the RAG. The rule for a technology trial is decided (AI & Agent Engineering 9, extended to every technology trial in Practical experimentation: Q-118, The Board's C-10, 10 December 2026): a trial starts before the licence checks only where the licence allows evaluation use without anyone signing for Durion, otherwise it waits for licence clearance (`tech.not-ready.trial-awaits-licence-clearance`, which replaces `tech.undecided.trial-licence-terms-not-defined`). Whether a given licence allows evaluation use stays evidence.

## Used by

- `tech:journey/mandatory-change-method-supply`, "Supplying the method for a mandatory cross-team change", stage 3, Development and trial of the method. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/migration-method-development` (stage 3).
- `tech:journey/shared-vendor-reselection`, at its stage "Integration to the new vendor's service" (stage 5 once Management adds the exit-decision stage as stage 3), so the method is tried before the stage that supplies it (open register, tech-073; graph change listed in the run notes).

## Specification

[`../specifications/technology-transfer-experiments.feature`](../specifications/technology-transfer-experiments.feature)

## Contract

[`../contracts/technology-transfer-experiments.md`](../contracts/technology-transfer-experiments.md) (draft). No cross-domain contract: the experiments stay inside Experimentation & Innovation, whose subdomains share a model.

## Personal data

None intended. A trial transfer concerns a method and a technology, not a person. No customer or personal data enters the sandbox: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (The Board, P-78, tech3-061, 10 December 2026; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 4). Public data and Durion's own non-personal artifacts are also allowed, never customer or personal data (K-21); whether a copy of a product's own application counts as a non-personal artifact is not stated.

## Open questions

1. **What a trial is judged against: settled in principle.** The steward survey decision (Experimentation & Innovation 9) sets the measure: the product's catalog and graph before the transfer, with the same concepts, rules and contracts and their specifications still passing. Settled (open register, tech-053): the measure applies only to a product's catalog and graph before the transfer; a trial on a sample application has no product catalog, so its result is marked "ontology check missing" and is not shown as preserving the ontology (code `tech.not-ready.ontology-check-missing`, proposed). **Who runs the check in a Technical Team trial: settled** (open register 2, FINAL-SET tech2-041): where a catalog exists, Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering) run it, as at stage 4 of `tech:journey/migration-method-development`; this capability only reads the result and runs no check of its own. The decision notes that it needs agreement from `tech-knowledge-engineering`. Which role runs the check is a role question (parked).
2. **Tried before supplied: settled** (steward survey decision, Experimentation & Innovation 8). A method for a mandatory change is supplied only after a trial here; a declined trial means it is revised, not supplied. `mgmt:journey/mandatory-cross-team-change` still has no trial stage (a graph change listed in the survey knock-on notes).
3. **What is transferred.** Whether a trial moves a sample application built for the trial or a copy of a product's own application is not recorded. Its data is decided (The Board, P-78, K-21): synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts only. *Settled* (The Board, P-21 and C-05, 11 December 2026): a copy of a product's own application counts as a non-personal artifact only when it is code, configuration and schema only, every secret, key and production address is removed, it holds no customer or personal data, and the owning Product Team agreed; personal data in product material is masked before hand-over. Still open: whether a trial uses a sample or such a copy.
4. **Inputs from outside the domain.** *Settled for the declared change* (tech3-043, third open register): the two-way row of the Technical context map with Shared services management carries the declared change and the method. *Settled for the replacement vendor* (fourth open register, tech4-073 link 2): a new two-way row between Technology portability & migration methods and Component sourcing (build or buy) carries the request and the build-or-buy result back; vendor checks and the contract stay with Procurement. The former undecided code for these routes is retired (fifth open register, tech5-014).
5. **Role question, parked:** who holds the Portability method steward role belongs in the Management domain map's open questions.
6. **What a transfer must preserve: settled** (The Board, P-83, tech3-066): nothing covered before is uncovered after, no new inconsistency, every passing scenario still passes; a loss is listed as a gap and the check blocks nothing (fourth open register, tech4-034; contract guarantee 6).
