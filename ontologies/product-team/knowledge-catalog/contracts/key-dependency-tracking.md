---
id: pt:catalog/contract/key-dependency-tracking
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/key-dependency-tracking
graph_nodes: [pt:capability/key-dependency-tracking]
sources:
  - pt:catalog/capability/key-dependency-tracking
  - pt:catalog/specification/key-dependency-tracking
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - mgmt:catalog/contract/product-team-rebuilding
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-030)
---

# Key dependency tracking: capability contract

Promises the team that every place where its product's operation, knowledge or critical access rests with a single holder is listed, that no finding or remedy stands until the Continuity steward has agreed it, and that a dependency is recorded as reduced only when it is shared or documented and cover is in place. It promises the other teams that it keeps no company-wide view and holds no emergency access. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* Who holds which responsibility | Which member holds each of the team's responsibilities, and which are held by one member only | Responsibilities & TMLUs (the team's own; graph edge). No context-map row carries it (open question 1) | yes; held in the team's own records | always |
| *Proposed.* The product's production accounts and provider access | Which accounts and provider access exist, and which holder has each | DevOps (graph edge). No context-map row carries it (open question 1) | yes; held in DevOps | always |
| Single-holder operational knowledge | Where knowledge needed to run the product rests with one holder | Site reliability engineer (contributing role) | yes; *Proposed:* held in Product succession & continuity | always |
| The Continuity steward's agreement | That the accountable role agrees that a remedy has been carried out; *Proposed:* that it agrees, or does not agree, a finding or a remedy | Continuity steward | no | for a finding or a reduction to stand |
| That a remedy has been carried out | That a responsibility has been shared, knowledge documented, access spread, or cover put in place | Responsibilities & TMLUs; SRE (operating procedures); Catalog stewardship & change control; *Proposed:* for access, Open (gap on stage 4 of `pt:journey/key-person-dependency-reduction`) | yes, where it names who now shares a responsibility or access | to record a dependency as reduced |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed key dependency findings | Each place where the product's operation, knowledge or critical access rests with a single holder, *Proposed:* agreed, with its agreed remedy | Product succession & continuity (continuity planning); Responsibilities & TMLUs (`pt:journey/responsibility-reallocation`, "Comes from") | yes; held in Product succession & continuity |
| That a dependency is reduced | That a listed dependency is shared or documented and cover is in place | Product succession & continuity | no |
| *Proposed.* The critical accounts identified | Which critical accounts rest with one holder or one team | Workplace technology & support, Management Team (graph edge; `pt:journey/production-access`, stage 3). No context-map row carries it (open question 1) | Open: whether it names the holder |
| *Proposed.* The product's continuity risk | That support of the product depends on a single holder | Enterprise risk, Management Team (graph edge; `mgmt:journey/break-glass-access`, stage 2). No context-map row carries it (open question 1) | Open: whether it names the holder |
| The residual key-person dependency | That support of the product still rests with a single holder after the agreed remedies; an aggregate, with no personal data and no member named (open register, pt-030) | Project management, as an input to the team's risk report (`pt:capability/team-risk-reporting`); the row Product succession & continuity to Project management is drawn by the cartographer | no |
| *Proposed.* What remains covered | Which responsibilities and product knowledge are still covered, and by how many members, when a team has lost most of its people | Portfolio steward, Product portfolio management, Management Team (`mgmt:catalog/contract/product-team-rebuilding`, Inputs). No context-map row carries it; what it holds is Open (open question 2) | yes (it concerns the remaining members) |

## Preconditions

1. *Proposed.* Who holds which responsibility, and which production accounts and provider access exist, are available to read (specification, scenario "A single-holder dependency is identified and agreed", Given; graph edges to Responsibilities & TMLUs and DevOps).
2. *Proposed.* For a finding or a remedy to stand: the Continuity steward has agreed it (scenarios "A single-holder dependency is identified and agreed" and "Findings the Continuity steward has not agreed do not stand").
3. For a dependency to be recorded as reduced: its finding and remedy are agreed, the responsibility has been shared or the knowledge documented where that work sits, cover is in place, and the Continuity steward agrees that the remedy has been carried out (scenario "A dependency is reduced when it is shared or documented and cover is in place").

## Guarantees

1. *Proposed.* Each place where the product's operation, knowledge or critical access rests with a single holder is listed in the findings, each with a proposed remedy (scenario "A single-holder dependency is identified and agreed").
2. *Proposed.* No finding and no remedy stands, and no remedy is started, until the Continuity steward has agreed it (scenarios "A single-holder dependency is identified and agreed" and "Findings the Continuity steward has not agreed do not stand").
3. The team's key-person dependency is kept with the team, in Product succession & continuity; the capability gives no company-wide view (scenario "The team manages its own key-person dependency").
4. It holds and uses no emergency access: break-glass access is held by the Management Team, in Workplace technology & support (scenario "Emergency access to a critical account is not held by the team's tracking").
5. A dependency is recorded as reduced only when it is shared or documented and cover is in place (scenario "A dependency is reduced when it is shared or documented and cover is in place").
6. It reallocates no responsibility, changes no TMLU, changes no access and hires nobody (the same scenario; capability entry, Exceptions).
7. When the team has lost most of its people, the remaining members speak for it in the assessment; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover (scenario "A team that has lost most of its people is still spoken for"; Product Evolution 11).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Findings are asked for and who holds which responsibility, or which accounts and provider access exist, cannot be read | `pt.not-ready.dependency-sources-not-available` | No findings are prepared (precondition 1) | Have the responsibilities and the accounts set out where they sit, then ask again |
| *Proposed.* The Continuity steward does not agree a finding or its remedy | `pt.declined.key-dependency-finding-not-agreed` | The finding does not stand and no remedy is started (guarantee 2) | Change the finding or the remedy and propose it again |
| *Proposed.* A finding is relied on, a remedy is to be started or a reduction is to be recorded, and the finding or remedy has not been agreed | `pt.not-ready.key-dependency-finding-not-agreed` | Nothing is recorded or passed on (precondition 2) | Take the finding to the Continuity steward |
| A dependency is to be recorded as reduced and it is not yet shared or documented, or no cover is in place | `pt.not-ready.dependency-remedy-not-carried-out` | The dependency stays listed (guarantee 5) | Carry the remedy out where it sits, then ask again |
| The capability is asked to reallocate a responsibility, change a TMLU, change access or hire | `pt.not-permitted.dependency-remedy-sits-elsewhere` | Nothing is changed here (guarantee 6) | Take it to Responsibilities & TMLUs, to DevOps for an access request, or to Membership & hiring |
| Emergency access to a critical account is asked for here | `pt.not-permitted.break-glass-access-held-by-management-team` | No access is given (guarantee 4) | Take it to Workplace technology & support (Management Team) |
| *Proposed.* A dependency is looked for and the findings hold none for it | `pt.not-found.key-dependency-not-found` | Nothing is changed | Check whether findings have been prepared and agreed |
| *Proposed.* It must be said whether an account is critical, or whether a dependency threatens support of the product, and no rule says | `pt.undecided.key-dependency-criteria` | Open | Stop and raise the open question (open question 3) |
| *Proposed.* The critical accounts, the continuity risk or what remains covered are to pass to the Management Team, and no agreed message carries them | `pt.undecided.key-dependency-report-not-agreed` | No fact about a named holder leaves the team on an unrecorded link | Stop and raise the open question (open questions 1 and 2) |

The row for `pt.undecided.team-side-without-members` was removed: who speaks for a team that has lost most of its people is settled (Product Evolution 11; guarantee 7).

## Rules enforced

- `pt:catalog/policy/team-manages-its-own-key-person-dependency`: guarantee 3.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 6 (no TMLU is changed or held here).
- Guarantee 4 and the break-glass error rest on the decision "Who holds emergency (break-glass) access to critical accounts held by one person or one team? The Management Team, in Workplace technology & support" (Management domain map, Decisions from review); no policy or invariant in a catalog states it yet.
- Precondition 2 and guarantee 2 rest on the graph's candidate mode and its reason; no rule in a catalog states them.

## Related capabilities

Edges to capabilities of the journeys that use this capability and were written; all are in the graph. The edge to Contract obligation advice (`bss:capability/contract-obligation-advice`) is listed in that capability's contract.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/key-dependency-tracking` | precedes | `mgmt:capability/product-team-rebuilding` | Output "What remains covered" is an input of rebuilding (`mgmt:catalog/contract/product-team-rebuilding`, Inputs; journey stage 1). Not `requires`: it is an input, not a precondition, and no context-map row carries it |
| `pt:capability/key-dependency-tracking` | precedes | `pt:capability/team-risk-reporting` | The residual key-person dependency, as an aggregate with no personal data, is an input to the team's risk report (open register, pt-030); now in the graph |
| `pt:capability/key-dependency-tracking` | precedes | `pt:capability/product-handover` | Journey stage 1 before stage 4; the single holders identified show what knowledge must be handed over (`pt:journey/ontology-handover-readiness`, stages 1 and 4). Mere order |
| `pt:capability/key-dependency-tracking` | precedes | `bss:capability/renewal-and-exit-advice` | In `pt:journey/team-vendor-exit`, stage 1 before stage 2; the team states the dependency itself and no context-map row carries it (steward survey, Finance 15; graph edge). Mere order |

## Links

- Capability entry: [`../capabilities/key-dependency-tracking.md`](../capabilities/key-dependency-tracking.md)
- Specification: [`../specifications/key-dependency-tracking.feature`](../specifications/key-dependency-tracking.feature)
- Rules: [`../policies/team-manages-its-own-key-person-dependency.md`](../policies/team-manages-its-own-key-person-dependency.md), [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Product Team domain map, Decisions from review, "Who holds the company-wide view of key-person dependency?"; Management domain map, Decisions from review, "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"
- Cross-domain contracts it relies on: none. No context-map row links Product succession & continuity with Responsibilities & TMLUs, DevOps, Workplace technology & support, Enterprise risk or Product portfolio management for these facts, so none could be written (open question 1). The Management Team's side of the rebuild is `mgmt:catalog/contract/product-team-rebuilding`.

## Open questions

1. No context-map row carries who holds which responsibility (from Responsibilities & TMLUs), which accounts and provider access exist (from DevOps), the critical accounts identified (to Workplace technology & support), the product's continuity risk (to Enterprise risk) or what remains covered (to Product portfolio management).
2. What the Portfolio steward is given in a rebuild: the agreed findings as they stand, a fresh assessment, or something else; and whether it names the remaining members.
3. What makes an account critical, when a dependency threatens support of the product, and whether the tracking runs on a schedule.
4. *Settled (Product Evolution 11):* the remaining members hold the team's side; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover. Who agrees findings in the Continuity steward's place when nobody holds that role is not recorded.
5. Whether the Continuity steward's agreement is enough for a finding to stand, or the team agrees findings and remedies by consensus (`pt:journey/product-health-and-continuity-review`, stage 5).
6. Whether a dependency on a single vendor or provider is tracked here.
7. Who may see findings that name a single holder, how long they are kept, and what applies to them. No legal point is stated here; US federal and state law (states not listed) and Canadian law on employee personal information would bear on it and no source is in the RAG.
8. Guarantee 6 has no scenario of its own beyond the last line of the reduction scenario.
