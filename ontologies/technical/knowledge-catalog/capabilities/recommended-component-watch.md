---
id: tech:catalog/capability/recommended-component-watch
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/recommended-component-watch]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Component sourcing (build or buy); Reusable frameworks & components; scope decision "Production operations"; Decisions from review, "Who records the third-party and open-source components products ship?", "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?", "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (subdomain link Component sourcing to Reusable frameworks & components; External parties, "Technology vendors & open-source communities"; Management Team, "Selection of vendors every product depends on")
  - ontologies/technical/domain-models/journey-map.md (Reselecting the vendor for a shared component; Reviewing a recommendation after an outside change)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; basis "proposal"; none agreed)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/shared-vendor-selection
  - mgmt:catalog/capability/supplier-risk-and-exit-planning
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
---

# Recommended component watch

Watches the components the Technical Team has recommended for vulnerabilities, licence changes and end of support, and, it was decided, for vendor failure and unmet requirements as well (steward survey, Architecture & Standards 13); its finding triggers Build-or-buy evaluation, where any changed recommendation is approved. It watches and triggers the review; it changes no recommendation itself, changes nothing in any product, requires nothing of any team, selects no replacement vendor and decides no exit.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Component sourcing (build or buy)**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Reusable frameworks & components**, in the same domain ("warning of adopters through the register and advisories"). Inside one domain subdomains may share a model (context-map design rule; shared kernel "Pattern, decision, standard, component"). The register that shows which teams adopted a recommended item is kept there ([one register](../policies/one-register-of-recommendations-and-adoptions.md)); its contract takes "a change to a recommendation" from Component sourcing ([register contract](../contracts/recommendation-and-adoption-register.md), Inputs).
- Business Support's **Security operations & incident response** ("source of vulnerability and threat advisories"). No context-map row carries advisories from there to Component sourcing (Open questions 4).
- Business Support's **Intellectual property support** ("advice on changed licence terms"). No context-map row runs between it and Component sourcing (Open questions 4).
- The Management Team's **Procurement**, through Supplier risk and exit planning, which feeds its findings into the watch (steward survey, Architecture & Standards 13; needs agreement from `mgmt-shared-operations`). No context-map row carries them yet (Open questions 4).

The outside side is the external party **Technology vendors & open-source communities** (Technical context map, External parties: "Technology vendors & open-source communities | Component sourcing (build or buy) | components, licences | Two-way"), reached through an anti-corruption layer.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Sourcing analyst (`tech:role/sourcing-analyst`).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Warning of adopters through the register and advisories".
- **Beside it in the journey this entry is written for** (`tech:journey/shared-vendor-reselection`, stage 1): Corporate buyer (`mgmt:role/corporate-buyer`, Management Team), through Supplier risk and exit planning.

## How it is done

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** and **AI-led and human-approved** as secondary modes; provider **in-house**. Reason given there: "Scanning feeds for vulnerabilities, licence changes and end of support needs nobody per case; a role approves any changed recommendation." It was decided that the approval sits in Build-or-buy evaluation (steward survey, Architecture & Standards 13), so the AI-led and human-approved secondary mode no longer applies here (graph change listed in the survey knock-on notes). Which feeds and what counts as a change worth a review are not recorded (Open questions 2).

## Starts when

- An outside change affects a recommended component: "A vendor or open-source project changes a licence, ends support, or an advisory affects a recommended component" (`tech:journey/recommended-component-watch`, trigger; stage 1, "Detection of the outside change").
- In `tech:journey/shared-vendor-reselection`, stage 1, "Recognition that the vendor must be replaced": the component is one whose vendor every product depends on, and the journey's trigger is that its vendor "fails, ends the service, changes terms, or no longer meets requirements". The watch covers all of these (steward survey, Architecture & Standards 13).
- Supplier risk and exit planning (Procurement) passes a finding about a vendor into the watch (same decision).

## Ends when

The outside change is recorded and its finding has triggered Build-or-buy evaluation, with the watch's proposal to confirm, change or withdraw the recommendation. Build-or-buy evaluation approves any changed recommendation (steward survey, Architecture & Standards 13); the journey `tech:journey/recommended-component-watch` goes on to an update of the register and the licence record (stage 4) and a notice to adopting teams through Component advisory and withdrawal (stage 5); those are other capabilities' work.

## Exceptions

Settled by a recorded decision, a domain map, a catalog rule or the graph (candidate):

