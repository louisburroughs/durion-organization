---
id: tech:catalog/contract/adr-and-ddr-practice
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/adr-and-ddr-practice
graph_nodes: [tech:capability/adr-and-ddr-practice]
sources:
  - tech:catalog/capability/adr-and-ddr-practice
  - tech:catalog/specification/adr-and-ddr-practice
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/README.md
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-057)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-058)
---

# DDR practice (formerly "ADR and DDR practice"): capability contract

Promises every Product Team a practice for recording domain decisions (DDRs) alongside its specifications, linked to the ADR practice that Architecture decision practice (ADRs) keeps (Knowledge Engineering 10), drafted with AI and approved by a person holding the Specification practice coach role before it is offered with the specification and contract templates; and promises that the practice presents DDRs as favored, never required, and records, approves or rejects no team's decisions. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product-ontology guidelines on decision records | Guide 3, "Decision records" and "Decisions while modelling", and rules 10 and 12, which the practice must stay consistent with | Published in the organization ontology (approved in Standards, proposed by the Technical Team; guidelines README). Open: no context-map row names the route | no | always |
| The architecture decision record practice | How architecture decisions are recorded and linked to business decisions | Architecture decision practice (ADRs), Architecture & Standards, where ADR practice sits (Knowledge Engineering 10; `tech:capability/adr-method-and-templates`), on the agreed link between the two practices. The link carries identifiers only (the id and status of the ADR, and for a DDR the ADR it should be read with) and no text (decided 9 December 2026, `FINAL-SET.md` tech-057). The link is the context-map row "Specification & contract methods \| Architecture decision practice (ADRs) (both ways) \| decision-record link (DDR to ADR)" (Technical context map, section 1) | no | for the link between DDRs and ADRs |
| The domain decision side | How domain decisions fit the ontology lifecycle | Ontology methodologist (`tech:role/ontology-methodologist`), contributing role in the graph; Ontology engineering methods, same domain | no | for the DDR part |
| *Proposed.* The coach's approval or decline | Whether a drafted practice is offered | Specification practice coach (`tech:role/specification-practice-coach`) | no | for a draft to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The decision record practice | How DDRs are recorded alongside specifications and what each holds, with the link to the ADRs that implement them (ADR practice itself from Architecture decision practice) | Catalog stewardship & change control, Product Team (cross-domain contract, row "specification & contract templates") | no |
| *Proposed.* A drafted revision | A practice drafted by AI, awaiting the coach's approval | Specification practice coach; held in Specification & contract methods | no |

## Preconditions

1. *Proposed.* For a practice to be offered: the Specification practice coach has approved it ("A drafted practice is not offered until the coach approves it"; graph mode reason).
2. *Proposed.* For an approval or a decline: a drafted revision exists.
3. For the practice to be read: an approved practice exists (guarantee 1).
4. For the link between DDRs and ADRs to be revised: the ADR practice it links to is the one Architecture decision practice (ADRs) keeps (Knowledge Engineering 10). The link is carried on the row "decision-record link (DDR to ADR)" (Technical context map, section 1).

## Guarantees

1. An approved practice is available to every Product Team without a request, and keeps two records apart: an architecture decision as an ADR linked to the business decision it implements, and a material behavioral choice as a DDR with its context, options, choice, reasons and approving steward ("An approved practice keeps architecture decisions and domain decisions apart"; guide 3).
2. The practice offers DDRs as favored practice and requires no team to record them ("The practice never presents a DDR as required"; rule 12, *Proposed: favored, not yet mandated*; operating model, "DDR adoption" among the decisions to ratify).
3. *Proposed.* A drafted revision is not offered until the coach approves it; the practice approved before still stands, and a declined draft does not stand ("A drafted practice is not offered until the coach approves it").
4. The Technical Team records, approves or rejects none of a team's decisions, and requires nothing of a team on the practice's own authority ("The practice records and approves no team's decisions"; policy, points 1 to 3).
5. The practice holds no personal data (entry, Personal data).
6. The practice drafts and offers no ADR method or template of its own; ADR practice sits in Architecture decision practice (ADRs), and the DDR practice links to it ("ADR practice is Architecture decision practice's; the DDR practice links to it"; Knowledge Engineering 10).
7. The link to ADR practice carries identifiers only, in both directions (the id and status of the ADR or DDR, and for a DDR the ADR it should be read with) and no text; neither practice changes or approves the other's records (decided 9 December 2026, `FINAL-SET.md` tech-057).

