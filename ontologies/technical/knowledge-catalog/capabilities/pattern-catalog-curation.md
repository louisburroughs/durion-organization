---
id: tech:catalog/capability/pattern-catalog-curation
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/pattern-catalog-curation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reference architectures & patterns; Technical standards; purpose "Demonstrate, don't police"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Technology portability & migration methods | Reference architectures & patterns | portability patterns" and "Reference architectures & patterns | Technical standards | proven patterns"; section 2, Architecture & Standards shared kernel "Pattern, decision, standard, component"; section 4, Product Teams, "Reference architectures & patterns | reference architectures | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Developing a technology migration method, stage 5; Proposing a technical standard, stage 1; Revising a technical standard, stage 1; Reference architecture lifecycle, stage 1; Packaging and releasing a validated innovation, stage 7)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, mode reason and roles, basis "proposal")
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/portability-pattern-capture
  - tech:catalog/contract/portability-pattern-capture
  - tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-049)
---

# Pattern catalog curation

Collects, describes and keeps current the patterns that have been proven in use, including portability patterns (graph description). It catalogues patterns; it requires no team to use one and proposes no standard by itself.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Reference architectures & patterns**, in the Technical Team's **Architecture & Standards** domain: "Proven architectures and patterns teams can adopt, including how to observe them" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Technology portability & migration methods** (Experimentation & Innovation), "source of portability patterns". The Technical context map carries it: "Technology portability & migration methods | Reference architectures & patterns | portability patterns" ("Portability lessons shape reference architectures"). Its cross-domain contract is owned by the other side and promises that every portability pattern received has been approved by the Portability method steward and comes with the transfer records it draws on ([contract](../contracts/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md), Exposed). This capability is that contract's receiving side.
- **Technical standards** (same domain), "destination of proven patterns as candidates for standards". The context map carries it: "Reference architectures & patterns | Technical standards | proven patterns" ("Proven patterns become proposed standards"). Both subdomains are in Architecture & Standards, whose shared kernel names "Pattern, decision, standard, component" (context map, section 2), so no cross-domain contract is needed.

Whether the catalog reaches the Product Teams on the row "Reference architectures & patterns | reference architectures | Out to the team" is not recorded (Open questions 4).

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`), who "confirms each was really proven in use before it enters the catalog" (graph mode reason).
- **Contributing:** Standards proposer (`tech:role/standards-proposer`): "Identification of proven patterns as candidates for standards" (graph). Observability tooling engineer (`tech:role/observability-tooling-engineer`) and Component maintainer (`tech:role/component-maintainer`): "Contributes to the decision between revising and withdrawing a reference pattern (R-50)".
- **In stage 5 of `tech:journey/migration-method-development`:** Portability method steward (`tech:role/portability-method-steward`) and Innovation disseminator (`tech:role/innovation-disseminator`), for Portability pattern capture.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can collect, describe and refresh patterns; a role confirms each was really proven in use before it enters the catalog." A described pattern is not in the catalog until a person holding the Reference architect role has confirmed it.

## Starts when

- An approved portability pattern is made available by Technology portability & migration methods (`tech:journey/migration-method-development`, stage 5, "Capture as a portability pattern"; `tech:journey/reference-architecture-lifecycle`, stage 1).
- A request or a candidate pattern arrives for a technical standard, or an approved standard is reviewed against current practice (`tech:journey/technical-standard-proposal` and `tech:journey/technical-standard-revision`, stage 1). How such a request arrives is a recorded gap of those journeys.
- A packaged innovation is offered as a candidate pattern (`tech:journey/innovation-packaging-and-release`, stage 7).
- A catalogued pattern is to be refreshed (graph description, "keeping current"). What starts a refresh is not recorded (Open questions 5).

## Ends when

The Reference architect has confirmed the described pattern, or its revision, as proven in use and it is in the pattern catalog; or has declined it, and the catalog stays as it was. Whether and how a reference architecture uses a catalogued pattern, and whether a pattern goes forward as a proposed standard, is decided elsewhere (Reference architectures & patterns' other work; Technical standards).

## Exceptions

Settled by a recorded decision, a domain or context map, a contract or a catalog rule:

- **A person confirms.** A pattern described with AI enters the catalog only once the Reference architect confirms it was proven in use (graph mode reason; candidate).
- **Only an approved portability pattern is taken in.** A drafted or declined portability pattern is not treated as a pattern ([cross-domain contract](../contracts/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md), Permitted interactions).
- **A pattern binds no team.** Only standards approved by the Management Team's Standards subdomain are binding; patterns are offered and teams adopt them by choice (Technical domain map, purpose "Demonstrate, don't police" and Decisions from review "Who approves technical standards?"). A proven pattern becomes a *proposed* standard only through Technical standards (context map, "proven patterns").
- **A pattern is not a recommendation.** Recommendations and adoptions are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1).
- **A portability pattern enters only once generalized beyond one team and used in at least one product** (steward survey, Experimentation & Innovation 10). Until the ontology measure is defined it may be catalogued only marked "ontology check missing".
- **A packaged innovation reaches a standard proposal only through the pattern catalog, once proven in use** (steward survey, Experimentation & Innovation 7).

Not settled; each is an open question:

- What counts as "proven in use" for a pattern that is not a portability pattern (Open questions 1).
- What the ontology measure is, so that a portability pattern can be catalogued as preserving the ontology (Open questions 2).
- Where evidence of other proven patterns comes from (Open questions 3).
- Whether the catalog reaches the Product Teams (Open questions 4).
- When a pattern is refreshed (Open questions 5).

## Rules it depends on

- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 1.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). Recorded; no Technical catalog entry.
- "Between domains, only agreed messages cross" (Technical context map, design principle 4; repository context-map rules): portability patterns arrive only on their cross-domain contract.
- Engineering principles (accepted): EP-ARC-02 ([architecture](../policies/engineering-principles-architecture.md)); EP-UX-07, -08, -09, -12 and -14 ([user experience](../policies/engineering-principles-user-experience.md)).
- No law is stated here.

## Used by

- `tech:journey/migration-method-development`, "Developing a technology migration method", stage 5, Capture as a portability pattern. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-standard-proposal` (stage 1), `tech:journey/technical-standard-revision` (stage 1), `tech:journey/reference-architecture-lifecycle` (stages 1 and 6) and `tech:journey/innovation-packaging-and-release` (stage 7).

