---
id: tech:catalog/contract/ontology-practice-assessment
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ontology-practice-assessment
graph_nodes: [tech:capability/ontology-practice-assessment]
sources:
  - tech:catalog/capability/ontology-practice-assessment
  - tech:catalog/specification/ontology-practice-assessment
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-coverage-measurement
  - tech:catalog/contract/ontology-consistency-checking
  - tech:catalog/contract/ontology-method-coaching
  - tech:catalog/contract/tooling-needs-gathering
  - tech:catalog/contract/knowledge-graph-and-catalog-method
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9; Experimentation & Innovation 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Ontology practice assessment: capability contract

Promises the Technical Team's method work an approved assessment of how well the ontology engineering methods are working across products and where the practice has gaps, as input to revising the methods; and promises that the assessment changes, approves or requires nothing in any Product Team's ontology. "Practice assessment" is a *Proposed* name.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The occasion for an assessment | That a review point in the work plan is reached, or a method gap, a coaching lesson or a rule found wrong is to be examined | Ontology methodologist (`tech:role/ontology-methodologist`); journey triggers (entry, "Starts when") | no | always |
| Quality measurements | Coverage, freshness and consistency measurements of ontologies, with the definition or criteria each was made against | Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`), Ontology quality & validation tooling (same domain). A Product Team's own results and method experience: only when the team chooses to share them, on the row "ontology validation tooling" (Knowledge Engineering 9) | no | when available |
| Method lessons | What coaching engagements showed about a method itself | Ontology method coaching, same subdomain (`tech:catalog/contract/ontology-method-coaching`, outputs). *Proposed:* What a lesson may hold: Open (entry, open question 3) | no | when available |
| *Proposed.* Stated tooling needs | What teams need from the Technical Team's methods and tools | Tooling needs gathering, Packaging & dissemination (`tech:role/innovation-disseminator`). Open: no context-map row (entry, open question 4) | no | Open |
| *Proposed.* A drafted practice assessment | Where the methods work, where they or the practice have gaps, and the evidence for each | An AI agent, drafting for the Ontology methodologist | no | always |
| *Proposed.* The Ontology methodologist's approval or decline | Whether the assessment stands, and which gaps justify changing the methods | Ontology methodologist | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved practice assessment | *Proposed:* The gaps the Ontology methodologist judged worth a method change, with the evidence each rests on | Ontology methodologist, Ontology engineering methods: input to method revision (`tech:catalog/contract/knowledge-graph-and-catalog-method`, input "A method gap or a case for revision") | no |
| A finding for the guidelines | A gap that calls for a new or changed product-ontology rule | Product-ontology guideline drafting, same subdomain (`tech:journey/product-ontology-guideline-revision`, trigger) | no |
| *Proposed.* Changes to plan | Method, tooling or guideline changes to be put on the team's plan | Team work planning (Project management) and Research agenda setting (Technology research & experiments). Open: no context-map row (entry, open question 4) | no |

## Preconditions

1. *Proposed.* For an assessment to stand: the Ontology methodologist has approved it (scenario "An approved assessment names the method gaps to work on"; graph mode reason).
2. For an assessment to be drafted: an occasion for it exists (entry, "Starts when"; `tech:journey/ontology-practice-assessment`, trigger).
3. For a Product Team's own measurements or experience to be used: the team has chosen to share them, on the row "ontology validation tooling" (Knowledge Engineering 9).
4. For a measurement to be read as a finding: *Proposed:* the quality criteria it was made against are agreed. Open (entry, open question 2). The coverage meaning is settled: coverage states domain coverage and guide 6 completeness (Experimentation & Innovation 9).
5. *Proposed.* For an input from, or a finding to, another Technical Team domain to cross: a context-map row carries it. Open (entry, open question 4).

## Guarantees

1. *Proposed.* Only an approved assessment is used as input to revising the methods; a drafted or declined assessment starts no method revision (scenarios "An approved assessment names the method gaps to work on" and "A drafted assessment that is not approved starts no method change").
2. The assessment changes, approves, writes or requires nothing in any Product Team's ontology, and the team stays accountable for it (scenario "The assessment changes and requires nothing in a team's ontology"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 to 3).
3. A finding binds no team; one that should bind every team goes to the revision of the product-ontology guidelines and binds only once Standards has approved it (scenario "A finding that should bind every team goes to the guidelines"; Technical domain map, purpose and Decisions from review).
4. *Proposed:* Each approved assessment names the evidence each gap rests on, and no finding is read against an assumed quality criterion; a coverage measurement is read as stating domain coverage and guide 6 completeness (entry, "Ends when", *Proposed*; Experimentation & Innovation 9; existing code `tech.undecided.consistency-criteria-not-defined`).
5. A Product Team's results and method experience are used only when the team has chosen to share them; nothing is taken from, or asked of, a team that has not ("A team's results are used only when the team shares them"; Knowledge Engineering 9).

Not promised, because nothing recorded supports it: how often an assessment runs or how long one takes; that every product is covered; that a team is told of findings about the methods it uses.

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The assessment is asked for, or is to be used for a revision, and none has been approved | `tech.not-ready.practice-assessment-not-approved` | Nothing is used as the assessment (guarantee 1) | Takes the draft to the Ontology methodologist |
| *Proposed.* An assessment to approve, decline or read is not found | `tech.not-found.practice-assessment-not-found` | Nothing changes | Names the assessment |
| *Proposed.* The Ontology methodologist declines a drafted assessment | `tech.declined.practice-assessment-not-accepted` | The draft does not stand; no method revision starts from it (guarantee 1) | Redrafts from the evidence, or drops it |
| The assessment is asked to change, approve or require something in a team's ontology, or to rate a team rather than the methods | `tech.declined.outside-ontology-practice-assessment` | Nothing in any team's ontology is changed, approved or required (guarantees 2 and 3) | The team decides in its own catalog stewardship; a rule for every team goes through the guidelines |
| A Product Team's coverage, freshness or consistency results, or its method experience, are to be used and the team has not chosen to share them | `tech.declined.outside-ontology-practice-assessment` | Nothing is taken from the team (precondition 3; guarantee 5) | Assesses without them; the team shares them on "ontology validation tooling" if it chooses |
| *Proposed.* A consistency result is to be read against a criterion none is written for | `tech.undecided.consistency-criteria-not-defined` (existing) | No finding on an assumed criterion (guarantee 4) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A method lesson is to bring content of a team's ontology into the assessment | `tech.undecided.coaching-lessons-content-not-agreed` (existing) | The lesson is used about the method only | Raises the open question (entry, open question 3) |
| *Proposed.* Stated tooling needs are to come in, or changes to plan are to go to Project management or Technology research & experiments | `tech.undecided.practice-assessment-route-not-agreed` | Nothing crosses on an unrecorded route (precondition 5) | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantees 2 and 3, and `tech.declined.outside-ontology-practice-assessment`.
- Technical domain map, "Only standards approved by the Management Team's Standards subdomain are binding" (no catalog entry): guarantee 3.
- Context-map design rules (no catalog entry): precondition 3 is a route to be agreed, never an approval gate on a Product Team.

## Related capabilities

Edges to other capabilities of `tech:journey/ontology-method-development` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/ontology-practice-assessment` | parallel_with | `tech:capability/tooling-needs-gathering` | Both used at stage 1, "Identification of the method gap", with no order given |
| `tech:capability/ontology-practice-assessment` | parallel_with | `tech:capability/product-team-innovation-intake` | Both used at stage 1, with no order given |
| `tech:capability/ontology-practice-assessment` | precedes | `tech:capability/practical-experimentation` | Journey order (stage 1, then stage 2). Not `requires`: a gap may also come from a stated need or a received innovation |
| `tech:capability/ontology-practice-assessment` | precedes | `tech:capability/knowledge-graph-and-catalog-method` | Its contract takes "a method gap or a case for revision ... from practice assessment, a team's stated need or innovation intake" (input table); one of three sources, so not `requires` |
| `tech:capability/ontology-practice-assessment` | precedes | `tech:capability/domain-modeling-and-context-mapping-method` | Journey order (stage 1, then stage 3); the gap is drafted into a method revision there |

## Links

- Capability entry: [`../capabilities/ontology-practice-assessment.md`](../capabilities/ontology-practice-assessment.md)
- Specification: [`../specifications/ontology-practice-assessment.feature`](../specifications/ontology-practice-assessment.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering ("Each Product Team remains accountable for its own ontology"); Decisions from review "Who approves technical standards?"
- Cross-domain contracts it relies on: none; no context-map row carries this capability's inputs or outputs across a domain boundary.

## Open questions

1. Settled 7 December 2026 (Knowledge Engineering 9): a Product Team's results and experience come only by its choice, on "ontology validation tooling" (precondition 3; guarantee 5).
2. Quality criteria (entry, open question 2): precondition 4 and guarantee 4. The coverage meaning is settled (Experimentation & Innovation 9: domain coverage and guide 6 completeness), so `tech.undecided.coverage-meaning-not-agreed` is no longer raised (open-register-2 `CONFIRMATIONS.md` point 16).
3. What a method lesson may hold (entry, open question 3).
4. Stated tooling needs in, and changes to plan out, across Technical Team domains (entry, open question 4): precondition 5.
5. When an assessment runs (entry, open question 5).
6. Guarantee 4 rests on a *Proposed* boundary.