- **The watch changes nothing in a product.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, scope decision "Production operations").
- **A recommendation binds no team.** Only standards approved in Standards bind teams (Technical domain map; [register contract](../contracts/recommendation-and-adoption-register.md), guarantee 7). Acting on a finding is the adopting team's own choice.
- **What a product ships is watched by its own team.** Each Product Team records the components its product ships, with tooling the Technical Team provides (Technical domain map, Decisions from review); Dependency watch tooling (`tech:capability/dependency-watch-tooling`) is that tooling. The watch here covers what the Technical Team recommended, as shown in the one register.
- **A changed recommendation is not changed by the watch alone.** A role approves any changed recommendation (graph mode reason; candidate).
- **The watch selects no replacement vendor and decides no exit.** For a vendor every product depends on, a replacement is selected in Shared vendor selection and the contract is held in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)); who decides that a vendor must be replaced is not set (gap, `mgmt:journey/supplier-exit`, stage 4).
- **Supplier risk is not assessed here.** It sits in Procurement, in [Supplier risk and exit planning](../../../management/knowledge-catalog/capabilities/supplier-risk-and-exit-planning.md) (Management Team, draft).
- **No legal opinion on a licence.** Advice on changed licence terms is Business Support's (graph edge to Intellectual property support; `tech:journey/recommended-component-watch`, stage 2, Open-source licence advice).

Not settled; each is an open question:

- What counts as a recommended component (Open questions 1).
- The limits of unattended watching (Open questions 2).
- Which role approves a changed recommendation (Open questions 3).
- The outside sources cannot be read (Open questions 6).
- A missed or false finding found at the review afterwards (Open questions 7).

## Rules it depends on

- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): what the watch watches is what that register shows as recommended.
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- Technical domain map, scope decision "Production operations" ("None") and the purpose rule "Demonstrate, don't police": recorded; no team-wide catalog entry.
- No law is stated. Whether any law requires a watch of software components for vulnerabilities, or notice of one, has no source in the RAG (see the notes' evidence needed).

No rule is recorded on which sources are watched, how soon a finding is reviewed, or what a review must hold.

## Used by

- `tech:journey/shared-vendor-reselection`, "Reselecting the vendor for a shared component", stage 1, Recognition that the vendor must be replaced. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/recommended-component-watch` (stages 1 and 3), `tech:journey/agent-tooling-retirement` (stage 1), `tech:journey/migration-method-development` (stage 1), `mgmt:journey/mandatory-cross-team-change` (stage 1), `bss:journey/vulnerability-remediation` (stage 1) and `pt:journey/component-and-dependency-upkeep` (stage 2).

## Specification

[`../specifications/recommended-component-watch.feature`](../specifications/recommended-component-watch.feature)

## Contract

[`../contracts/recommended-component-watch.md`](../contracts/recommended-component-watch.md) (draft). No cross-domain contract: no context-map row carries a finding of the watch to another team's domain, or an advisory or licence advice into Component sourcing.

## Personal data

None is needed. A finding names a component, its vendor or project, and what changed. Where a vendor is a sole trader or a maintainer of an open-source project is named, that is personal data held where the work sits, in Component sourcing; never in this repository.

## Open questions

1. **What counts as a recommended component.** What counts as a recommendation is not decided (register contract, `tech.undecided.what-counts-as-a-recommendation`). In this journey it decides whether the vendor's service behind a shared component, such as the standard billing service, is watched here.
2. **The limits.** "Needs nobody per case" (mode reason); no limit is recorded: which feeds and advisories are read, what counts as a change worth a review, when a person is asked first.
3. **Who approves a changed recommendation, and in which capability.** The mode reason says "a role approves"; the owner is the Sourcing analyst (candidate). `tech:journey/recommended-component-watch`, stage 3, reviews the recommendation here and in Build-or-buy evaluation; whether the approval is this capability's or that one's is not recorded. Until it is, the watch only proposes a change.
4. **Links the graph has and the context maps do not:** vulnerability and threat advisories from Business Support's Security operations & incident response into Component sourcing; advice on changed licence terms from Business Support's Intellectual property support; and a finding that a shared vendor must be replaced from Component sourcing to Procurement (the only row there carries the selection, into the Management Team; the Management side's own open question 6 on Supplier risk and exit planning is the reverse direction).
5. **Vendor failure.** The journey's trigger includes a vendor that "fails" or "no longer meets requirements"; the capability's description names only vulnerabilities, licence changes and end of support. Whether the watch covers the rest, or only Supplier risk and exit planning does, is not recorded.
6. **Outside sources cannot be read.** Through whom the vendors' and projects' notices are received, and what follows when they cannot be read, is not recorded.
7. **The review afterwards.** What the review of the watch's unattended work covers, and what follows a missed or false finding, is not recorded.
8. **How soon.** No period is recorded for putting a finding up for review or for telling adopters.
9. **Role question, parked:** who holds the Sourcing analyst role is a role question for the Management domain map's open questions.
