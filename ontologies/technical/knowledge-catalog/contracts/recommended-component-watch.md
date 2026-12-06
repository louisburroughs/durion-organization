---
id: tech:catalog/contract/recommended-component-watch
status: draft
steward: TBD
version: 0.1.0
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
---

# Recommended component watch: capability contract

Promises the Technical Team, and the teams that adopted what it recommended, that an outside change to a recommended component (a vulnerability advisory, a licence change, an end of support) is recorded and the recommendation put up for review; and promises that the watch changes nothing in any product, requires nothing of any team, changes no recommendation on its own, and selects, contracts or exits no vendor. Written for `tech:journey/shared-vendor-reselection`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recommended components | Which components the Technical Team has recommended, and the teams recorded as adopting each | Reusable frameworks & components (the one register; register contract, Outputs) | no | always |
| An outside change | That a vulnerability advisory, a licence change or an end of support affects a component (`tech:journey/recommended-component-watch`, trigger) | External party: Technology vendors & open-source communities, through an anti-corruption layer. Open: advisories from Business Support's Security operations & incident response (graph edge; no context-map row; entry, open question 4) | no | always |
| The limits of unattended watching | Which sources are read; what counts as a change worth a review | Open (entry, open question 2) | no | Open |
| Advice on changed licence terms | Business Support's advice where a licence changed | Open: Business Support's Intellectual property support (graph edge; no context-map row; entry, open question 4) | no | when a licence changed |
| The approval of a changed recommendation | That a role approves confirming, changing or withdrawing the recommendation | Open: a role (graph mode reason); the Sourcing analyst is the candidate owner (entry, open question 3) | no | when a change is proposed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The record of outside changes | Which component was affected, by what kind of change, from which source, and when it was recorded | Component sourcing (build or buy); Sourcing analyst | no |
| A recommendation put up for review | That a recommendation is to be reviewed because of a recorded outside change, with the watch's proposal (confirm, change or withdraw) | Sourcing analyst (`tech:role/sourcing-analyst`) | no |
| A change to a recommendation | That a recommendation is confirmed, changed or withdrawn, and why, once approved | Reusable frameworks & components (register contract, Inputs, "A change to a recommendation"); Component maintainer, for warning adopters | no |
| A finding about a shared component's vendor | That the vendor of a component every product depends on ends support or changes terms | Sourcing analyst, for Shared vendor selection (same subdomain). Open: Procurement (no context-map row; entry, open question 4) | no |

## Preconditions

