---
id: tech:catalog/capability/technology-transfer-support
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/technology-transfer-support]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason and roles; relation to pt:subdomain/product-engineering)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Technology portability & migration methods; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review "Does the Technical Team run a mandatory cross-team change ...?" and "Which Technical Team subdomain supplies the method and tooling ...?")
  - ontologies/technical/domain-models/context-map.md (section 4, Product Teams, "Technology portability & migration methods | technology transfer support | Two-way"; section 2, "Experimentation & Innovation → Product Teams, Open host service")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product engineering | technology transfer support | Two-way")
  - ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory cross-team change, stages 6 to 8; Supporting a Product Team's technology transfer, stages 1 to 4)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/capability/cross-team-migration-method
  - tech:catalog/capability/migration-method-development
  - tech:catalog/capability/adoption-support
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 12)
---

# Technology transfer support

Supporting a Product Team that is moving its own application to another technology, with the team carrying out the work (graph description).

## Where it sits

Subdomain **Technology portability & migration methods**, in the Technical Team's **Experimentation & Innovation** domain: "Ways to transfer applications between technologies without losing their ontology. Also the method for a mandatory change that every team must make by a fixed date" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

What crosses is recorded in both teams' context maps, with the same words:

- Technical context map, Product Teams: "Technology portability & migration methods | technology transfer support | Two-way".
- Product Team context map, Technical Team: "Product engineering | technology transfer support | Two-way".

The graph relates the capability to the Product Team's **Product engineering** ("carrying out of the transfer for the product"). The coupling from Experimentation & Innovation to the Product Teams is an **open host service**: "Teams adopt them because they help, not because they must" (Technical context map, section 2). A cross-domain contract for the row is written with this entry.

## Roles

- **Accountable:** Portability method steward (`tech:role/portability-method-steward`).
- **Contributing:** Model provider watcher (`tech:role/model-provider-watcher`): "Migration guidance when a model a team depends on changes or ends".
- Named with it in `tech:journey/mandatory-change-method-supply`, stage 7: the Innovation disseminator (`tech:role/innovation-disseminator`), with Adoption support. On the Product Team's side, `tech:journey/product-technology-transfer-support` names the Product engineer (`pt:role/product-engineer`) and the Delivery engineer (`pt:role/delivery-engineer`) for carrying out the transfer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Supporting a Product Team through its own migration is advisory work between people; AI helps with analysis and examples." A person holding the Portability method steward role gives the guidance; AI prepares analysis and examples in a session that person drives.

## Starts when

- In `tech:journey/mandatory-change-method-supply`, stage 7, "Support to teams applying the method": the method for a declared mandatory change has been supplied (stage 5, Cross-team migration method) and a team applying it in its product (stage 6) asks for help.
- In `tech:journey/product-technology-transfer-support` (trigger and stage 2): a Product Team has decided, by its own consensus, to move its application to another technology (stage 1) and asks for help; a migration method is matched to its transfer.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the team has had the guidance it asked for during its transfer, and the support given and what the team reports back are recorded with the team and the method, for Portability pattern capture. The team's transfer itself, and its completion, are the team's own (`tech:journey/product-technology-transfer-support`, stage 3); tracking a mandatory change to its date sits in Shared services management (`tech:journey/mandatory-change-method-supply`, stage 8).

## Exceptions

Settled by a recorded decision, a domain or context map or a catalog rule:

- **The team carries out the work.** The graph description says so, and the Technical Team runs nothing in production (Technical domain map, purpose and scope decision "Production operations"). For a mandatory change, each Product Team does the work in its own product and Shared services management tracks it ([Management policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 1 to 3; Technical domain map, Decisions from review). The existing code `tech.declined.running-or-tracking-a-mandatory-change` applies.
- **Never an approval gate.** Product Teams are customers; interfaces to them are services or published constraints with help to meet them, never routine approval gates (context-map design rules). The decision to transfer is the team's own (`tech:journey/product-technology-transfer-support`, stage 1, the team's consensus). Support approves, requires and stops nothing.
- **Support during a transfer follows the team's decision or a declared change.** Help with a transfer follows the team's decision to transfer (stage 1 before stages 2 and 4 of the home journey) or, for a mandatory change, the declaration (stage 1 of this journey). The method a team is helped to apply for a mandatory change is the one supplied by Cross-team migration method.
- **Support is not a recommendation.** Recommendations are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)); a method matched to a team's transfer binds no team (Technical domain map, purpose: only Standards-approved standards bind).
- **The method for a mandatory change is offered.** Only the change by the fixed date binds a Product Team; the method is offered, so support helps a team apply it, or helps a team that makes the change its own way (steward survey decision, Experimentation & Innovation 8).
- **The Product Team runs the ontology check.** Whether a transfer kept the product's ontology is measured against the product's catalog and graph before the transfer (same concepts, rules and contracts, with their specifications still passing); ontology coverage states domain coverage and guide 6 completeness. The Product Team runs the check; Technology portability & migration methods supplies tooling and helps on request (steward survey decision, Experimentation & Innovation 9). The check waits for the transfer to be released, and coverage and consistency are measured after the release (steward survey decision, Knowledge Engineering 12).
- **A change that failed because of Technical Team tooling.** The team reports it to the subdomain that supplied the tooling as a tooling fault; help with the team's change comes through this capability (steward survey decision, Experimentation & Innovation 4). Support does not correct the tooling.

Not settled; each is an open question:

- Whether support is given to teams other than Product Teams (Open questions 1).
- What flows back on the two-way row (Open questions 2).
- What help a team that is stuck or will miss the fixed date receives, beyond help with a change that failed because of tooling (Open questions 3).
- Whether advice before a team has decided to transfer is part of this capability (Open questions 5).

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft), points 1 to 3.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- "Demonstrate, don't police" (Technical domain map, purpose). Recorded; no catalog entry.
- No law is stated here.

## Used by

- `tech:journey/mandatory-change-method-supply`, "Supplying the method for a mandatory cross-team change", stage 7, Support to teams applying the method. The specification and contract are written for this journey.
- Its home journey is `tech:journey/product-technology-transfer-support` (stages 2 and 4). Also, in the graphs: `tech:journey/model-change-notice` (stage 4), `tech:journey/agent-tooling-retirement` (stage 4) and `tech:journey/mandatory-change-tooling-supply` (stage 6).

## Specification

[`../specifications/technology-transfer-support.feature`](../specifications/technology-transfer-support.feature)

## Contract

[`../contracts/technology-transfer-support.md`](../contracts/technology-transfer-support.md) (draft), and the cross-domain contract for the row "technology transfer support", written with this entry: [`../contracts/technology-portability-migration-methods-to-product-engineering-technology-transfer-support.md`](../contracts/technology-portability-migration-methods-to-product-engineering-technology-transfer-support.md) (draft).

## Personal data

None intended. Support is recorded with the team and the method, not with a member. Which members of a team took part, and what they asked, are facts about identifiable people, held where the work sits and never in this repository.

## Open questions

1. **Teams other than Product Teams.** The mandatory change binds "every team" in the Technical context-map rows and "every Product Team" in the Management decision (existing code `mgmt.undecided.mandatory-change-team-scope`). The only row for this support runs to the Product Teams; support to Business Support or the Technical Team itself has no row.
2. **What flows back.** Both context maps mark the row two-way, but neither says what comes back to the Technical Team. *Proposed* reading: the team's request and what its transfer taught, which Portability pattern capture uses. Needs agreement from `pt-product-development`.
3. **A team that is stuck or late.** "What happens to a team that cannot finish by the date is a Management Team question (cover arrangement), not this domain's" (gap, `tech:journey/mandatory-change-method-supply`, stage 8); `tech:journey/mandatory-change-tooling-supply`, stage 6, uses this capability for "help for teams that are stuck". What help is given, short of doing the work, is not recorded (Management code `mgmt.undecided.missed-fixed-date-handling` for what follows a missed date).
4. **Must teams follow the method? Settled** (steward survey decision, Experimentation & Innovation 8): the method is offered; only the change by the fixed date binds. Support helps a team whichever way it makes the change.
5. **Advice before the decision.** Whether a team may ask for advice before it has decided to transfer, and whether that is this capability or Migration method development, is not recorded.
6. **Migration guidance on a model change.** The Model provider watcher contributes "migration guidance when a model a team depends on changes or ends"; whether guidance is part of the model change notice is the Automation & agent tooling contract's open question (`tech.undecided.model-notice-timing-and-guidance`). Needs agreement from `tech-ai-agent-engineering`.
7. **Role question, parked:** who holds the Portability method steward role belongs in the Management domain map's open questions.
