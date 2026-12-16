---
id: tech:catalog/contract/migration-method-development
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/migration-method-development
graph_nodes: [tech:capability/migration-method-development]
sources:
  - tech:catalog/capability/migration-method-development
  - tech:catalog/specification/migration-method-development
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - tech:catalog/contract/cross-team-migration-method
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9; open register tech-053)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-010)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126, J5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-30 item 4)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-83, tech3-066)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-034)
---

# Migration method development: capability contract

Promises the Technical Team, and the capabilities of its subdomain that try, supply and support a method, that a migration method exists only once the Portability method steward has decided it and is shown as untried until it has been tried; and promises every team that developing a method does no work in a product, runs nothing in production and asks nothing of any team by itself. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The portability need | That a technology a product depends on is likely to change, end or be outgrown, or that a gap in portability methods is found | Tooling needs gathering, Packaging & dissemination (same domain); Technology transfer support, same subdomain, when a Product Team asks for help. *Proposed:* Open: Model provider watch and Recommended component watch, other domains, no context-map row (entry, open question 5) | no | always |
| Experimental evidence on transfer approaches | Which transfer approaches preserve the ontology, from experiments | Technology research & experiments (context-map link "transfer experiments", same domain); Technology researcher (`tech:role/technology-researcher`), contributing role in the graph | no | when available |
| Checks that the ontology survives a transfer | Whether an application's ontology survived a transfer | Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering), which run the check where a product catalog exists (FINAL-SET tech2-041); Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`), contributing role in the graph. Measured against the product's catalog and graph before the transfer (Experimentation & Innovation 9). *Proposed:* Open: no context-map row from Ontology quality & validation tooling (entry, open question 4) | no | for a method to be shown as preserving the ontology |
| The Portability method steward's decision | A person's decision that a draft is the migration method for the need | Portability method steward (`tech:role/portability-method-steward`) | no | for a method to be recorded |
| The result of transfer experiments | That a method has been tried in a sandbox, and what was learned | Technology transfer experiments, same subdomain (`tech:journey/migration-method-development`, stage 3) | no | for a method to be shown as tried |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed:* The migration method | A way to transfer an application between technologies, decided by the Portability method steward, with the need it answers and whether it has been tried | Held in Technology portability & migration methods; to Technology transfer experiments, Technology transfer support and Portability pattern capture, same subdomain | no |

## Preconditions

1. A portability need is stated (`tech:journey/migration-method-development`, trigger; specification, first scenario).
2. *Proposed.* For a migration method to be recorded: a person holding the Portability method steward role has decided it ("A method drafted with AI help is not a migration method until the Portability method steward has decided it"; graph mode reason).
3. For a method to be shown as tried: Technology transfer experiments have tried it ("A decided migration method is shown as untried until transfer experiments have tried it"; `tech:journey/migration-method-development`, stages 2 and 3 and outcome).
4. *Proposed.* For a method to be read: it is recorded (guarantee 1).

## Guarantees

