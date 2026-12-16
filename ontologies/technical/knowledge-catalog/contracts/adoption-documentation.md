---
id: tech:catalog/contract/adoption-documentation
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/adoption-documentation
graph_nodes: [tech:capability/adoption-documentation]
sources:
  - tech:catalog/capability/adoption-documentation
  - tech:catalog/specification/adoption-documentation
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/customer-off-boarding-automation-tooling
  - tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
---

# Adoption documentation: capability contract

Promises the teams that documentation of a packaged innovation, or of approved off-boarding tools, reaches them only after the Innovation disseminator has checked it is accurate and sufficient, that it lets a team adopt the item without its originators, and that it binds no team. The name "the approved adoption documentation" is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The item to document | A packaged innovation; in this journey, the approved off-boarding tools | Packaging & dissemination (Innovation packaging), inside the subdomain. *Proposed:* For the off-boarding tools: Automation & agent tooling. Open: no context-map row (entry, open question 2) | no | always |
| The experiment records | What was tried and found when the item was developed and tested | Technology research & experiments (same domain, shared kernel). Open: what the records hold (entry, Personal data) | no | when they exist |
| The validation evidence and limits | Where the item was shown to work and where it was not | Innovation generalizer (`tech:role/innovation-generalizer`); Generalization & validation (row "validated innovations") | no | when the item was validated |
| *Proposed.* Which process the tools were built to | The off-boarding process, as supplied from Contract support, that the tools follow | Automation & agent tooling (exposed on its cross-domain contract). Open: how it reaches this subdomain (entry, open question 2) | no | for the off-boarding tools |
| The approval | Approved or declined, as accurate and sufficient | Innovation disseminator (`tech:role/innovation-disseminator`) | no | before the documentation reaches any team |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* Drafted documentation, awaiting approval | The documentation as drafted; available to no team | Innovation disseminator | no |
| *Proposed.* The approved adoption documentation | Documentation from which a team can understand and adopt the item without its originators | The teams. For packaged innovations, Product engineering (Product Team) by the row "packaged reusable assets". For the off-boarding tools, Customer success & accounts (Product Team): open, no context-map row from this subdomain (entry, open question 3) | no |
| *Proposed.* That the documentation was declined | That the draft does not stand and reaches no team | Innovation disseminator; whoever drafted it | no |

## Preconditions

1. An item to document exists: a packaged innovation, or off-boarding tools the Off-boarding automation engineer has approved (graph description; `tech:catalog/contract/customer-off-boarding-automation-tooling`, guarantees 2 and 3; specification, first and third scenarios).
2. Documentation has been drafted from the package and the experiment records (graph mode reason; first and second scenarios).
3. The Innovation disseminator has approved the draft as accurate and sufficient, *Proposed:* before it reaches any team (graph mode reason; first and second scenarios). Open: what sufficient means (entry, open question 1).

## Guarantees

