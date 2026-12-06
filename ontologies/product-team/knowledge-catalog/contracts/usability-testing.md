---
id: pt:catalog/contract/usability-testing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/usability-testing
graph_nodes: [pt:capability/usability-testing]
sources:
  - pt:catalog/capability/usability-testing
  - pt:catalog/specification/usability-testing
  - pt:catalog/policy/team-designs-its-own-product
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Usability testing: capability contract

Promises the Product designer that usability findings rest on sessions with users that a person observed, are recorded against the design, prototype or feature tried, and change no design by themselves. Written for `pt:journey/feature-delivery`, stage 4. Sits in **Product design & UX** (`pt:subdomain/product-design-ux`). Draft of a candidate capability; roles are candidates and "usability findings" is a *Proposed* name.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The design, prototype or feature to try | What users are to try | Product design & UX (User experience design); for a feature in production, the product | no | always |
| The prototype or test build | A buildable version for sessions | Product engineer (graph contributing role) | no | when the design needs one |
| What participants said and were observed doing | Session material | External party: the product's users. Open: no external-party row (open question 3). Held in Product design & UX | yes | always |
| Customer needs and signals | What is known of customers' needs | Customer feedback & discovery (graph relation). Open: no context-map row (open question 2) | no | open |
| The privacy safeguards for sessions | What may be recorded and kept | Open: no row brings privacy requirements to Product design & UX (open question 4) | no | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The usability findings | Usability problems found, by kind, against the design, prototype or feature | Product design & UX (User experience design; Product designer) | no (*Proposed*: findings identify no participant; not reviewed by Data Management & Security) |

## Preconditions

1. There is a design, prototype or feature to try (scenario "A design is tried with users and the problems found are recorded against it"; made by `pt:capability/user-experience-design`, or by release for a feature in production).
2. A person observes the sessions (scenario "A design is tried with users and the problems found are recorded against it"; graph mode reason).

## Guarantees

1. Usability problems found are recorded against what was tried, as usability findings (scenarios "A design is tried with users and the problems found are recorded against it", "A feature in production can be tried with users after release").
2. A summary drafted by AI is not a finding until the Product designer records it (scenario "A summary drafted by AI is not a finding until the Product designer records it"; graph mode reason).
3. Findings change no design by themselves; a design changes only through user experience design (scenario "Usability findings are design input and change no design by themselves").
4. It sets no rule on whether a design must be tested before build (open question 1). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A session is planned and there is nothing to try | `pt.not-found.design-not-found` | Nothing is tried | Have a design drafted, or a prototype provided |
| Findings are to be used and the Product designer has not recorded them | `pt.not-ready.usability-findings-not-recorded` | The summary is not a finding (guarantee 2) | Take it to the Product designer |
| Findings are looked for and none are recorded | `pt.not-found.usability-findings-not-found` | Nothing changes | Check what was tried, or have it tried |
| It must be known whether the design is to be tested before build | `pt.undecided.usability-test-before-build` | Nothing is assumed | Stop and raise the open question (open question 1) |
| A safeguard for sessions with users is needed and none is recorded | `pt.undecided.usability-session-privacy-safeguards` | No session material is recorded on an assumption | Stop and raise the open question with Data Management & Security (open question 4) |
| It must be known who may take part, or how they are recruited | `pt.undecided.usability-participant-recruitment` | Nobody is recruited on an assumption | Stop and raise the open question (open question 5) |
| Too few users take part, or a participant withdraws | `pt.undecided.research-participation-shortfall-or-withdrawal` (existing) | Nothing further is assumed | Stop and raise the open question |

## Rules enforced

- `pt:catalog/policy/team-designs-its-own-product`: guarantee 3 (the design stays the team's, in Product design & UX).
- Precondition 2 and guarantee 2 rest on the graph's candidate mode, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/feature-delivery`. The edges from User experience design and Accessibility design to this capability are in their contracts.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/usability-testing` | precedes | `pt:capability/feature-implementation` | Stage 4 before stage 5. Mere order: whether testing is required before build is undecided |

## Links

- Capability entry: [`../capabilities/usability-testing.md`](../capabilities/usability-testing.md)
- Specification: [`../specifications/usability-testing.feature`](../specifications/usability-testing.feature)
- Rules: [`../policies/team-designs-its-own-product.md`](../policies/team-designs-its-own-product.md)
- Decisions: Product Team domain map, Decisions from review, "Who covers design and user experience?"
- Cross-domain contracts it relies on: none; no row connects Product design & UX with Customer feedback & discovery or with the product's users

## Open questions

1. When a design must be usability-tested before build (journey-map gap, stage 4).
2. No context-map row between Customer feedback & discovery and Product design & UX, although the graph relates them.
3. No external-party row connects the product's users to Product design & UX.
4. Privacy safeguards, recording and retention of session material; the law depends on the participants' states (and provinces), which are not listed.
5. Who may take part and how they are recruited.
