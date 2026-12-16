---
id: tech:catalog/contract/standards-proposal-drafting
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-043)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-026, tech3-032, tech3-046, tech3-048)
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/policy/engineering-principles-security
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-052)
---

# Standards proposal drafting: capability contract

Promises the Management Team's Standards subdomain that every proposed standard, revision or retirement it receives from the Technical Team has been approved by the Standards proposer and records the comments of the teams it would bind, and promises every team that a proposal binds nobody and changes no standard in force until Standards approves it. Written for `tech:journey/innovation-packaging-and-release`, stage 7; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proven pattern as a candidate for a standard | A catalogued pattern offered as a candidate for a proposed standard | Reference architectures & patterns, same domain (row "proven patterns"; `tech:catalog/contract/pattern-catalog-curation`, Outputs) | no | when the draft starts from a proven pattern |
| Recorded decisions that inform standards | Recurring or significant architecture decisions | Architecture decision practice (ADRs), same domain (row "decisions") | no | when the draft starts from them |
| A team's request for a standard, a revision or a retirement | That a team asks for one, and why | The requesting team, through the one intake in Technical standards, which this capability holds (`record-standard-request`; Experimentation & Innovation 7; Q-123). From another team it travels on the existing standards rows, widened to carry it: Product Team (Product engineering), Business Support (security policies row) and Management Team (Standards) (third open register, tech3-032). From a Product Team the sender is `pt:operation/architecture-and-framework-selection/request-standard-change`, a command, not `request-standards-exception`; nothing is approved before it is sent, and it is taken here as an input fact with no event (fourth open register, pt4-070) | no | when the draft starts from a request |
| Comments of the teams the proposal would bind | What each team says about the draft; for a product ontology guideline, what Product Teams' stewards say. A comment approves nothing | The teams concerned; Product Teams' stewards for a guideline (Shared Operations 2; Product Ontology 18; Experimentation & Innovation 7). No context-map row carries them yet | no | before a draft is submitted |
| A drafted product ontology guideline proposal | A proposed product ontology guideline drafted by the specialist subdomain | Knowledge Engineering: `tech:capability/product-ontology-guideline-drafting` hands its draft to this capability (steward survey, Architecture & Standards 4; tech-043, 9 December 2026), on the row Ontology engineering methods to Technical standards (customer-supplier; Technical map only) | no | for a product ontology guideline |
| The approved standard concerned | The standard and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | for a revision or a retirement |
| Security and privacy policies built into the draft | The policies the standard must meet, as Security policy incorporation applies them | Technical standards (`tech:capability/security-policy-incorporation`), from Business Support (row "security policies") | no | when a policy applies to what the standard covers |
| The Standards proposer's decision | Approval of the draft as the Technical Team's proposal, or a decline | Standards proposer (`tech:role/standards-proposer`) | no | always, before anything is submitted |
| Standards' decision on the proposal | Approved, or returned with reasons | Standards (`mgmt:role/standards-steward`), on the row "proposed ⇄ approved standards (Standards)" | no | after submission |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A team's request for a standard, a revision or a retirement | The request as recorded at the one intake, with the team's reasons; the start of a draft, not an approval (guarantee 11) | Technical standards, same subdomain (for drafting) | no |
| A draft awaiting the Standards proposer | A standard, a revision or a retirement drafted with AI help | Standards proposer | no |
| A proposed standard or revision | The Technical Team's proposal, as the Standards proposer approved it, with the comments of the teams it would bind recorded in it | Standards (`tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards`) | no |
| A proposal to retire a standard | That the Technical Team proposes an approved standard be retired | Standards (`tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`) | no |
| The proposal with Standards' decision | A submitted proposal and the decision Standards returned on it | Technical standards (Standards proposer; Reference architect) | no |

## Preconditions

