---
id: tech:catalog/contract/standards-proposal-drafting
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/standards-proposal-drafting
graph_nodes: [tech:capability/standards-proposal-drafting]
sources:
  - tech:catalog/capability/standards-proposal-drafting
  - tech:catalog/specification/standards-proposal-drafting
  - tech:catalog/contract/pattern-catalog-curation
  - tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards
  - tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice
  - mgmt:catalog/contract/standards-publication-and-versioning
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
---

# Standards proposal drafting: capability contract

Promises the Management Team's Standards subdomain that every proposed standard, revision or retirement it receives from the Technical Team has been approved by the Standards proposer, and promises every team that a proposal binds nobody and changes no standard in force until Standards approves it. Written for `tech:journey/innovation-packaging-and-release`, stage 7; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proven pattern as a candidate for a standard | A catalogued pattern offered as a candidate for a proposed standard | Reference architectures & patterns, same domain (row "proven patterns"; `tech:catalog/contract/pattern-catalog-curation`, Outputs) | no | when the draft starts from a proven pattern |
| Recorded decisions that inform standards | Recurring or significant architecture decisions | Architecture decision practice (ADRs), same domain (row "decisions") | no | when the draft starts from them |
| A packaged innovation offered as a candidate standard | A released, recorded packaged innovation | Open: no row from Packaging & dissemination (entry, open question 1) | no | Open |
| A team's request for a standard, a revision or a retirement | That a team asks for one, and why | Open: no row carries it (entry, open question 2) | no | Open |
| A drafted product ontology guideline proposal | A proposed product ontology guideline drafted by the specialist subdomain | Knowledge Engineering (steward survey, Architecture & Standards 4; no context-map row yet) | no | for a product ontology guideline |
| The approved standard concerned | The standard and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | for a revision or a retirement |
| Security and privacy policies built into the draft | The policies the standard must meet, as Security policy incorporation applies them | Technical standards (`tech:capability/security-policy-incorporation`), from Business Support (row "security policies") | no | when a policy applies to what the standard covers |
| The Standards proposer's decision | Approval of the draft as the Technical Team's proposal, or a decline | Standards proposer (`tech:role/standards-proposer`) | no | always, before anything is submitted |
| Standards' decision on the proposal | Approved, or returned with reasons | Standards (`mgmt:role/standards-steward`), on the row "proposed ⇄ approved standards (Standards)" | no | after submission |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A draft awaiting the Standards proposer | A standard, a revision or a retirement drafted with AI help | Standards proposer | no |
| A proposed standard or revision | The Technical Team's proposal, as the Standards proposer approved it | Standards (`tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards`) | no |
| A proposal to retire a standard | That the Technical Team proposes an approved standard be retired | Standards (`tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`) | no |
| The proposal with Standards' decision | A submitted proposal and the decision Standards returned on it | Technical standards (Standards proposer; Reference architect) | no |

## Preconditions

