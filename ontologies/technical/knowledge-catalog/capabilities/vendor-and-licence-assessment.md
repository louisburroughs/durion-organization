---
id: tech:catalog/capability/vendor-and-licence-assessment
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/vendor-and-licence-assessment]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Component sourcing (build or buy); scope decision "Security, identity & compliance"; Decisions from review, "Who records the third-party and open-source components products ship?")
  - ontologies/technical/domain-models/context-map.md (External parties, "Technology vendors & open-source communities"; design principle on anti-corruption layers)
  - ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component; Sourcing and integrating the standard billing service; Reselecting the vendor for a shared component)
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, role and journeys; basis "proposal")
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)
---

# Vendor and licence assessment

Assesses technology vendors, open-source components and their licences for technical fit before a component is sourced. It reports technical fit; it gives no legal opinion on a licence, checks no vendor's security, screens nobody, weighs no supplier risk and selects nothing.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Component sourcing (build or buy)**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

- **External party:** Technology vendors & open-source communities (Technical context map, External parties: "Technology vendors & open-source communities | Component sourcing (build or buy) | components, licences | Two-way"), always through an anti-corruption layer: "A vendor's product model or a specification's own vocabulary is translated into Durion's reusable assets and standards at the edge."
- The graph relates the capability to Business Support's **Contract support** ("support for the contracts") and **Vendor management** ("vendor-management advice"). No context-map row runs between Component sourcing and either (Open questions 3).

## Roles

- **Accountable:** Sourcing analyst (`tech:role/sourcing-analyst`), who approves each assessment and refers legal doubts on (graph mode reason).
- **Contributing:** none in the graph.
- **Named in journey stages beside it, not on the capability:** Sourcing advisor (`bss:role/sourcing-advisor`), IP recorder (`bss:role/ip-recorder`) and Vendor security liaison (`bss:role/vendor-security-liaison`), in `tech:journey/build-or-buy-decision`, stage 2; Reference architect (`tech:role/reference-architect`), in `mgmt:journey/shared-vendor-contracting`, stage 1.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can read licences and vendor material and report technical fit; a role approves each assessment and refers legal doubts on."

## Starts when

- A component may be sourced and a vendor, an open-source component or a licence is to be looked at first (graph description, "before a component is sourced"; `tech:journey/build-or-buy-decision`, stage 2).
- A vendor every product will depend on is being chosen or replaced (`mgmt:journey/shared-vendor-contracting`, stage 1; `tech:journey/billing-service-sourcing-and-integration`, stage 2; `tech:journey/shared-vendor-reselection`, stage 2).
- Other journeys use it where a tool, framework, model integration or packaged innovation rests on a vendor or an open-source component: `tech:journey/technology-scouting-to-experiment` (stage 3), `tech:journey/agent-framework-recommendation` (stage 2), `tech:journey/model-integration-provision` (stage 1), `tech:journey/generator-language-validation` (stage 3), `tech:journey/innovation-packaging-and-release` (stage 2), `bss:journey/open-source-licence-clearance` (stage 2), `bss:journey/purchase-advice` (stage 3), `pt:journey/product-purchase-to-payment` (stage 2). A Product Team or Business Support reaches it by service request (Business Support steward-survey decisions, Procurement Advisory 4).

## Ends when

The Sourcing analyst has approved the assessment, which then stands as the **vendor and licence assessment** for that vendor or component and that need; or has declined the draft, which then does not stand. A legal doubt about a licence has been referred on.

## Exceptions

Settled by the graph (candidate) or a recorded decision:

- **A drafted assessment is not an assessment.** It stands only once the Sourcing analyst has approved it (graph mode and reason).
- **Technical fit only.** Legal doubts are referred on, not decided here (graph mode reason). Security sits with Business Support: "Moved to the Business Support Team (Data Management & Security). The Technical Team applies its policies in standards and tooling" (Technical domain map, scope decision "Security, identity & compliance"). In `mgmt:journey/shared-vendor-contracting`, sanctions and export screening, vendor security requirements and supplier risk are other capabilities, in stage 2.
- **Assessing selects and buys nothing.** For a vendor every product depends on, selection is Shared vendor selection's and the contract is held in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)).
- **The components a product ships are recorded by its Product Team**, with tooling the Technical Team provides (Technical domain map, Decisions from review). An assessment here is not that record.
- **Teams reach it by service request.** A Product Team or Business Support asks for an assessment by service request (Procurement Advisory 4).
- **Two licence records.** Business Support's licence clearance record (Legal) and the Technical Team's component licence record are two records with different purposes, each authoritative for its own and linked by component (Procurement Advisory 6). An assessment here is neither.