1. *Proposed.* For a draft to be approved, declined or read: it exists, awaiting the Standards proposer (scenarios "A draft the Standards proposer has not approved is not a proposal" and "A declined draft is not submitted").
2. For a submission: the Standards proposer has approved the draft (scenario "An approved draft is submitted to Standards as a proposed standard"; graph mode reason).
3. For a revision or a retirement: the standard concerned is approved and published (scenario "A revision or retirement is proposed only for a published standard"; `mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
4. For a draft that starts from a team's request: the request came in through the one intake in Technical standards (Experimentation & Innovation 7). A packaged innovation is never a starting point on its own: it comes only as a proven pattern from the pattern catalog (same decision; entry, open question 1).
5. For a submitted proposal to be read: it has been submitted (guarantee 1).
6. For a submission: the teams the proposal would bind, and for a product ontology guideline the Product Teams' stewards, have been heard, and their comments are recorded in the proposal (Shared Operations 2; Product Ontology 18; Experimentation & Innovation 7).
7. For a resubmission of a proposal Standards returned: the new version answers each of Standards' recorded reasons (third open register, tech3-046).

## Guarantees

1. A draft the Standards proposer has approved is submitted to Standards as a proposed standard, revision or retirement, and the Standards steward has it for a decision ("An approved draft is submitted to Standards as a proposed standard").
2. *Proposed.* Nothing is submitted to Standards before the Standards proposer approves it; a draft prepared with AI is not a proposal ("A draft the Standards proposer has not approved is not a proposal"; graph mode reason).
3. *Proposed.* A declined draft is not submitted, and the approved standards in force are unchanged ("A declined draft is not submitted").
4. A proposal binds no team and stays advice until Standards approves it; a standard it would revise or retire still applies until then ("A proposal binds no team until Standards approves it"; Technical domain map, Decisions from review "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?").
5. No revision or retirement is proposed for a standard that is not approved and published ("A revision or retirement is proposed only for a published standard").
6. This capability approves, publishes and retires nothing, and changes nothing in any team's product (entry, Where it sits and Exceptions; Technical scope decision "Architecture & platform services").
7. A product ontology guideline proposal drafted in Knowledge Engineering reaches Standards only as submitted here, after the Standards proposer's approval, for a decision in Standards' one approval capability ("A product ontology guideline proposal drafted in Knowledge Engineering is submitted through Technical standards"; steward survey, Architecture & Standards 4).
8. A proposal records the comments of the teams it would bind, and for a product ontology guideline those of Product Teams' stewards, heard before submission; a comment approves nothing, and Standards holds no separate consultation ("The teams a proposal would bind are heard before submission"; Management steward-survey decisions, Shared Operations 2; Product Team steward-survey decisions, Product Ontology 18; Technical steward-survey decisions, Experimentation & Innovation 7).
9. A packaged innovation reaches a standard proposal only through the pattern catalog, once proven in use; nothing is drafted from a packaged innovation directly ("A packaged innovation is drafted only as a proven pattern"; Experimentation & Innovation 7).
10. The proposal is decided in Standards by Management Team consensus with the CTO's agreement, and Standards records the decision with its reasons; this capability decides nothing (Management steward-survey decisions, Shared Operations 1). No scenario states it.
11. A team's request for a standard, a revision or a retirement is recorded here, at the one intake in Technical standards, with the team's reasons; a recorded request is the start of a draft, approves nothing and binds no team, and a packaged innovation is not taken as a request ("A team's request for a standard is recorded at the one intake"; Experimentation & Innovation 7; Q-123, open register 2 confirmation apply, confirmed by The Board on 10 December 2026; no capability is added).
12. A proposal Standards returned may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on resubmissions; a new version that does not answer each reason is not submitted, and the returned proposal stays as returned ("A returned proposal is put forward again only as a new version that answers each reason"; third open register, tech3-046).

Not promised, because nothing recorded supports it: that a returned proposal is in fact redrafted; whether it is redrafted is the Technical Team's choice.

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A draft is approved, declined or read and none exists | `tech.not-found.standard-proposal-draft-not-found` | Nothing changes | Has the draft prepared first |
| *Proposed.* A draft is to be submitted and the Standards proposer has not approved it | `tech.not-ready.standard-proposal-not-approved` | Nothing is submitted (guarantee 2) | Puts the draft to the Standards proposer |
| *Proposed.* The Standards proposer declines a draft | `tech.declined.standard-proposal-draft-not-accepted` | Nothing is submitted; the standards in force are unchanged (guarantee 3) | Redrafts, or leaves it |
| A revision or retirement names a standard that is not approved and published | `mgmt.not-found.standard-not-published` (existing, Management) | Nothing is drafted or submitted (guarantee 5) | Checks which standard is meant |
| A proposal is to be treated as binding, published, or applied to a team before Standards approves it | `tech.declined.standard-proposal-binds-no-team` | Nothing binds and nothing is published (guarantees 4 and 6) | Waits for Standards' decision; publication follows approval in Standards |
| *Proposed.* A submitted proposal is asked for and none exists | `tech.not-found.standard-proposal-not-found` | Nothing is returned; no draft is returned as a proposal | Checks which proposal is meant |
| A packaged innovation is to go forward as a standard proposal, or be recorded as a request, other than as a proven pattern from the pattern catalog | `tech.declined.innovation-not-a-proven-pattern` (new, **Proposal**; open register 2, tech2-034) | Nothing is drafted or recorded from it (guarantees 9 and 11) | Offers it to Pattern catalog curation once proven in use |
| A draft is to be submitted before the teams it would bind have been heard, or without their comments recorded | `tech.not-ready.binding-teams-not-heard` (new, **Proposal**; open register 2, tech2-034) | Nothing is submitted (precondition 6; guarantee 8) | Hears the teams, records their comments, then submits |
| *Proposed.* It is needed what a proposal must hold, including whether a retirement names a successor | `tech.undecided.standard-proposal-content-not-defined` | Nothing is submitted on an assumed content | Stops and raises the open question (entry, open question 4) |
| A proposal Standards returned is put forward again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (new; third open register, tech3-046; replaces the retired `tech.undecided.standard-proposal-resubmission-after-decline`) | Nothing is submitted; the returned proposal stays as returned (precondition 7; guarantee 12) | Redrafts to answer each reason, then puts the new version forward again |
| *Proposed.* A working standard is to be drafted from a regulatory requirement and it is not decided whether Standards or the Technical Team drafts it | `mgmt.undecided.working-standard-drafting-route` (existing, Management) | Nothing is drafted on an assumed route | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `bss:catalog/policy/security-policies-published-once-for-every-team` (points 2 and 4): the input "Security and privacy policies built into the draft"; a draft takes the policies as given.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` (point 1): a packaged innovation recorded as a recommendation is not a standard; guarantee 9.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantees 4 and 6, `tech.declined.standard-proposal-binds-no-team`.
- "The Technical Team proposes a retirement, and any team may ask it to; Standards approves" (domain maps, Decisions from review; no catalog entry): guarantees 1 and 4.
- Engineering principles named by the accepted specification: [architecture](../policies/engineering-principles-architecture.md) (EP-ARC-13), [security](../policies/engineering-principles-security.md) (EP-SEC-04, -10). Which term each enforces is open.

## Related capabilities

Edges to other capabilities of `tech:journey/innovation-packaging-and-release`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Pattern catalog curation (`tech:capability/pattern-catalog-curation`) | precedes | Standards proposal drafting | Both in stage 7; a catalogued pattern is offered to Technical standards as a candidate ("proven patterns: Proven patterns become proposed standards"; pattern-catalog-curation contract, Outputs). A packaged innovation reaches this capability only this way (Experimentation & Innovation 7). Not `requires`: a draft may start from other candidates |
| Adoption support (`tech:capability/adoption-support`) | precedes | Pattern catalog curation | Replaces the earlier "Adoption support precedes Standards proposal drafting": a packaged innovation goes to the pattern catalog once proven in use, and only from there to a proposal (Experimentation & Innovation 7, graph change reported by `tech-experimentation-innovation`) |

No edge to Innovation packaging, Licence clearance record keeping, Vendor and licence assessment, Adoption documentation, Component intake, Component maintenance and release, Innovation adoption reporting or Recommendation and adoption register is reported: no row or contract shows them giving this capability anything directly (entry, open question 1).

## Links

- Capability entry: [`../capabilities/standards-proposal-drafting.md`](../capabilities/standards-proposal-drafting.md)
- Specification: [`../specifications/standards-proposal-drafting.feature`](../specifications/standards-proposal-drafting.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Technical and Management domain maps, Decisions from review, "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?"
- Cross-domain contracts it relies on: [`technical-standards-to-standards-proposed-and-approved-standards`](technical-standards-to-standards-proposed-and-approved-standards.md) (written with this contract); [`technical-standards-to-standards-retirement-proposals-and-exception-advice`](technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (its retirement side is still marked Open). The rows "proven patterns" and "decisions" are inside Architecture & Standards and need none.

## Open questions

1. Settled: a packaged innovation reaches a proposal only through the pattern catalog, once proven in use (Experimentation & Innovation 7; guarantee 9).
2. Settled: teams' requests enter through one intake in Technical standards (Experimentation & Innovation 7), held by this capability (`record-standard-request`; guarantee 11; Q-123, confirmed 10 December 2026; no capability is added). A request from another team travels on the existing standards rows with the Product Team, Business Support and the Management Team, widened to two-way (third open register, tech3-032); `context-map-cartographer` draws them. The capability is the intake at stage 1 of `tech:journey/technical-standard-proposal` and `mgmt:journey/standard-retirement` (tech3-026).
3. Settled: the teams a proposal would bind comment on the draft without approving it, their comments are recorded in the proposal, and Standards holds no separate consultation; for a product ontology guideline, Product Teams' stewards are heard (Shared Operations 2; Product Ontology 18; guarantee 8). No context-map row carries the comments yet.
4. What a proposal holds, including a successor (entry, open question 4).
5. Settled: what follows a return in Standards (tech3-046; guarantee 12; entry, open question 5).
6. Who drafts a working standard from a regulatory requirement (entry, open question 6).
7. The two context maps word the Standards row differently (entry, open question 7).
8. Guarantees 2 and 3 rest on @proposed scenarios; the other guarantees rest on decided scenarios, recorded decisions or the accepted entry.
