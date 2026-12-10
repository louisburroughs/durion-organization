---
id: tech:catalog/contract/migration-method-development
status: draft
steward: TBD
version: 0.1.0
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
---

# Migration method development: capability contract

Promises the Technical Team, and the capabilities of its subdomain that try, supply and support a method, that a migration method exists only once the Portability method steward has decided it and is shown as untried until it has been tried; and promises every team that developing a method does no work in a product, runs nothing in production and asks nothing of any team by itself. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The portability need | That a technology a product depends on is likely to change, end or be outgrown, or that a gap in portability methods is found | Tooling needs gathering, Packaging & dissemination (same domain); Technology transfer support, same subdomain, when a Product Team asks for help. Open: Model provider watch and Recommended component watch, other domains, no context-map row (entry, open question 5) | no | always |
| The declared mandatory change and its fixed date | That a change is mandatory, what it is and by when | Shared services management, Management Team (`mgmt:capability/mandatory-cross-team-change-coordination`). Open: no context-map row carries it to the Technical Team (entry, open question 5), and whether this capability drafts the method for it (entry, open question 1) | no | when the need is a declared mandatory change |
| Experimental evidence on transfer approaches | Which transfer approaches preserve the ontology, from experiments | Technology research & experiments (context-map link "transfer experiments", same domain); Technology researcher (`tech:role/technology-researcher`), contributing role in the graph | no | when available |
| Checks that the ontology survives a transfer | Whether an application's ontology survived a transfer | Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering), which run the check where a product catalog exists (FINAL-SET tech2-041); Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`), contributing role in the graph. Measured against the product's catalog and graph before the transfer (Experimentation & Innovation 9). Open: no context-map row from Ontology quality & validation tooling (entry, open question 4) | no | for a method to be shown as preserving the ontology |
| The Portability method steward's decision | A person's decision that a draft is the migration method for the need | Portability method steward (`tech:role/portability-method-steward`) | no | for a method to be recorded |
| The result of transfer experiments | That a method has been tried in a sandbox, and what was learned | Technology transfer experiments, same subdomain (`tech:journey/migration-method-development`, stage 3) | no | for a method to be shown as tried |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The migration method | A way to transfer an application between technologies, decided by the Portability method steward, with the need it answers and whether it has been tried | Held in Technology portability & migration methods; to Technology transfer experiments, Technology transfer support and Portability pattern capture, same subdomain | no |
| The migration method for a declared mandatory change | The same, for a declared change | Open: Cross-team migration method, same subdomain, which supplies it to Shared services management on its own cross-domain contract; whether it is drafted here is open (entry, open question 1) | no |

## Preconditions

1. A portability need is stated (`tech:journey/migration-method-development`, trigger; specification, first scenario).
2. For a migration method to be recorded: a person holding the Portability method steward role has decided it ("A method drafted with AI help is not a migration method until the Portability method steward has decided it"; graph mode reason).
3. For a method to be shown as tried: Technology transfer experiments have tried it ("A decided migration method is shown as untried until transfer experiments have tried it"; `tech:journey/migration-method-development`, stages 2 and 3 and outcome).
4. For a method to be read: it is recorded (guarantee 1).

## Guarantees