## Specification

[`../specifications/pattern-catalog-curation.feature`](../specifications/pattern-catalog-curation.feature)

## Contract

[`../contracts/pattern-catalog-curation.md`](../contracts/pattern-catalog-curation.md) (draft). Cross-domain: this capability receives on [`technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns`](../contracts/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md), owned by the other side; no new one is written.

## Personal data

None. A pattern describes how software is built or moved; it names no person. The transfer records a portability pattern draws on name a team, not a member.

## Open questions

1. **Proven in use.** The mode reason has the Reference architect confirm each pattern "was really proven in use", and the graph description includes portability patterns; the journey's outcome is "A tried migration method is documented and offered as a portability pattern", tried in tools-development sandboxes (stage 3). Settled for a portability pattern (Experimentation & Innovation 10): a method tried only in a sandbox does not enter; the pattern must be generalized beyond one team and used in at least one product. What counts as proven in use for any other pattern is not recorded.
2. **Preserving the ontology.** "What 'without losing its ontology' is measured against is not defined" (gap, `tech:journey/migration-method-development`, stage 4). Decided (Experimentation & Innovation 10): until the measure is defined a portability pattern may be catalogued only marked "ontology check missing"; none is catalogued as preserving an ontology.
3. **Other sources of proven patterns.** Apart from portability patterns, no row or capability says where evidence that a pattern was proven in use comes from (a Product Team's own work, a packaged innovation, a reference architecture).
4. **The catalog and the Product Teams.** The row out to the Product Teams carries "reference architectures"; whether it also carries the pattern catalog is not recorded.
5. **Keeping current.** What starts a refresh of a catalogued pattern is not recorded. Decided (tech-049, 9 December 2026): on notice from Reference architecture publication that a reference architecture is retired, this capability decides to revise or withdraw the matching pattern; which role decides is settled by The Board (R-50, third open register, 10 December 2026): the Reference architect decides, with the Observability tooling engineer (`tech:role/observability-tooling-engineer`) and the Component maintainer (`tech:role/component-maintainer`) contributing. A revision goes through the usual describe-and-confirm steps; a withdrawal is designed as the operation `withdraw-catalog-pattern` (fourth open register, tech4-028; contract precondition 6 and guarantee 10). Whether a pattern can be retired from the catalog for another reason is not recorded.
6. **Portability pattern and pattern.** The cross-domain contract asks whether a portability pattern is a kind of the Architecture & Standards "pattern" (its open question 1). The graph description ("including portability patterns") supports cataloguing them as patterns; whether the two words have one meaning is for the glossary.
7. **What comes back.** Whether this subdomain tells Technology portability & migration methods which patterns it catalogued is not recorded (cross-domain contract, open question 3).
8. **Role question, parked:** who holds the Reference architect role is for the Management domain map's open questions.
