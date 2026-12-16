---
id: tech:catalog/contract/pattern-catalog-curation
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/pattern-catalog-curation
graph_nodes: [tech:capability/pattern-catalog-curation]
sources:
  - tech:catalog/capability/pattern-catalog-curation
  - tech:catalog/specification/pattern-catalog-curation
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/policy/engineering-principles-user-experience
  - tech:catalog/contract/portability-pattern-capture
  - tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-049)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-010)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-50)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-028)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (tech5-024)
---

# Pattern catalog curation: capability contract

Promises Architecture & Standards, and every team that reads the pattern catalog, that a pattern is in the catalog only once the Reference architect has confirmed it was proven in use, and that a portability pattern is taken in only once the Portability method steward has approved it; and promises that a catalogued pattern binds no team, is not a standard and is not a recommendation. Written for `tech:journey/migration-method-development`, stage 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| An approved portability pattern | A lesson of technology transfers, approved by the Portability method steward, with the transfer records it draws on | Technology portability & migration methods (cross-domain contract, Exposed) | no | when the pattern is a portability pattern |
| *Proposed.* Evidence of another proven pattern | That a pattern other than a portability pattern was used and worked | Open (entry, open question 3) | no | Open |
| *Proposed.* The meaning of proven in use | What the Reference architect checks before confirming | Open (entry, open question 1) | no | Open |
| The Reference architect's decision | Confirmation that the described pattern, or its revision, was proven in use; or a decline; or, on notice of a retired reference architecture, the choice between revising and withdrawing the matching pattern (R-50) | Reference architect (`tech:role/reference-architect`); the Observability tooling engineer and the Component maintainer contribute to the choice on notice (R-50) | no | always, before anything enters or leaves the catalog |
| That a reference architecture is withdrawn | Notice that a published reference architecture is retired and withdrawn (tech-049) | Reference architecture publication, same subdomain (`tech:operation/reference-architecture-publication/withdraw-reference-architecture`) | no | for a revision or withdrawal on notice (guarantee 9) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A described pattern, awaiting confirmation | A pattern, or a revision of one, described with AI from the evidence | Reference architect | no |
| A catalogued pattern | A pattern confirmed as proven in use, with what it draws on, in the pattern catalog | Reference architectures & patterns (the pattern catalog). *Proposed:* Open: Product Teams (entry, open question 4) | no |
| A proven pattern as a candidate for a standard | That a catalogued pattern may be taken forward as a proposed standard | Technical standards, same domain (context-map row "proven patterns"); Standards proposer (`tech:role/standards-proposer`) | no |
| That a catalogued pattern is withdrawn | That a pattern matching a retired reference architecture is no longer in the catalog (guarantee 10) | Reference architectures & patterns (the pattern catalog); Technical standards, same domain, so a withdrawn pattern is not taken forward as a candidate | no |

## Preconditions

1. For a portability pattern: the Portability method steward has approved it and it is available with its transfer records ("A portability pattern that is not approved is not taken in"; cross-domain contract, Exposed and Permitted interactions).
2. For a pattern or a revision to enter the catalog: the Reference architect has confirmed it was proven in use ("An approved portability pattern enters the catalog once the Reference architect confirms it"; graph mode reason). *Proposed:* Open: what counts as proven in use (entry, open question 1).
3. For a confirmation or a decline: a described pattern exists, awaiting confirmation (scenarios 2 and 3).
4. For a pattern to be read from the catalog: it has entered it (guarantee 1).
5. For a portability pattern to enter: it has been generalized beyond one team and used in at least one product ("A portability pattern not yet used in a product does not enter the catalog"; Experimentation & Innovation 10).
6. For a pattern to be withdrawn on notice: Reference architecture publication has given notice that the matching reference architecture is retired, the pattern is in the catalog, and the Reference architect has chosen withdrawal over revision ("A retired reference architecture's pattern is revised or withdrawn on notice"; tech-049; R-50). A revision instead goes through preconditions 2 and 3.

## Guarantees

