---
id: tech:catalog/capability/licence-clearance-record-keeping
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/licence-clearance-record-keeping]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Component sourcing (build or buy); Decisions from review, "Who records the third-party and open-source components products ship?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (External parties, "Technology vendors & open-source communities | Component sourcing (build or buy) | components, licences"; Business Support rows)
  - ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component; Recommending an agent framework or automation tool; Reviewing a recommendation after an outside change; Scouting a new technology into an experiment; Packaging and releasing a validated innovation)
  - ontologies/business-support/domain-models/journey-map.md (Licence clearance of a third-party or open-source component)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; basis "proposal"; none agreed)
  - tech:catalog/capability/vendor-and-licence-assessment
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
---

# Licence clearance record keeping

Keeps the record of the licence assessment behind each component the Technical Team recommends, so the basis for the recommendation can be shown later. It keeps a record; it assesses nothing, gives no legal opinion on a licence and records nothing about what a product ships.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Component sourcing (build or buy)**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Business Support's **Intellectual property support** ("the open-source licence advice the record cites"). No context-map row runs between Component sourcing and Intellectual property support (Open questions 4).
- Business Support's **Records management & retention** ("setting of the retention and legal-hold rules the record follows"). No context-map row carries those rules to the Technical Team (Open questions 4; the retention policy's own open question 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Sourcing analyst (`tech:role/sourcing-analyst`).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Link from each register entry to its licence record".
- **Named in journey stages beside it:** IP recorder (`bss:role/ip-recorder`), in `tech:journey/build-or-buy-decision`, stage 5, and as the only role of `bss:journey/open-source-licence-clearance`, stage 3.

## How it is done

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Storing each approved assessment against its component is record keeping a system can do when the assessment is approved."

## Starts when

- A vendor and licence assessment has been approved by the Sourcing analyst for a component (graph mode reason; [Vendor and licence assessment](vendor-and-licence-assessment.md)).
- In `tech:journey/build-or-buy-decision`, stage 5, "Recording of the licence basis", after the build-or-buy outcome and any purchase or contract (stages 3 and 4).
- A recommendation is reviewed after a licence change, an end of support or an advisory, and the licence record is updated (`tech:journey/recommended-component-watch`, stage 4, "Update of the register and licence record"). How an earlier record is treated is open (Open questions 3).

## Ends when

The licence record holds the approved assessment against its component, citing the licence advice it rests on where advice was given; or the basis behind a recommended component has been shown to whoever asked.

## Exceptions

Settled by the graph (candidate), a recorded decision or a catalog rule:

- **Only an approved assessment is kept.** A drafted assessment the Sourcing analyst has not approved is not an assessment (Vendor and licence assessment, guarantee 2) and is not kept here (graph mode reason: "each approved assessment").
- **The record gives no legal opinion.** It cites the licence advice Business Support gave, where advice was given (graph); the advice itself is Business Support's ([Open-source licence advice](../../../business-support/knowledge-catalog/capabilities/open-source-licence-advice.md)), and the assessment states technical fit only (Vendor and licence assessment, guarantee 4).
- **Not the record of what a product ships.** Each Product Team records the third-party and open-source components its own product ships, using tooling the Technical Team provides (Technical domain map, Decisions from review; [policy](../policies/one-register-of-recommendations-and-adoptions.md), point 3).
- **Retention and legal hold.** The record is one the Technical Team keeps itself; Records management & retention sets the rules and the holder carries them out, including suspending disposal under a legal hold ([policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), points 1 and 2).

Not settled; each is an open question:

- Whether this record and Business Support's licence clearance record are one record or two (Open questions 1).
- Which components it covers: only recommended ones, or also those checked for a trial or a packaged innovation (Open questions 2).
- What happens to an earlier record when the assessment is redone (Open questions 3).
- How long a record is kept (Open questions 5).

## Rules it depends on

- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 3: the record is not a product's record of what it ships.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support, draft), points 1 and 2. It sets no period.
- No law is stated here. Whether any law requires evidence of the licence basis of a component to be kept, or for how long, has no source in the RAG (US federal and the states involved, not listed; Canada federal and provincial). See the notes' evidence needed.

## Used by

- `tech:journey/build-or-buy-decision`, "Deciding to build or buy a technical component", stage 5, Recording of the licence basis. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/agent-framework-recommendation` (stage 5), `tech:journey/recommended-component-watch` (stage 4), `tech:journey/technology-scouting-to-experiment` (stage 3), `tech:journey/innovation-packaging-and-release` (stage 2) and `bss:journey/open-source-licence-clearance` (stage 3).

## Specification

[`../specifications/licence-clearance-record-keeping.feature`](../specifications/licence-clearance-record-keeping.feature)

## Contract

[`../contracts/licence-clearance-record-keeping.md`](../contracts/licence-clearance-record-keeping.md) (draft). No cross-domain contract: no context-map row carries licence advice into the record, the record out to another team, or the retention rules to it.

## Personal data

None is needed. Vendors, components and licences are facts about organizations and software. Where a vendor is a sole trader, or a maintainer or contact person is named in an assessment, that is personal data held in Component sourcing; never in this repository.

## Open questions

1. **One record or two.** "Both teams have a licence-clearance record capability; whether they are one record or two is not stated" (gap, `tech:journey/build-or-buy-decision`, stage 5); "which record is authoritative is not decided" (gap, `bss:journey/open-source-licence-clearance`, stage 3). If they are one, stage 5 of this journey has one capability, not two.
2. **Which components.** The graph description says "each component the Technical Team recommends". `tech:journey/technology-scouting-to-experiment` (stage 3, a licence check for a trial) and `tech:journey/innovation-packaging-and-release` (stage 2, before anything is recommended) also use it. Whether a record is kept for a component that is not, or not yet, recommended is not recorded.
3. **A redone assessment.** When a licence changes and the assessment is redone (`tech:journey/recommended-component-watch`), whether the earlier record is kept beside the new one or replaced is not recorded. Nothing is overwritten by assumption.
4. **Links the graph has and the context maps do not:** licence advice from Intellectual property support into the record; the retention and legal-hold rules from Records management & retention. Between domains only agreed messages cross.
5. **Retention.** No period is set for the record (the retention policy's own open question 1), and how the team learns of a legal hold is not recorded.
6. **Link to the register.** The Component maintainer links each register entry to its licence record (graph, contributing role). Whether a recommendation may be entered in the register before its licence record exists is not recorded.
7. **Role question, parked:** who holds the Sourcing analyst role is a role question for the Management domain map's open questions.