1. A migration method the Portability method steward has decided is recorded with the need it answers ("A decided migration method is shown as untried until transfer experiments have tried it").
2. A draft prepared with AI help is not a migration method; nothing is recorded as one until the Portability method steward has decided it ("A method drafted with AI help is not a migration method until the Portability method steward has decided it"). Rests on the graph's candidate mode.
3. A method no transfer experiment has tried is shown as not yet tried (same scenario as guarantee 1). Rests on a candidate journey.
4. Developing a method does no work of a change in any product, runs nothing in production, sets no date, selects no vendor and supplies no tooling ("Developing a migration method does no work in a product and runs nothing in production"; Technical domain map, Decisions from review; Management policy, points 2 and 3; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
5. A method developed here is not a recommendation and requires nothing of any team on this capability's authority ("A migration method developed here asks nothing of any team by itself"; Technical domain map, purpose; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).

Not promised, because nothing recorded supports it: that a method preserves the ontology when it has been tried only on a sample application, which has no product catalog and graph to measure against (it is marked "ontology check missing"; Experimentation & Innovation 9, open register tech-053); that a method for a mandatory change is tried before it is supplied (entry, open question 3); that a method reaches Shared services management or the teams from here (Cross-team migration method supplies it; entry, open question 1).

## Error behaviour

Codes marked (existing) are in the Technical `errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A method is to be drafted and no portability need is stated | `tech.not-ready.portability-need-not-stated` | Nothing is drafted or recorded | States the need, then tries again |
| A draft is to be recorded or read as a migration method and the Portability method steward has not decided it | `tech.not-ready.migration-method-draft-not-decided` | No migration method is recorded (guarantee 2) | Puts the draft to the Portability method steward |
| A method is to be shown, offered or passed on as tried and no transfer experiment has tried it | `tech.not-ready.migration-method-not-tried` | The method stays shown as not yet tried (guarantee 3) | Asks Technology transfer experiments to try it |
| A migration method is asked for and none is recorded | `tech.not-found.drafted-migration-method-not-found` | Nothing changes | Checks which need or method is meant |
| The Technical Team is asked to run a mandatory change in a team, do its work in a product, or track it to the date | `tech.declined.running-or-tracking-a-mandatory-change` (existing) | Nothing is run or tracked here (guarantee 4) | Each team makes its own change; Shared services management tracks it |
| Development is asked to carry out a transfer in a product, to run something in production, to set a date, select a vendor or supply tooling, to recommend the method, or to require a team to follow it | `tech.declined.outside-migration-method-development` | Nothing of it is done (guarantees 4 and 5) | The Product Team carries out its own transfer, with Technology transfer support; Shared services management for the date; Component sourcing for the vendor; CI/CD practices & pipeline tooling for the tooling; the recommendation and adoption register for a recommendation |
| A method is to be drafted as the method of a declared mandatory change, and it is not recorded whether this capability or Cross-team migration method drafts it | `tech.undecided.migration-method-development-for-mandatory-change` | Nothing is drafted here as the method of the change; a method already recorded stands | Stops and raises the open question (entry, open question 1); Cross-team migration method can draft and supply it |
| A method is to be recorded as preserving the ontology, and its trials have no product catalog and graph from before the transfer to measure against (a sample application; Experimentation & Innovation 9, open register tech-053) | `tech.not-ready.ontology-check-missing` (existing) | The method is marked "ontology check missing"; nothing is recorded as preserving the ontology | Has the check run against a product's catalog and graph where one exists, in Ontology consistency checking and Ontology coverage measurement (FINAL-SET tech2-041) |
| A portability need is to come from Model provider watch or Recommended component watch, or ontology checks from Ontology quality & validation tooling, by a link no context-map row carries | `tech.undecided.migration-method-input-not-agreed` | Nothing crosses on an assumed link | Stops and raises the open question (entry, open questions 4 and 5) |
| The declared mandatory change is to reach this subdomain by a link no context-map row carries | `tech.undecided.migration-method-route-not-agreed` (existing) | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management` (points 2 and 3): guarantee 4 and the existing declined error.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): guarantee 4.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 5 and `tech.declined.outside-migration-method-development`.
- "Demonstrate, don't police" (Technical domain map, purpose; no catalog entry): guarantee 5.

## Related capabilities

Edges to other capabilities of `mgmt:journey/mandatory-cross-team-change` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/mandatory-cross-team-change-coordination` | precedes | `tech:capability/migration-method-development` | Journey order (stage 2, declaration, then stage 3). Not `requires`: this capability also develops methods with no declared change (precondition 1), and whether it drafts the method of a declared change is open (entry, open question 1) |

Not reported: an edge to Cross-team migration method or Mandatory change tooling (both in stage 3; the division of work with Cross-team migration method is open, entry open question 1); an edge to Mandatory change planning (stage 4), because `pt:journey/mandatory-change-implementation` puts the team's planning before its use of the method (entry, open question 6).

## Links

- Capability entry: [`../capabilities/migration-method-development.md`](../capabilities/migration-method-development.md)
- Specification: [`../specifications/migration-method-development.feature`](../specifications/migration-method-development.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, Decisions from review, "Which Technical Team subdomain supplies the method and tooling ...?" and "Does the Technical Team run a mandatory cross-team change ...?"
- Cross-domain contracts it relies on: none directly. The method of a declared mandatory change crosses to Shared services management on [`technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change`](technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md), emitted by Cross-team migration method.

## Open questions

1. Division with Cross-team migration method (entry, open question 1): the second output is open.
2. Closed: "without losing its ontology" is measured against the product's catalog and graph before the transfer (Experimentation & Innovation 9); a method tried only on a sample application is marked "ontology check missing" (open register tech-053; open register 2, tech2-010); the check is run in Ontology consistency checking and Ontology coverage measurement (FINAL-SET tech2-041). Which role runs it is a role question (parked).
3. Whether a method for a mandatory change is tried before it is supplied (entry, open question 3).
4. The portability need from other domains and the ontology checks (entry, open questions 4 and 5): parts of the first and fourth inputs are open.
5. Order against the Product Team's planning (entry, open question 6).
6. Guarantees 2 and 3 rest on the graph's candidate mode and a candidate journey; guarantees 4 and 5 on recorded decisions and draft catalog entries.