1. A confirmed pattern is in the pattern catalog with what it draws on; for a portability pattern, the transfer records ("An approved portability pattern enters the catalog once the Reference architect confirms it").
2. No described pattern, and no revision, is in the catalog before the Reference architect confirms it ("A described pattern is not in the catalog until it is confirmed"; graph mode reason).
3. *Proposed.* A declined description does not enter the catalog, and the catalog stays as it was ("A declined pattern does not enter the catalog").
4. Nothing is described or catalogued from a drafted or declined portability pattern ("A portability pattern that is not approved is not taken in"; cross-domain contract, Permitted interactions).
5. A catalogued pattern requires nothing of any team, is not a standard and is not a recommendation; it becomes a proposed standard only through Technical standards, and only Standards-approved standards bind ("A catalogued pattern binds no team and is not a standard"; Technical domain map, purpose and Decisions from review; context-map row "proven patterns"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 1).
6. A portability pattern enters the catalog only once generalized beyond one team and used in at least one product ("A portability pattern not yet used in a product does not enter the catalog"; Experimentation & Innovation 10).
7. Until the ontology measure is defined, a portability pattern is catalogued only marked "ontology check missing", and none is catalogued as preserving an ontology ("A portability pattern is catalogued marked ontology check missing"; Experimentation & Innovation 10).
8. A packaged innovation reaches a standard proposal only through the pattern catalog, once proven in use ("A packaged innovation reaches a standard proposal only through the catalog"; Experimentation & Innovation 7).
9. On notice from Reference architecture publication that a reference architecture is retired, this capability decides whether to revise or withdraw the matching pattern ("A retired reference architecture's pattern is revised or withdrawn on notice"; tech-049, 9 December 2026). The Reference architect decides, with the Observability tooling engineer and the Component maintainer contributing (The Board, R-50, third open register, 10 December 2026). A revision is described and confirmed like any pattern (guarantee 2); a withdrawal is made by `withdraw-catalog-pattern` (fourth open register, tech4-028).
10. A pattern withdrawn on notice is no longer in the catalog and is not offered as a candidate for a standard; nothing changes in any product, and no team is required to stop using it (same scenario; guarantee 5; "A pattern withdrawn on notice leaves teams free to keep using it", fifth open register, tech5-024).

Not promised, because nothing recorded supports it: that a pattern is catalogued as preserving an ontology (entry, open question 2); that the catalog reaches the Product Teams (entry, open question 4); that anything goes back to Technology portability & migration methods (entry, open question 7).

## Error behaviour