1. A migration method the Portability method steward has decided is recorded with the need it answers ("A decided migration method is shown as untried until transfer experiments have tried it").
2. *Proposed.* A draft prepared with AI help is not a migration method; nothing is recorded as one until the Portability method steward has decided it ("A method drafted with AI help is not a migration method until the Portability method steward has decided it"). Rests on the graph's candidate mode.
3. A method no transfer experiment has tried is shown as not yet tried (same scenario as guarantee 1). Rests on the accepted journey `tech:journey/migration-method-development`.
4. Developing a method does no work of a change in any product, runs nothing in production, sets no date, selects no vendor and supplies no tooling ("Developing a migration method does no work in a product and runs nothing in production"; Technical domain map, Decisions from review; Management policy, points 2 and 3; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
5. A method developed here is not a recommendation and requires nothing of any team on this capability's authority ("A migration method developed here asks nothing of any team by itself"; Technical domain map, purpose; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).
6. The method of a declared mandatory change is not drafted or supplied here ("The method of a declared mandatory change is not drafted here"): Cross-team migration method drafts and supplies it (`tech:journey/mandatory-change-method-supply` stage 3; its `propose-migration-method` operation). This capability keeps portability needs that are not tied to a declared change; the trial before supply runs through Technology transfer experiments in both cases (Experimentation & Innovation 8; Q-126, confirmed by The Board on 10 December 2026, C-30 item 4).
7. A method is recorded as preserving the ontology only when, against a product's catalog and graph, nothing covered before is uncovered after, no new inconsistency is found and every scenario that passed before still passes; any loss is listed with the method as a gap, and nothing is blocked: the method stays recorded and may still be tried, offered or improved ("A loss found against a product's catalog is listed as a gap and blocks nothing"; The Board, P-83, tech3-066, 10 December 2026; fourth open register, tech4-034).

Not promised, because nothing recorded supports it: that a method preserves the ontology when it has been tried only on a sample application, which has no product catalog and graph to measure against (it is marked "ontology check missing"; Experimentation & Innovation 9, open register tech-053).

## Error behaviour

Codes marked (existing) are in the Technical `errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A method is to be drafted and no portability need is stated | `tech.not-ready.portability-need-not-stated` | Nothing is drafted or recorded | States the need, then tries again |
| *Proposed.* A draft is to be recorded or read as a migration method and the Portability method steward has not decided it | `tech.not-ready.migration-method-draft-not-decided` | No migration method is recorded (guarantee 2) | Puts the draft to the Portability method steward |
| A method is to be shown, offered or passed on as tried and no transfer experiment has tried it | `tech.not-ready.migration-method-not-tried` | The method stays shown as not yet tried (guarantee 3) | Asks Technology transfer experiments to try it |
| *Proposed.* A migration method is asked for and none is recorded | `tech.not-found.drafted-migration-method-not-found` | Nothing changes | Checks which need or method is meant |
| The Technical Team is asked to run a mandatory change in a team, do its work in a product, or track it to the date | `tech.declined.running-or-tracking-a-mandatory-change` (existing) | Nothing is run or tracked here (guarantee 4) | Each team makes its own change; Shared services management tracks it |
| Development is asked to carry out a transfer in a product, to run something in production, to set a date, select a vendor or supply tooling, to recommend the method, to require a team to follow it, or to draft the method of a declared mandatory change | `tech.declined.outside-migration-method-development` (meaning widened by "or draft the method of a declared mandatory change"; replaces `tech.undecided.migration-method-development-for-mandatory-change`, Q-126) | Nothing of it is done (guarantees 4, 5 and 6) | The Product Team carries out its own transfer, with Technology transfer support; Shared services management for the date; Component sourcing for the vendor; CI/CD practices & pipeline tooling for the tooling; the recommendation and adoption register for a recommendation; Cross-team migration method for the method of a declared mandatory change |
| A method is to be recorded as preserving the ontology, and its trials have no product catalog and graph from before the transfer to measure against (a sample application; Experimentation & Innovation 9, open register tech-053) | `tech.not-ready.ontology-check-missing` (existing) | The method is marked "ontology check missing"; nothing is recorded as preserving the ontology | Has the check run against a product's catalog and graph where one exists, in Ontology consistency checking and Ontology coverage measurement (FINAL-SET tech2-041) |
| *Proposed.* A portability need is to come from Model provider watch or Recommended component watch, or ontology checks from Ontology quality & validation tooling, by a link no context-map row carries | `tech.undecided.migration-method-input-not-agreed` | Nothing crosses on an assumed link | Stops and raises the open question (entry, open questions 4 and 5) |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management` (points 2 and 3): guarantee 4 and the existing declined error.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): guarantee 4.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 5 and `tech.declined.outside-migration-method-development`.
- "Demonstrate, don't police" (Technical domain map, purpose; no catalog entry): guarantee 5.

## Related capabilities

None. The contract was first written for `mgmt:journey/mandatory-cross-team-change`; this capability leaves that journey (its stage 4 `uses` edge is removed: Q-126, J5, confirmed by The Board on 10 December 2026, C-30 item 4), so the edge reported earlier (`mgmt:capability/mandatory-cross-team-change-coordination` precedes this capability; never drawn in a graph) is withdrawn. Not reported: an edge to Cross-team migration method (which drafts and supplies the method of a declared change itself) or to Mandatory change planning (entry, open question 6).

## Links

- Capability entry: [`../capabilities/migration-method-development.md`](../capabilities/migration-method-development.md)
- Specification: [`../specifications/migration-method-development.feature`](../specifications/migration-method-development.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, Decisions from review, "Which Technical Team subdomain supplies the method and tooling ...?" and "Does the Technical Team run a mandatory cross-team change ...?"
- Cross-domain contracts it relies on: none. The method of a declared mandatory change is drafted and supplied by Cross-team migration method, which crosses to Shared services management on [`technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change`](technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md).

## Open questions

1. *Decided* (Q-126; The Board, 10 December 2026): Cross-team migration method drafts and supplies the method of a declared mandatory change; this capability keeps the other portability needs (guarantee 6). `tech.undecided.migration-method-development-for-mandatory-change` retires; the request is declined with `tech.declined.outside-migration-method-development`.
2. Closed: "without losing its ontology" is measured against the product's catalog and graph before the transfer (Experimentation & Innovation 9); a method tried only on a sample application is marked "ontology check missing" (open register tech-053; open register 2, tech2-010); the check is run in Ontology consistency checking and Ontology coverage measurement (FINAL-SET tech2-041). Which role runs it is a role question (parked).
3. Closed by Experimentation & Innovation 8: a method for a mandatory change is supplied only after a trial, which runs through Technology transfer experiments; the supply sits in Cross-team migration method, not here.
4. The portability need from other domains and the ontology checks (entry, open questions 4 and 5): parts of the first and fourth inputs are open.
5. Order against the Product Team's planning (entry, open question 6).
6. Guarantee 2 rests on the graph's candidate mode and a @proposed scenario; guarantees 3, 4 and 5 on decided scenarios, the accepted journey, recorded decisions and accepted catalog entries.
