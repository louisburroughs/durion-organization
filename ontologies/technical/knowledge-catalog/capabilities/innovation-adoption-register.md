---
id: tech:catalog/capability/innovation-adoption-register
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/innovation-adoption-register]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Packaging & dissemination; Reusable frameworks & components; purpose "Demonstrate, don't police"; Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?" and "Who records the third-party and open-source components products ship?")
  - ontologies/technical/domain-models/context-map.md (Packaging & dissemination to Reusable frameworks & components, "reusable components"; domain coupling, Experimentation & Innovation shared kernel "Experiment, innovation, reusable asset, adoption"; Product Teams, "Packaging & dissemination | packaged reusable assets | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Releasing ontology quality and validation tooling, stage 6 and its gap; Keeping the recommendation and adoption register true, "Comes from" and stage 1)
  - ontologies/product-team/domain-models/journey-map.md (Sharing a local innovation, stage 7)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, owner and journeys)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/recommendation-and-adoption-register
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components
  - pt:catalog/capability/shared-asset-dependency-tracking
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-054)
---

# Innovation adoption reporting

Passes each packaged innovation the Technical Team has recommended, and the teams that adopted it, to the one register kept in Reusable frameworks & components; and, where the innovation started in a Product Team, sends that origin team an adoption report (steward survey decision, Experimentation & Innovation 2).

The graph id keeps the older slug `innovation-adoption-register`; the label is "Innovation adoption reporting". This capability keeps no register of its own. The register is the source that Portability pattern capture reads to show that a pattern has been used in a product: the adopting team's own record of the shipped component, read in the one register (open register, tech-054). A Product Team's architecture decision record, once the team has chosen to share it, may be added as an optional supplementary source and is never the only record.

## Where it sits

Subdomain **Packaging & dissemination**, in the Technical Team's **Experimentation & Innovation** domain: "Packaging validated innovations, documenting them and helping other teams adopt them" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Reusable frameworks & components** (Architecture & Standards): "the one register of what the Technical Team recommended and who adopted it". The register itself, and every entry in it, sit there ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1; [Recommendation and adoption register](recommendation-and-adoption-register.md)). The only context-map row between the two subdomains carries "reusable components"; whether a recommendation or an adoption report crosses on it is open (Open questions, 3).
- the Product Team's **Product engineering**: "adoption of packaged innovations; confirmation of what was adopted". The only row from Packaging & dissemination to the Product Teams runs out to the team ("packaged reusable assets"); nothing is recorded as coming back (Open questions, 4).
- the Product Team's **Local innovation**: "destination of the adoption report to the origin team" (steward survey decision, Experimentation & Innovation 2).

## Roles

- **Accountable:** Innovation disseminator (`tech:role/innovation-disseminator`).
- **Contributing:** none recorded in the graph.
- **Named with it in this journey** (`tech:journey/ontology-quality-tool-release`, stage 6): the Component maintainer (`tech:role/component-maintainer`), for the register.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Passing recommended innovations and their adopters to the register is a rule-based data transfer needing no judgement." Which rule decides that an item is recommended, and what shows an adoption, are not recorded (Open questions, 1 and 2), so the transfer cannot yet run by rule alone.

## Starts when

- Ontology quality and validation tooling has been validated beyond one ontology, packaged as pipeline checks and adopted and run by Product Teams, and the recommendation and its adopters are to be recorded (`tech:journey/ontology-quality-tool-release`, stage 6, "Recording of the recommendation and adopters"). Whether that tooling is a recommendation the register holds is not stated (journey gap; Open questions, 1).
- Elsewhere in the graphs: a packaged innovation is released (`tech:journey/innovation-packaging-and-release`, stage 5), a team adopts one (`tech:journey/innovation-adoption-by-a-team`, stage 5; `tech:journey/pipeline-tooling-adoption`, stage 4), and the register receives recommendations and adoption reports (`tech:journey/recommendation-register-upkeep`, stage 1, which "Comes from" this capability).

## Ends when

The register in Reusable frameworks & components has been given the recommended packaged innovation, or a team's adoption of it against that recommendation. Making the entry is the register's own work, not this capability's (cross-domain contract, Permitted interactions). *Proposed:* this entry calls what it passes on "an adoption report".