1. For a draft to be approved, declined or read: it exists, awaiting the Standards proposer (scenarios "A draft the Standards proposer has not approved is not a proposal" and "A declined draft is not submitted").
2. For a submission: the Standards proposer has approved the draft (scenario "An approved draft is submitted to Standards as a proposed standard"; graph mode reason).
3. For a revision or a retirement: the standard concerned is approved and published (scenario "A revision or retirement is proposed only for a published standard"; `mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
4. For a draft that starts from a packaged innovation or from a team's request: Open (entry, open questions 1 and 2). None is drafted on an assumed route.
5. For a submitted proposal to be read: it has been submitted (guarantee 1).

## Guarantees

1. A draft the Standards proposer has approved is submitted to Standards as a proposed standard, revision or retirement, and the Standards steward has it for a decision ("An approved draft is submitted to Standards as a proposed standard").
2. Nothing is submitted to Standards before the Standards proposer approves it; a draft prepared with AI is not a proposal ("A draft the Standards proposer has not approved is not a proposal"; graph mode reason).
3. A declined draft is not submitted, and the approved standards in force are unchanged ("A declined draft is not submitted").
4. A proposal binds no team and stays advice until Standards approves it; a standard it would revise or retire still applies until then ("A proposal binds no team until Standards approves it"; Technical domain map, Decisions from review "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?").
5. No revision or retirement is proposed for a standard that is not approved and published ("A revision or retirement is proposed only for a published standard").
6. This capability approves, publishes and retires nothing, and changes nothing in any team's product (entry, Where it sits and Exceptions; Technical scope decision "Architecture & platform services").
7. A product ontology guideline proposal drafted in Knowledge Engineering reaches Standards only as submitted here, after the Standards proposer's approval, for a decision in Standards' one approval capability ("A product ontology guideline proposal drafted in Knowledge Engineering is submitted through Technical standards"; steward survey, Architecture & Standards 4).

Not promised, because nothing recorded supports it: that a packaged innovation is drafted into a proposal (entry, open question 1); that the teams a standard would bind are consulted first (entry, open question 3); that a returned proposal is redrafted (entry, open question 5).

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A draft is approved, declined or read and none exists | `tech.not-found.standard-proposal-draft-not-found` | Nothing changes | Has the draft prepared first |
| A draft is to be submitted and the Standards proposer has not approved it | `tech.not-ready.standard-proposal-not-approved` | Nothing is submitted (guarantee 2) | Puts the draft to the Standards proposer |
| The Standards proposer declines a draft | `tech.declined.standard-proposal-draft-not-accepted` | Nothing is submitted; the standards in force are unchanged (guarantee 3) | Redrafts, or leaves it |
| A revision or retirement names a standard that is not approved and published | `mgmt.not-found.standard-not-published` (existing, Management) | Nothing is drafted or submitted (guarantee 5) | Checks which standard is meant |
| A proposal is to be treated as binding, published, or applied to a team before Standards approves it | `tech.declined.standard-proposal-binds-no-team` | Nothing binds and nothing is published (guarantees 4 and 6) | Waits for Standards' decision; publication follows approval in Standards |
| A submitted proposal is asked for and none exists | `tech.not-found.standard-proposal-not-found` | Nothing is returned; no draft is returned as a proposal | Checks which proposal is meant |
| A packaged innovation is to go forward as a standard proposal | `tech.undecided.innovation-to-standard-route-not-decided` | Nothing is drafted from it | Stops and raises the open question (entry, open question 1) |
| A team's request for a standard, a revision or a retirement is to be taken in | `tech.undecided.standards-request-intake-not-defined` | Nothing is drafted on an assumed route | Stops and raises the open question (entry, open question 2) |
| A draft is to be submitted and it is needed whether the teams it would bind must be consulted first | `tech.undecided.standards-consultation-before-submission` | Nothing is submitted on an assumed rule | Stops and raises the open question (entry, open question 3) |
| It is needed what a proposal must hold, including whether a retirement names a successor | `tech.undecided.standard-proposal-content-not-defined` | Nothing is submitted on an assumed content | Stops and raises the open question (entry, open question 4) |
| A proposal Standards returned is to be redrafted and submitted again | `tech.undecided.standard-proposal-resubmission-after-decline` | The returned proposal stays as returned | Stops and raises the open question (entry, open question 5) |
| A working standard is to be drafted from a regulatory requirement and it is not decided whether Standards or the Technical Team drafts it | `mgmt.undecided.working-standard-drafting-route` (existing, Management) | Nothing is drafted on an assumed route | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `bss:catalog/policy/security-policies-published-once-for-every-team` (points 2 and 4): the input "Security and privacy policies built into the draft"; a draft takes the policies as given.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` (point 1): a packaged innovation recorded as a recommendation is not a standard; `tech.undecided.innovation-to-standard-route-not-decided`.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantees 4 and 6, `tech.declined.standard-proposal-binds-no-team`.
- "The Technical Team proposes a retirement, and any team may ask it to; Standards approves" (domain maps, Decisions from review; no catalog entry): guarantees 1 and 4.

## Related capabilities

Edges to other capabilities of `tech:journey/innovation-packaging-and-release`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Pattern catalog curation (`tech:capability/pattern-catalog-curation`) | precedes | Standards proposal drafting | Both in stage 7; a catalogued pattern is offered to Technical standards as a candidate ("proven patterns: Proven patterns become proposed standards"; pattern-catalog-curation contract, Outputs). Not `requires`: a draft may start from other candidates |
| Adoption support (`tech:capability/adoption-support`) | precedes | Standards proposal drafting | Order only: stage 6 before stage 7. No source shows adoption support handing this capability anything |

No edge to Innovation packaging, Licence clearance record keeping, Vendor and licence assessment, Adoption documentation, Component intake, Component maintenance and release, Innovation adoption reporting or Recommendation and adoption register is reported: no row or contract shows them giving this capability anything directly (entry, open question 1).

## Links

- Capability entry: [`../capabilities/standards-proposal-drafting.md`](../capabilities/standards-proposal-drafting.md)
- Specification: [`../specifications/standards-proposal-drafting.feature`](../specifications/standards-proposal-drafting.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Technical and Management domain maps, Decisions from review, "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?"
- Cross-domain contracts it relies on: [`technical-standards-to-standards-proposed-and-approved-standards`](technical-standards-to-standards-proposed-and-approved-standards.md) (written with this contract); [`technical-standards-to-standards-retirement-proposals-and-exception-advice`](technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (its retirement side is still marked Open). The rows "proven patterns" and "decisions" are inside Architecture & Standards and need none.

## Open questions

1. A packaged innovation as a standard proposal (entry, open question 1): precondition 4.
2. How a team's request reaches Technical standards (entry, open question 2): precondition 4.
3. Consultation before submission (entry, open question 3).
4. What a proposal holds, including a successor (entry, open question 4).
5. What follows a decline in Standards (entry, open question 5).
6. Who drafts a working standard from a regulatory requirement (entry, open question 6).
7. The two context maps word the Standards row differently (entry, open question 7).
8. Guarantees 1 to 3 rest on the graph's candidate mode; guarantees 4 to 6 on draft domain and context maps and a draft Management contract; guarantee 7 on a Board decision of 7 December 2026, read as naming this capability (entry, open question 10).