New codes are reported in the run notes; the others exist in the Technical `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A portability pattern is put forward that the Portability method steward has not approved | `tech.not-ready.portability-pattern-not-approved` (existing) | Nothing is described or catalogued from it (guarantee 4) | Waits for the approval in Portability pattern capture |
| *Proposed.* A portability pattern is asked for and none has been approved for the subject meant | `tech.not-found.portability-pattern-not-found` (existing) | Nothing changes | Checks which pattern is meant |
| A pattern or a revision is to enter the catalog and the Reference architect has not confirmed it | `tech.not-ready.catalog-pattern-not-confirmed` | Nothing enters the catalog (guarantee 2) | Puts the description to the Reference architect |
| *Proposed.* The Reference architect declines a described pattern | `tech.declined.catalog-pattern-not-accepted` | The catalog stays as it was (guarantee 3) | Redescribes from the evidence, or leaves it |
| *Proposed.* A described pattern is confirmed, declined or read and none exists | `tech.not-found.catalog-pattern-draft-not-found` | Nothing changes | Has the pattern described first |
| *Proposed.* A pattern is asked for from the catalog and it is not in it | `tech.not-found.catalog-pattern-not-found` | Nothing is returned in its place; no draft is returned as a catalogued pattern | Checks which pattern is meant |
| A portability pattern is to be confirmed and it has not been generalized beyond one team or used in a product (guarantee 6) | `tech.not-ready.catalog-pattern-not-confirmed` | Nothing enters the catalog | Waits until the pattern is generalized and used in a product |
| *Proposed.* A pattern that is not a portability pattern is to be confirmed and what counts as proven in use is needed | `tech.undecided.proven-in-use-not-defined` | The description stays a description | Stops and raises the open question (entry, open question 1) |
| A portability pattern is to be catalogued as preserving an ontology and was tried only on a sample application with no product catalog | `tech.not-ready.ontology-check-missing` (existing; open register 2, tech2-010) | Nothing is catalogued as preserving an ontology; the pattern is catalogued only marked "ontology check missing" (guarantee 7) | Has the check run against a product's catalog and graph where one exists (Experimentation & Innovation 9) |
| *Proposed.* A pattern other than a portability pattern is put forward and no source of evidence that it was proven in use is recorded | `tech.undecided.pattern-evidence-source-not-defined` | Nothing is described on an assumed source | Stops and raises the open question (entry, open question 3) |
| The catalog is asked to make a pattern binding, to propose it as a standard itself, or to record it as a recommendation | `tech.declined.catalog-pattern-is-not-a-standard` | Nothing is required, proposed or recorded (guarantee 5) | Technical standards for a proposed standard; the Recommendation and adoption register for a recommendation |
| *Proposed.* A pattern is to be withdrawn on notice and the reference architecture named is not one Reference architecture publication has withdrawn (precondition 6) | `tech.not-found.reference-architecture-not-found` (existing) | Nothing is withdrawn; the catalog stays as it was | Checks which reference architecture is meant |
| *Proposed.* A pattern is to be withdrawn and it is not in the catalog | `tech.not-found.catalog-pattern-not-found` (existing) | Nothing changes | Checks which pattern is meant |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` (point 1): guarantee 5 and `tech.declined.catalog-pattern-is-not-a-standard`.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no Technical catalog entry): guarantee 5.
- "Between domains, only agreed messages cross" (Technical context map, design principle 4; no catalog entry): precondition 1 and guarantee 4.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md), EP-ARC-02, and [`tech:catalog/policy/engineering-principles-user-experience`](../policies/engineering-principles-user-experience.md), EP-UX-07, EP-UX-08, EP-UX-09, EP-UX-12 and EP-UX-14 (accepted, The Board, 15 December 2026). Which guarantee each backs is open.

## Related capabilities

Edges to other capabilities of `tech:journey/migration-method-development`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Pattern catalog curation | requires | Portability pattern capture (`tech:capability/portability-pattern-capture`) | Precondition 1 holds only because Portability pattern capture approved the pattern and made it available (its contract, guarantee 1; cross-domain contract, Exposed); same stage (5) |
| *Proposed.* Pattern catalog curation | precedes | Adoption documentation (`tech:capability/adoption-documentation`) | Order only: stage 5 before stage 6. Not `requires` or `triggers`: no source shows documentation for adopters taking anything from the catalog |

No edge to Model provider watch, Recommended component watch, Tooling needs gathering, Migration method development, Sandbox provisioning, Technology transfer experiments, Ontology consistency checking or Ontology coverage measurement is reported: no source shows them giving this capability anything directly; what they produce reaches it, if at all, through Portability pattern capture.

## Links

- Capability entry: [`../capabilities/pattern-catalog-curation.md`](../capabilities/pattern-catalog-curation.md)
- Specification: [`../specifications/pattern-catalog-curation.feature`](../specifications/pattern-catalog-curation.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police") and Decisions from review "Who approves technical standards?"
- Cross-domain contracts it relies on: [`technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns`](technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md) (receiving side). The row "proven patterns" to Technical standards is inside Architecture & Standards and has no cross-domain contract.

## Open questions

1. What counts as proven in use for a pattern that is not a portability pattern (entry, open question 1): precondition 2. A portability pattern needs generalization beyond one team and use in a product (precondition 5).
2. What the ontology measure is (entry, open question 2); until then guarantee 7 applies.
3. Other sources of proven patterns (entry, open question 3): the second input is open.
4. Whether the catalog reaches the Product Teams (entry, open question 4).
5. What starts a refresh, and whether a pattern can be retired from the catalog for a reason other than the retirement of a reference architecture (entry, open question 5; the retirement case is decided, guarantee 9).
6. Whether a portability pattern and a pattern have one meaning (entry, open question 6).
7. Whether anything goes back to Technology portability & migration methods (entry, open question 7).
8. Guarantee 3 rests on a `@proposed` scenario.