Not settled; each is an open question:

- Where a legal doubt about a licence is referred, and on which link (Open questions 1).
- What "technical fit" is assessed against (Open questions 2).
- How long an assessment stands, and when it is redone (Open questions 4).

## Rules it depends on

- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule; Technical context map, Business Support, "Technical standards | security policies; ... | Two-way"). That row ends in Technical standards, not in Component sourcing.
- No law is stated here. What a licence obliges, and whether export controls or sanctions bear on a vendor or a component, are legal points with no source in the Technical RAG for this capability (see the notes' evidence needed). US law would apply first (federal; the states involved are not listed), then Canada where it differs.

## Used by

- `mgmt:journey/shared-vendor-contracting`, "Contracting a vendor every product depends on", stage 1, Selection of the vendor. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/build-or-buy-decision` (stage 2), `tech:journey/billing-service-sourcing-and-integration` (stage 2), `tech:journey/shared-vendor-reselection` (stage 2), `tech:journey/technology-scouting-to-experiment` (stage 3), `tech:journey/agent-framework-recommendation` (stage 2), `tech:journey/model-integration-provision` (stage 1), `tech:journey/generator-language-validation` (stage 3), `tech:journey/innovation-packaging-and-release` (stage 2), `tech:journey/domain-agent-tooling-release` (stage 5), `tech:journey/off-boarding-automation-release` (stage 6), `bss:journey/open-source-licence-clearance` (stage 2), `bss:journey/purchase-advice` (stage 3) and `pt:journey/product-purchase-to-payment` (stage 2).

## Specification

[`../specifications/vendor-and-licence-assessment.feature`](../specifications/vendor-and-licence-assessment.feature)

## Contract

[`../contracts/vendor-and-licence-assessment.md`](../contracts/vendor-and-licence-assessment.md) (draft). No cross-domain contract: the row with the Product Teams carries the assessment; no row carries a referred doubt to another team's domain.

## Personal data

None is needed. A vendor is an organization; an open-source component and its licence are not personal data. Where a vendor is a sole trader, a maintainer of an open-source component is named, or a contact person at a vendor is named, that is personal data held where the work sits, in Component sourcing; never in this repository.

## Open questions

1. **Where a legal doubt is referred.** The graph says only that the role "refers legal doubts on". `tech:journey/build-or-buy-decision`, stage 2, uses Business Support's Open-source licence advice beside this capability, and the graph relates the capability to Contract support; the row from Business Support brings licence advice in, but no row carries a referral out from Component sourcing. Until a row exists, the referral is promised only as "referred on".
2. **What technical fit is assessed against.** No criteria are recorded; the stated need and the reference architectures are the only anchors in the sources.
3. **Links the graph has and the context maps do not:** Component sourcing to Contract support ("support for the contracts") and to Vendor management ("vendor-management advice"), both Business Support.
4. **How long an assessment stands.** Recommended component watch (same subdomain) watches for licence changes and end of support; whether a change there makes an assessment fall is not recorded.
5. **Two licence records.** Settled: two records, each authoritative for its own and linked by component (Procurement Advisory 6). Where an approved assessment is kept is still not stated.
6. **What other teams ask of it.** Settled in part: teams reach it by service request (Procurement Advisory 4). The two-way row with the Product Teams carries the request and the assessment; no row carries them with Business Support.
7. **Order against the security check.** `tech:journey/build-or-buy-decision` and `tech:journey/billing-service-sourcing-and-integration` use Vendor security requirements in the same stage as this assessment; `mgmt:journey/shared-vendor-contracting` uses it one stage later. Which holds is not recorded.
8. **Role question, parked:** who holds the Sourcing analyst role is a role question for the Management domain map's open questions.