Not promised, because nothing recorded supports it: which of a product's decisions go into which record (entry, open question 2); that teams are told when the practice changes (open question 3); whether a DDR names a role or a person as approver (open question 4).

## Error behaviour

All codes are new and reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted practice is to be offered or read as the practice and the coach has not approved it | `tech.not-ready.specification-method-not-approved` | Nothing is offered; the approved practice stands (guarantee 3) | Puts the draft to the Specification practice coach |
| *Proposed.* The coach declines a drafted practice | `tech.declined.specification-method-not-accepted` | The draft does not stand (guarantee 3) | Changes the draft and proposes it again |
| *Proposed.* A draft is to be approved or declined and none exists | `tech.not-found.specification-method-draft-not-found` | Nothing changes | Has the practice drafted first |
| *Proposed.* The practice is asked for and none has been approved | `tech.not-found.specification-method-not-found` | No draft is given in its place | Works from the product-ontology guidelines |
| The practice is asked to record, approve or reject a team's decision, or to require a team to record ADRs or DDRs | `tech.declined.outside-specification-contract-methods` | Nothing of it is done (guarantees 2 and 4) | The team records and approves its own decisions; Standards for anything binding, including DDR adoption |
| An ADR method or template is to be drafted or revised here | `tech.declined.outside-specification-contract-methods` | Nothing is drafted or offered that would duplicate or contradict Architecture decision practice (ADRs) (guarantee 6) | Takes it to ADR method and templates in Architecture decision practice (ADRs) |
| *Proposed.* Teams are to be told that the practice changed | `tech.undecided.specification-method-change-notice-not-defined` | The approved practice can be read; no notice is sent on an assumption | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantees 2 and 4.
- Context-map design rules ("never routine approval gates"; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/adr-and-ddr-practice` | parallel_with | `pt:capability/model-decision-record` | Both at stage 13, "Classification of rules, decision records and state models", with no order given. Not `requires`: the team needs no request and the practice binds no team (guarantee 4) |
| `tech:capability/adr-and-ddr-practice` | parallel_with | `pt:capability/rule-classification-and-state-modeling` | Both at stage 13, with no order given |
| `tech:capability/adr-and-ddr-practice` | parallel_with | `tech:capability/rule-proposal-for-stewards` | Both at stage 13, with no order given |

## Links

- Capability entry: [`../capabilities/adr-and-ddr-practice.md`](../capabilities/adr-and-ddr-practice.md)
- Specification: [`../specifications/adr-and-ddr-practice.feature`](../specifications/adr-and-ddr-practice.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering (Specification & contract methods) and Architecture & Standards (Architecture decision practice (ADRs)); guidelines rules 10 (*Established*) and 12 (*Proposed*).
- Cross-domain contracts it relies on: [`specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates`](specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) (draft, written in this run).

## Open questions

1. Settled 7 December 2026 (Knowledge Engineering 10): ADRs in Architecture decision practice (ADRs), DDRs here, with an agreed link (guarantee 6). What the link carries is decided 9 December 2026 (identifiers only; guarantee 7; `FINAL-SET.md` tech-057). The context-map row for the link is "decision-record link (DDR to ADR)" (Technical context map, section 1).
2. Which of a product's decisions go into which record (entry, open question 2).
3. How teams learn that the practice changed (entry, open question 3).
4. Whether a DDR names a role or a person as approver (entry, open question 4).
5. Guarantee 3 rests on the candidate mode and a @proposed scenario; guarantees 1, 2 and 4 rest on the accepted entry, specification and policy.