1. The component is shown in the one register as recommended by the Technical Team (specification, first scenario, Given; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`). Open: what counts as a recommendation (entry, open question 1).
2. An outside change of a kind the watch covers (vulnerability advisory, licence change, end of support) is detected (first scenario, When; graph description). Open: whether a vendor failing or no longer meeting requirements is covered (entry, open question 5).
3. To pass on a change to a recommendation: a role has approved it (second scenario; graph mode reason). Open: which role, and in which capability (entry, open question 3).

## Guarantees

1. A detected outside change to a recommended component is recorded in Component sourcing without waiting for a person, and the Sourcing analyst reviews afterwards what was recorded ("An outside change to a recommended component is recorded and the recommendation put up for review"; graph mode).
2. The recommendation the change affects is put up for review by the Sourcing analyst (same scenario).
3. A recommendation is never confirmed, changed or withdrawn by the watch alone: until a role approves, it stands in the register as it was and no change is passed on for the adopting teams ("A changed recommendation does not stand on the watch alone"; graph mode reason).
4. For a component whose vendor every product depends on, the finding is available to the Sourcing analyst for Shared vendor selection; the watch selects no replacement vendor, ends no contract and decides no exit ("A finding about a shared component's vendor is available for reselection and selects nothing"; `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`).
5. The watch changes nothing in any product and requires nothing of any team; the components a product ships stay recorded and watched by its own team with the tooling the Technical Team provides ("Watching a recommendation changes nothing in a product and requires nothing of a team"; Technical domain map, scope decision "Production operations" and Decisions from review).
6. Nothing is recorded or proposed on an assumed outside change: when the sources cannot be read, the watch says so and records nothing in their place (entry, Exceptions; no scenario states it).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be recorded or reviewed for a component the register does not show | `tech.not-found.recommendation-not-in-register` (existing) | Nothing is recorded or put up for review (precondition 1) | Has the recommendation entered first, if the Technical Team recommends the component |
| It is needed whether something is a recommended component the watch covers | `tech.undecided.what-counts-as-a-recommendation` (existing) | Nothing is watched or recorded on an assumption | Stops and raises the open question (entry, open question 1) |
| A finding or a review is asked for and none has been recorded for the component | `tech.not-found.no-outside-change-recorded` | Nothing is returned in its place | Waits for the watch, or reports the change so it can be recorded |
| The outside sources cannot be read | `tech.provider-unavailable.outside-change-sources-not-readable` | Nothing is recorded on an assumption (guarantee 6) | Tries again later; Open: who is told (entry, open question 6) |
| The watch is to run and it is needed which sources it reads or what counts as a change worth a review | `tech.undecided.component-watch-limits-not-set` | Nothing is put up for review on an assumed limit | Stops and raises the open question (entry, open question 2) |
| A change to a recommendation is to be passed on and no role has approved it | `tech.not-ready.recommendation-change-not-approved` | The recommendation stands as it was (guarantee 3) | Puts the proposal to the approving role |
| A change to a recommendation is to be approved and it is needed which role approves, and in which capability | `tech.undecided.recommendation-change-approver-not-defined` | The recommendation stands as it was | Stops and raises the open question (entry, open question 3) |
| The watch is asked to cover a vendor failing or no longer meeting requirements | `tech.undecided.vendor-failure-outside-component-watch` | Nothing is recorded on an assumption | Stops and raises the open question (entry, open question 5); supplier risk sits in Procurement |
| The finding is to be taken as the decision that a shared vendor must be replaced | `tech.undecided.vendor-replacement-decision-not-defined` (existing) | Nothing is selected or exited (guarantee 4) | Stops and raises the open question (gap, `mgmt:journey/supplier-exit`, stage 4) |
| The watch is asked to select a vendor, end a contract, assess supplier risk or run a change | `tech.declined.selection-holds-no-contract-and-runs-no-change` (existing) | Nothing of it is done here (guarantee 4) | Shared vendor selection for a replacement; Procurement for the contract and supplier risk; Shared services management for a mandatory change |
| The watch is asked to change, patch or upgrade a component in a product | `tech.declined.components-are-provided-not-run` (existing) | Nothing is changed in any product (guarantee 5) | The adopting team acts in its own product |
| The watch is asked to require a team to act on a finding | `tech.declined.recommendation-is-not-a-requirement` (existing) | Nothing is required of any team (guarantee 5) | A requirement on every team comes only from a standard approved in Standards |
| The watch is asked to watch, or answer for, what a product ships | `tech.declined.register-is-not-the-shipped-component-record` (existing) | Nothing is watched for the product here (guarantee 5) | The Product Team's own record, with dependency watch tooling |
| A finding is to be passed to another team's domain (Procurement) or an advisory or licence advice taken from Business Support | `tech.undecided.component-watch-handover-not-agreed` | Nothing is passed or taken on an assumed link | Stops and raises the open question (entry, open question 4) |
| A finding is found missed or false at the review afterwards | `tech.undecided.component-watch-finding-found-wrong-at-review` | The record stays as it was; nothing is corrected on an assumption | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): precondition 1; the declined error on what a product ships (guarantee 5).
- [tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md): guarantee 4 and its declined error.
- Technical domain map, scope decision "Production operations" and purpose rule "Demonstrate, don't police": guarantee 5. Domain-map statements, not yet catalog rules.

## Related capabilities

Edges to other capabilities of `tech:journey/shared-vendor-reselection`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Recommended component watch | parallel_with | Supplier risk and exit planning (`mgmt:capability/supplier-risk-and-exit-planning`) | Same stage (1), "Recognition that the vendor must be replaced"; no source says either waits for the other or gives the other anything (no context-map row; entry, open question 4) |
| Recommended component watch | precedes | Shared vendor selection (`tech:capability/shared-vendor-selection`) | Order only: stage 1 before stage 2, and `tech:journey/recommended-component-watch` "leads to" shared vendor reselection. Not `requires` or `triggers`: who decides that a vendor must be replaced is not set (Shared vendor selection, precondition 2 open) |

No edge to Vendor and licence assessment, Contract drafting, Shared vendor contract ownership, Component maintenance and release, Standard billing integration, Mandatory cross-team change coordination, Cross-team migration method, Mandatory change tooling or Release deployment is reported: no source shows the watch giving them anything directly.

## Links

- Capability entry: [`../capabilities/recommended-component-watch.md`](../capabilities/recommended-component-watch.md)
- Specification: [`../specifications/recommended-component-watch.feature`](../specifications/recommended-component-watch.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, Decisions from review, "Who records the third-party and open-source components products ship?", "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?", "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: none. Inside the domain it hands a change to a recommendation to [the register](recommendation-and-adoption-register.md) and a finding to [Shared vendor selection](shared-vendor-selection.md).

## Open questions

1. What counts as a recommended component (entry, open question 1): precondition 1 rests on it.
2. The limits of unattended watching (entry, open question 2).
3. Which role approves a changed recommendation, and whether in this capability or in Build-or-buy evaluation (entry, open question 3): precondition 3.
4. Advisories and licence advice reach Component sourcing, and a finding reaches Procurement, on no context-map row (entry, open question 4).
5. Whether a vendor failing or no longer meeting requirements is watched here (entry, open question 5): precondition 2.
6. Through whom outside notices are received and what follows when they cannot be read (entry, open question 6).
7. What the review afterwards covers, and what follows a missed or false finding (entry, open question 7).
8. No period is recorded for review or for telling adopters (entry, open question 8).
9. No law is stated. Whether any law or customer contract requires watching shipped or recommended software components for vulnerabilities, or notice of one (US: federal and the states involved, not listed; Canada differs federally and by province), has no source in the RAG.
