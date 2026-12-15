---
id: tech:catalog/capability/licence-clearance-record-keeping
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/licence-clearance-record-keeping]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Component sourcing (build or buy); Decisions from review, "Who records the third-party and open-source components products ship?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (External parties, "Technology vendors & open-source communities | Component sourcing (build or buy) | components, licences"; Business Support rows)
  - ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component; Recommending an agent framework or automation tool; Reviewing a recommendation after an outside change; Scouting a new technology into an experiment; Packaging and releasing a validated innovation)
  - ontologies/business-support/domain-models/journey-map.md (Licence clearance of a third-party or open-source component)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys; basis "proposal")
  - tech:catalog/capability/vendor-and-licence-assessment
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-045)
---

# Licence clearance record keeping

Keeps the record of the licence assessment and sourcing decision behind each component the Technical Team recommends, pointing to Business Support's licence clearance record for the licence advice, so the basis for the recommendation can be shown later. It keeps a record; it assesses nothing, gives no legal opinion on a licence and records nothing about what a product ships.

It was decided that there are two records (steward survey, Architecture & Standards 7): Business Support's licence clearance record holds the licence advice and is authoritative on the licence; this record holds the sourcing decision and points to Business Support's record. The two have different purposes, each is authoritative for its own, and they are linked by component (Business Support steward-survey decisions, Procurement Advisory 6): this record is the Technical Team's component licence record.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Component sourcing (build or buy)**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Business Support's **Intellectual property support** ("the open-source licence advice the record cites"). The advice is recorded in Business Support's licence clearance record when it arrives, and this record points to it (decided). The row "Licence advice, and a pointer to the licence clearance record" carries the advice into Component sourcing.
- Business Support's **Records management & retention** ("setting of the retention and legal-hold rules the record follows"). No context-map row carries those rules to the Technical Team (Open questions 4; the retention policy's own open question 2).

## Roles

- **Accountable:** Sourcing analyst (`tech:role/sourcing-analyst`).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Link from each register entry to its licence record".
- **Named in journey stages beside it:** IP recorder (`bss:role/ip-recorder`), in `tech:journey/build-or-buy-decision`, stage 5, and as the only role of `bss:journey/open-source-licence-clearance`, stage 3.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Storing each approved assessment against its component is record keeping a system can do when the assessment is approved."

## Starts when

- A vendor and licence assessment has been approved by the Sourcing analyst for a component (graph mode reason; [Vendor and licence assessment](vendor-and-licence-assessment.md)).
- In `tech:journey/build-or-buy-decision`, stage 5, "Recording of the licence basis", after the build-or-buy outcome and any purchase or contract (stages 3 and 4).
- A recommendation is reviewed after a licence change, an end of support or an advisory, and the licence record is updated (`tech:journey/recommended-component-watch`, stage 4, "Update of the register and licence record"). How an earlier record is treated is open (Open questions 3).

## Ends when

The licence record holds the approved assessment and the sourcing decision against its component, pointing to Business Support's licence clearance record where advice was given; or the basis behind a recommended component has been shown to whoever asked. A licence record is a condition of Component intake (steward survey, Architecture & Standards 8).

## Exceptions

Settled by the graph (candidate), a recorded decision or a catalog rule:

- **Only an approved assessment is kept.** A drafted assessment the Sourcing analyst has not approved is not an assessment (Vendor and licence assessment, guarantee 2) and is not kept here (graph mode reason: "each approved assessment").
- **The record gives no legal opinion.** It points to Business Support's licence clearance record, where advice was given (graph; steward survey, Architecture & Standards 7); the advice itself is Business Support's ([Open-source licence advice](../../../business-support/knowledge-catalog/capabilities/open-source-licence-advice.md)), and the assessment states technical fit only (Vendor and licence assessment, guarantee 4).
- **Two records; Business Support's is authoritative on the licence.** Where the two seem to differ on a licence, Business Support's licence clearance record governs; this record holds the sourcing decision (steward survey, Architecture & Standards 7).
- **No intake without a licence record.** Component intake requires a licence record for the component (steward survey, Architecture & Standards 8).
- **A packaged innovation entering the maintained set needs a record here, like any other component** (tech-045, 9 December 2026): the licences of the third-party material in it and the licence it is released under. The licence obligation is not made to depend on advice: the record is needed whether or not Business Support has given advice.
- **Not the record of what a product ships.** Each Product Team records the third-party and open-source components its own product ships, using tooling the Technical Team provides (Technical domain map, Decisions from review; [policy](../policies/one-register-of-recommendations-and-adoptions.md), point 3).
- **Retention and legal hold.** The record is one the Technical Team keeps itself; Records management & retention sets the rules and the holder carries them out, including suspending disposal under a legal hold ([policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), points 1 and 2).

Not settled; each is an open question:

- Which components it covers beyond recommended ones and packaged innovations entering the maintained set: those checked for a trial (Open questions 2).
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

[`../contracts/licence-clearance-record-keeping.md`](../contracts/licence-clearance-record-keeping.md) (draft). No cross-domain contract: no context-map row carries the record out to another team or the retention rules to it.

## Personal data

None is needed. Vendors, components and licences are facts about organizations and software. Where a vendor is a sole trader, or a maintainer or contact person is named in an assessment, that is personal data held in Component sourcing; never in this repository.

## Open questions

1. **One record or two.** Decided (steward survey, Architecture & Standards 7): two records; Business Support's holds the advice and is authoritative on the licence; this one holds the sourcing decision and points to it; advice is recorded on receipt and is an input to build-or-buy. Stage 5 of `tech:journey/build-or-buy-decision` keeps this capability; Business Support's recording moves to when the advice arrives (graph change listed in the survey knock-on notes; needs agreement from `bss-legal`).
2. **Which components.** The graph description says "each component the Technical Team recommends". `tech:journey/technology-scouting-to-experiment` (stage 3, a licence check for a trial) and `tech:journey/innovation-packaging-and-release` (stage 2, before anything is recommended) also use it. Decided (tech-045, 9 December 2026): a packaged innovation entering the maintained set needs a record here, like any other component. Whether a record is kept for a component that is not, or not yet, recommended and not entering the maintained set (a trial) is not recorded.
3. **A redone assessment.** When a licence changes and the assessment is redone (`tech:journey/recommended-component-watch`), whether the earlier record is kept beside the new one or replaced is not recorded. Nothing is overwritten by assumption.
4. **Links the graph has and the context maps do not:** the retention and legal-hold rules from Records management & retention. Between domains only agreed messages cross.
5. **Retention.** No period is set for the record (the retention policy's own open question 1), and how the team learns of a legal hold is not recorded.
6. **Link to the register.** The Component maintainer links each register entry to its licence record (graph, contributing role). A component is not taken into the maintained set without a licence record (decided; steward survey, Architecture & Standards 8); whether a recommendation may be entered in the register before its licence record exists is still not recorded.
7. **Role question, parked:** who holds the Sourcing analyst role is a role question for the Management domain map's open questions.