1. Approved documentation is available to the teams, and a team can understand and adopt the item from it without the originators ("Approved documentation lets a team adopt an item without its originators").
2. *Proposed.* No drafted documentation reaches any team until the Innovation disseminator has approved it; a declined draft reaches none ("Drafted documentation reaches no team until the Innovation disseminator has approved it").
3. Documentation of off-boarding tools covers only tools the Off-boarding automation engineer has approved, names the process they were built to, and sets no off-boarding process and no data rule of its own ("Off-boarding tools are documented as approved and built").
4. Documentation binds no team: adopting the item is the team's own choice, and nothing in it is binding unless it is an approved standard ("Documentation binds no team").
5. Documenting an item does not record it in the recommendation and adoption register; that stays in Reusable frameworks & components (entry, Exceptions; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`; no scenario of its own).

Not promised, because nothing recorded supports it: what a sufficient document covers (entry, open question 1); that documentation reaches Customer success & accounts by an agreed route (entry, open question 3); that it states Business Support's privacy requirements (entry, open question 4); that it is revised with the tools (entry, open question 5).

## Error behaviour

`tech.undecided.off-boarding-tools-release-and-fault-route` exists; the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Documentation is to be drafted and no packaged innovation, or no approved off-boarding tools, exist | `tech.not-ready.nothing-to-document` | Nothing is drafted | Has the item packaged, or the tools approved, first |
| *Proposed.* Documentation is to be approved and none has been drafted | `tech.not-ready.adoption-documentation-not-drafted` | Nothing is approved | Has the documentation drafted first |
| *Proposed.* The Innovation disseminator declines the draft | `tech.declined.adoption-documentation-not-accepted` | The draft reaches no team; documentation already approved stays as it is (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* Documentation is asked for and none has been approved for the item | `tech.not-found.adoption-documentation-not-found` | Nothing is returned; no draft is returned in its place | Checks whether the item has been packaged or approved and documentation proposed |
| Documentation is asked to make adopting the item, or anything in it, binding on a team | `tech.declined.adoption-documentation-not-binding` | Nothing becomes binding (guarantee 4) | Takes a requirement every team must meet to the standards path (Technical standards, then the Management Team's Standards subdomain) |
| *Proposed.* The approved off-boarding tools are to come to this subdomain from Automation & agent tooling, and no agreed link carries them | `tech.undecided.off-boarding-tools-release-and-fault-route` | Nothing is documented on an unrecorded link; the tools stay available by their own row | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Approved documentation is to reach a team by a route no context-map row carries (for the off-boarding tools, Customer success & accounts) | `tech.undecided.adoption-documentation-route-to-team` | The documentation stays approved here; nothing crosses on an assumed route | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `pt:catalog/policy/team-carries-out-customer-off-boarding`: guarantee 3 (the documentation sets no process or data rule; the team carries off-boarding out).
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 5.
- Guarantees 2 and 3 rest on the graph's candidate mode and its reason, and on the tooling contract's guarantee 2; guarantee 4 rests on the domain map's purpose ("Demonstrate, don't police"); no catalog rule states them.

## Related capabilities

Edges to other capabilities of `tech:journey/off-boarding-automation-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer off-boarding automation tooling (`tech:capability/customer-off-boarding-automation-tooling`) | precedes | Adoption documentation | Stage 2 and 3 before stage 5; only approved tools are documented (precondition 1; tooling guarantee 2). Not `requires`: no agreed link brings the tools to this subdomain (entry, open question 2) |
| Privacy requirements publication (`bss:capability/privacy-requirements-publication`) | precedes | Adoption documentation | Order only: stage 4 before stage 5. Whether documentation waits for the privacy check is open (entry, open question 4) |
| Adoption documentation | parallel_with | Component maintenance and release (`tech:capability/component-maintenance-and-release`) | Both are stage 5, "Release and documentation for Product Teams"; no source shows either using the other's output (entry, open question 6) |
| Adoption documentation | precedes | Customer off-boarding (`pt:capability/customer-off-boarding`) | Order only: stage 5 before stage 6. Not `requires`: documentation binds no team (guarantee 4), and that contract leaves open whether the tools are needed at all |

## Links

- Capability entry: [`../capabilities/adoption-documentation.md`](../capabilities/adoption-documentation.md)
- Specification: [`../specifications/adoption-documentation.feature`](../specifications/adoption-documentation.feature)
- Rules: [`team-carries-out-customer-off-boarding`](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md), [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose "Demonstrate, don't police"; Decisions from review, "Who owns the end of a customer subscription (off-boarding)?", "Which subdomains hold customer off-boarding in each team?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: [`automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding.md`](automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding.md) (the tools reach the team on that row, not through this capability). [`packaging-dissemination-to-product-engineering-packaged-reusable-assets.md`](packaging-dissemination-to-product-engineering-packaged-reusable-assets.md) carries packaged reusable assets to Product engineering; nothing crosses on it in this journey.

## Open questions

1. What makes documentation sufficient (entry, open question 1): precondition 3 cannot be checked against a stated criterion.
2. How the approved off-boarding tools reach Packaging & dissemination, and whether they are documented here at all (entry, open question 2).
3. How documentation reaches Customer success & accounts (entry, open question 3).
4. Whether documentation waits for the privacy check (entry, open question 4).
5. Revisions and teams on older versions (entry, open question 5).
6. Division with Component maintenance and release (entry, open question 6).
7. Whether drafting and approval are steps of different role holders; the graph names one accountable role.
