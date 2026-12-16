---
id: tech:catalog/contract/recommended-component-watch
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/recommended-component-watch
graph_nodes: [tech:capability/recommended-component-watch]
sources:
  - tech:catalog/capability/recommended-component-watch
  - tech:catalog/specification/recommended-component-watch
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/shared-vendor-selection
  - mgmt:catalog/contract/supplier-risk-and-exit-planning
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
---

# Recommended component watch: capability contract

Promises the Technical Team, and the teams that adopted what it recommended, that an outside change to a recommended component (a vulnerability advisory, a licence change, an end of support, a vendor failure or an unmet requirement) is recorded and triggers a review of the recommendation in Build-or-buy evaluation; and promises that the watch changes nothing in any product, requires nothing of any team, changes no recommendation on its own, and selects, contracts or exits no vendor. Written for `tech:journey/shared-vendor-reselection`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recommended components | Which components the Technical Team has recommended, and the teams recorded as adopting each | Reusable frameworks & components (the one register; register contract, Outputs) | no | always |
| An outside change | That a vulnerability advisory, a licence change, an end of support, a vendor failure or an unmet requirement affects a component (`tech:journey/recommended-component-watch`, trigger; steward survey, Architecture & Standards 13) | External party: Technology vendors & open-source communities, through an anti-corruption layer. *Proposed:* Open: advisories from Business Support's Security operations & incident response (graph edge; no context-map row; entry, open question 4) | no | always |
| A supplier-risk finding | A finding about a vendor from Supplier risk and exit planning (steward survey, Architecture & Standards 13) | Procurement, Management Team (`mgmt:capability/supplier-risk-and-exit-planning`). On the row "Supplier-risk findings for the watch" (Technical context map, Other teams; Management context map, "Supplier-risk findings, for the watch in Component sourcing"); no cross-domain contract is written yet | no | when Procurement has one |
| *Proposed.* The limits of unattended watching | Which sources are read; what counts as a change worth a review | Open (entry, open question 2) | no | Open |
| *Proposed.* Advice on changed licence terms | Business Support's advice where a licence changed | Open: Business Support's Intellectual property support (graph edge; no context-map row; entry, open question 4) | no | when a licence changed |
| The approval of a changed recommendation | That confirming, changing or withdrawing the recommendation is approved | Build-or-buy evaluation, same subdomain (Sourcing analyst; steward survey, Architecture & Standards 13) | no | when a change is proposed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The record of outside changes | Which component was affected, by what kind of change, from which source, and when it was recorded | Component sourcing (build or buy); Sourcing analyst | no |
| A recommendation put up for review | That a recommendation is to be reviewed because of a recorded outside change, with the watch's proposal (confirm, change or withdraw); it triggers Build-or-buy evaluation | Build-or-buy evaluation, same subdomain; Sourcing analyst (`tech:role/sourcing-analyst`) | no |
| A change to a recommendation | That a recommendation is confirmed, changed or withdrawn, and why, once approved | Reusable frameworks & components (register contract, Inputs, "A change to a recommendation"); Component maintainer, for warning adopters | no |
| A finding about a shared component's vendor | That the vendor of a component every product depends on fails, ends support, changes terms or no longer meets requirements | Build-or-buy evaluation, which approves any changed recommendation before Shared vendor selection (same subdomain). *Proposed:* Open: Procurement (no context-map row; entry, open question 4) | no |

## Preconditions