## Exceptions

Settled by a recorded decision or a catalog rule:

- **One register, kept elsewhere.** Nothing is kept here as a second register; the entry is made in the one register in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1; `tech.declined.packaging-is-not-registering`).
- **Shared semantic models are not passed.** They stay in the Shared semantic model registry, governed by the team that built them (same policy, point 2).
- **Not what a product ships.** A product's own record of the components it ships stays with the Product Team (same policy, point 3). The Product Team's record of the validation tooling versions its ontology depends on (`pt:capability/shared-asset-dependency-tracking`) is also the team's own.
- **A recommendation is not a requirement.** Passing a recommendation or an adoption asks nothing of any team (Technical domain map, purpose, "Demonstrate, don't police").
- **The origin team hears back.** Where a packaged innovation started in a Product Team, this capability also sends that team an adoption report, as an agreed message on the existing "innovations discovered locally" link between Local innovation and Technology research & experiments (steward survey decision, Experimentation & Innovation 2). The report names teams, never a person, and asks nothing of the origin team.

Not settled; each is an open question:

- Whether ontology quality and validation tooling, which in this journey does not pass through Innovation packaging, is a "packaged innovation the Technical Team has recommended" (Open questions, 1).
- What makes an item recommended, and which role decides it (Open questions, 2).
- What shows an adoption (Open questions, 4).
- Whether changes and withdrawals of a recommendation are passed here (Open questions, 5).

## Rules it depends on

- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry).
- No law is stated. Nothing here touches a legal point.

## Used by

- `tech:journey/ontology-quality-tool-release`, "Releasing ontology quality and validation tooling", stage 6, "Recording of the recommendation and adopters". The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/recommendation-register-upkeep` (stage 1), `tech:journey/pipeline-tooling-adoption` (stage 4), `tech:journey/innovation-packaging-and-release` (stage 5), and `tech:journey/innovation-adoption-by-a-team` (stage 5).

## Specification

[`../specifications/innovation-adoption-register.feature`](../specifications/innovation-adoption-register.feature)

## Contract

[`../contracts/innovation-adoption-register.md`](../contracts/innovation-adoption-register.md) (draft). No cross-domain contract is written: no context-map row carries a recommendation or an adoption report from Packaging & dissemination to Reusable frameworks & components, or an adoption from Product engineering back to Packaging & dissemination.

## Personal data

None. What is passed names the recommended item and the *teams* that adopted it (graph description); it names no person.

## Open questions

1. **Is the validation tooling a recommendation the register holds? Settled** (Knowledge Engineering 4): ontology quality tooling is a component in the one register in Reusable frameworks & components. Whether other items not packaged here count as a recommendation stays open (`tech.undecided.what-counts-as-a-recommendation`).
2. **What makes an item recommended.** The graph says "each packaged innovation the Technical Team has recommended". Whether every packaged innovation is recommended once its package and documentation are approved, or a separate decision recommends it, and which role makes that decision, is not recorded.
3. **The hand-over to the register.** The row "reusable components" says "Packaged assets become maintained components"; no row names recommendations or adoption reports (cross-domain contract, open question 2).
4. **What shows an adoption. Settled** (Architecture & Standards 9; Knowledge Engineering 4): adoption counts from the team's own record, with no report asked of the team: each product's shipped-component record, and for ontology quality tooling the team's own dependency record (in this journey, Shared asset dependency tracking). Still open: no context-map row carries either record to this subdomain, and which record governs when a team has both is not said.
5. **Changes and withdrawals.** The graph description covers recommended items and adopters only. Whether a withdrawn or changed recommendation of a packaged innovation is passed here or straight to the register is not recorded.
6. **Settled** (steward survey decision, Experimentation & Innovation 2): the report of adoption back to the originating team is part of this capability, sent as an agreed message on the existing "innovations discovered locally" link. What the report holds beyond the item and the adopting teams, and when it is sent, are not recorded.
7. **Role question, parked:** who holds the Innovation disseminator role belongs in the Management domain map's open questions.