1. The component is shown in the one register as recommended by the Technical Team (specification, first scenario, Given; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`). Open: what counts as a recommendation (entry, open question 1).
2. An outside change of a kind the watch covers (vulnerability advisory, licence change, end of support, vendor failure, unmet requirement) is detected, or Supplier risk and exit planning has passed a finding (first and second scenarios; graph description; steward survey, Architecture & Standards 13).
3. To pass on a change to a recommendation: Build-or-buy evaluation has approved it ("A changed recommendation does not stand on the watch alone"; steward survey, Architecture & Standards 13).

## Guarantees

1. *Proposed.* A detected outside change to a recommended component is recorded in Component sourcing without waiting for a person, and the Sourcing analyst reviews afterwards what was recorded ("An outside change to a recommended component is recorded and triggers Build-or-buy evaluation"; graph mode).
2. The finding triggers Build-or-buy evaluation to review the recommendation it affects (same scenario; steward survey, Architecture & Standards 13).
3. A recommendation is never confirmed, changed or withdrawn by the watch: until Build-or-buy evaluation approves, it stands in the register as it was and no change is passed on for the adopting teams ("A changed recommendation does not stand on the watch alone"; steward survey, Architecture & Standards 13).
4. For a component whose vendor every product depends on, the finding triggers Build-or-buy evaluation; the watch selects no replacement vendor, ends no contract and decides no exit ("A finding about a shared component's vendor triggers a review and selects nothing"; `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`).
5. The watch changes nothing in any product and requires nothing of any team; the components a product ships stay recorded and watched by its own team with the tooling the Technical Team provides ("Watching a recommendation changes nothing in a product and requires nothing of a team"; Technical domain map, scope decision "Production operations" and Decisions from review).
6. *Proposed.* Nothing is recorded or proposed on an assumed outside change: when the sources cannot be read, the watch says so and records nothing in their place (entry, Exceptions; no scenario states it).
7. A finding passed from Supplier risk and exit planning is recorded as an outside change and triggers Build-or-buy evaluation ("A finding from Supplier risk and exit planning is taken into the watch"; steward survey, Architecture & Standards 13).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be recorded or reviewed for a component the register does not show | `tech.not-found.recommendation-not-in-register` (existing) | Nothing is recorded or put up for review (precondition 1) | Has the recommendation entered first, if the Technical Team recommends the component |
| *Proposed.* It is needed whether something is a recommended component the watch covers | `tech.undecided.what-counts-as-a-recommendation` (existing) | Nothing is watched or recorded on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A finding or a review is asked for and none has been recorded for the component | `tech.not-found.no-outside-change-recorded` | Nothing is returned in its place | Waits for the watch, or reports the change so it can be recorded |
| *Proposed.* The outside sources cannot be read | `tech.provider-unavailable.outside-change-sources-not-readable` | Nothing is recorded on an assumption (guarantee 6) | Tries again later; Open: who is told (entry, open question 6) |
| *Proposed.* The watch is to run and it is needed which sources it reads or what counts as a change worth a review | `tech.undecided.component-watch-limits-not-set` | Nothing is put up for review on an assumed limit | Stops and raises the open question (entry, open question 2) |
| A change to a recommendation is to be passed on and Build-or-buy evaluation has not approved it | `tech.not-ready.recommendation-change-not-approved` | The recommendation stands as it was (guarantee 3) | Takes the proposal to Build-or-buy evaluation |
| The finding is to be taken as the decision that a shared vendor must be replaced | `tech.not-ready.recommendation-change-not-approved` | Nothing is selected or exited (guarantee 4) | Build-or-buy evaluation approves any changed recommendation first (steward survey, Architecture & Standards 13) |
| The watch is asked to select a vendor, end a contract, assess supplier risk or run a change | `tech.declined.selection-holds-no-contract-and-runs-no-change` (existing) | Nothing of it is done here (guarantee 4) | Shared vendor selection for a replacement; Procurement for the contract and supplier risk; Shared services management for a mandatory change |
| The watch is asked to change, patch or upgrade a component in a product | `tech.declined.components-are-provided-not-run` (existing) | Nothing is changed in any product (guarantee 5) | The adopting team acts in its own product |
| The watch is asked to require a team to act on a finding | `tech.declined.recommendation-is-not-a-requirement` (existing) | Nothing is required of any team (guarantee 5) | A requirement on every team comes only from a standard approved in Standards |
| The watch is asked to watch, or answer for, what a product ships | `tech.declined.register-is-not-the-shipped-component-record` (existing) | Nothing is watched for the product here (guarantee 5) | The Product Team's own record, with dependency watch tooling |
| *Proposed.* A finding is to be passed to another team's domain (Procurement) or an advisory or licence advice taken from Business Support | `tech.undecided.component-watch-handover-not-agreed` | Nothing is passed or taken on an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A finding is found missed or false at the review afterwards | `tech.undecided.component-watch-finding-found-wrong-at-review` | The record stays as it was; nothing is corrected on an assumption | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): precondition 1; the declined error on what a product ships (guarantee 5).
- [tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md): guarantee 4 and its declined error.
- Technical domain map, scope decision "Production operations" and purpose rule "Demonstrate, don't police": guarantee 5. Domain-map statements, not yet catalog rules.

## Related capabilities

Edges to other capabilities of `tech:journey/shared-vendor-reselection`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Supplier risk and exit planning (`mgmt:capability/supplier-risk-and-exit-planning`) | precedes | Recommended component watch | Supplier risk and exit planning feeds its findings into the watch (steward survey, Architecture & Standards 13). Not `requires`: the watch also runs on outside changes alone. Replaces the earlier `parallel_with` |
| Recommended component watch | triggers | Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | The watch's finding triggers it, and it approves a changed recommendation (steward survey, Architecture & Standards 13). Stage 1 of this journey would use Build-or-buy evaluation too |
| Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | precedes | Shared vendor selection (`tech:capability/shared-vendor-selection`) | A changed recommendation comes before a replacement vendor is selected (steward survey, Architecture & Standards 13). Replaces the earlier watch `precedes` Shared vendor selection |

No edge to Vendor and licence assessment, Contract drafting, Shared vendor contract ownership, Component maintenance and release, Standard billing integration, Mandatory cross-team change coordination, Cross-team migration method, Mandatory change tooling or Release deployment is reported: no source shows the watch giving them anything directly.

## Links

- Capability entry: [`../capabilities/recommended-component-watch.md`](../capabilities/recommended-component-watch.md)
- Specification: [`../specifications/recommended-component-watch.feature`](../specifications/recommended-component-watch.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, Decisions from review, "Who records the third-party and open-source components products ship?", "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?", "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: none yet; the supplier-risk findings from Procurement arrive on the row "Supplier-risk findings for the watch" (Technical context map), and no cross-domain contract is written for it yet. Inside the domain it hands a finding to [Build-or-buy evaluation](build-or-buy-evaluation.md) and an approved change to a recommendation to [the register](recommendation-and-adoption-register.md).

## Open questions

1. What counts as a recommended component (entry, open question 1): precondition 1 rests on it.
2. The limits of unattended watching (entry, open question 2).
3. Decided: Build-or-buy evaluation approves a changed recommendation (Architecture & Standards 13); precondition 3.
4. Advisories and licence advice reach Component sourcing on no context-map row yet; supplier-risk findings reach the watch on the row "Supplier-risk findings for the watch" (entry, open question 4).
5. Decided: vendor failure and unmet requirements are watched here (Architecture & Standards 13); precondition 2.
6. Through whom outside notices are received and what follows when they cannot be read (entry, open question 6).
7. What the review afterwards covers, and what follows a missed or false finding (entry, open question 7).
8. No period is recorded for review or for telling adopters (entry, open question 8).
9. No law is stated. Whether any law or customer contract requires watching shipped or recommended software components for vulnerabilities, or notice of one (US: federal and the states involved, not listed; Canada differs federally and by province), has no source in the RAG.
