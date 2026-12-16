---
id: tech:catalog/contract/mandatory-change-tooling
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/mandatory-change-tooling
graph_nodes: [tech:capability/mandatory-change-tooling]
sources:
  - tech:catalog/capability/mandatory-change-tooling
  - tech:catalog/specification/mandatory-change-tooling
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-078)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-031)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-021)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-040, A1, tech3-016)
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-059, tech4-060, tech4-073)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-047, mgmt5-026, tech5-068)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-031)
---

# Mandatory change tooling: capability contract

Promises every affected Product Team, and the Management Team's Shared services management, that approved pipeline tooling is supplied for each declared mandatory cross-team change, with which a team may make the change in its own product and show that it is done; using it is optional, and its check result is accepted evidence beside a team's own declared proof (decision, Delivery Practices & Tooling 6). It makes no change in any product, runs nothing in production and tracks no team. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The declared mandatory change and its fixed date | That a change is mandatory for every team, what it is and by when | Shared services management, Management Team (journey trigger), on the tooling row widened to two-way: "The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back" (fourth open register, tech4-060 part 2; cross-domain contract) | no | always |
| The method for the change | How the change is made | Technology portability & migration methods (graph relation, "source of the method for the mandatory change"), on the Technical-internal row, both ways: "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready" (fourth open register, tech4-060 part 3 and tech4-073 link 3) | no | when a method is supplied for the change |
| The integration to the new vendor's service | That the integration a product embeds is ready for the replacement vendor | Reusable frameworks & components (*Reselecting the vendor for a shared component*, stage 4) | no | when the change follows a vendor's reselection; only the parts of the tooling that depend on the vendor wait for it, and they follow the build-or-buy result (The Board, P-22; guarantee 11) |
| The approval or the decline of the drafted tooling | Whether the drafted tooling may be made available | A Pipeline tooling engineer other than the one who built the tooling (decision, Delivery Practices & Tooling 4) | no | always, before the tooling is made available |
| What gives way | The Management Team's consensus decision after a late-tooling notice: the fixed date moves (never a date set by law), the change's scope narrows, or teams proceed with their own method or proof (C-16) | Shared services management, Management Team, back on the two-way row "Notice that a method or tooling for a mandatory change cannot be ready by the fixed date; what gives way back", which starts in CI/CD practices & pipeline tooling at both ends (third open register, mgmt3-040 option B and conflict A1; tech3-016). An input fact, no event, under the cross-domain contract `ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice` (fourth open register, tech4-059) | no | when the tooling was late; the tooling is then drafted to the moved date or the narrowed scope, or no further tooling is drafted where teams proceed with their own method or proof |
| That the plan cannot show the tooling ready in time | That the team's tooling work for a declared mandatory change cannot be planned to be ready by the fixed date | Project management (`tech:capability/team-work-planning`), on the Technical-internal row "method or tooling for a mandatory change cannot be ready in time" (fifth open register, tech5-047; fourth open register, tech4-031) | no | when the plan cannot show the tooling ready in time; the late-tooling notice then goes from here (guarantee 9) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted tooling, awaiting approval | Pipeline tooling for the declared change, not yet available to any team | Pipeline tooling engineer | no |
| The tooling for the mandatory change | Approved pipeline tooling with which a team makes the declared change in its own product and shows that it is done | The Product Teams' DevOps, directly, on the row "pipeline tooling, CI checks and release practice", widened with "the tooling for a mandatory change, as help to meet it" (decision, Delivery Practices & Tooling 4; fifth open register, mgmt5-026), and Shared services management (context-map row; cross-domain contract) | no |
| The tooling's check result | The result of the tooling's check on the team's own product, which is accepted evidence that the change is made (decision, Delivery Practices & Tooling 6) | The Product Team that ran it, which passes it to Shared services management; needs agreement from `mgmt-shared-operations` | no |
| A warning of a fault in delivery tooling | That released tooling for a mandatory change is faulty, what is affected and what teams can do | The adopters named in the one register, in the Product Teams' DevOps, and Shared services management (guarantee 10; open register 2, tech2-021) | no |

## Preconditions

1. A change has been declared mandatory, with its fixed date, in Shared services management ("No tooling is supplied for a change that has not been declared mandatory"; journey trigger, *Supplying tooling for a mandatory cross-team change*). The declaration reaches this subdomain on the two-way tooling row from Shared services management (fourth open register, tech4-060).
2. For approving or declining: tooling for the declared change has been drafted ("Tooling drafted with AI help reaches no team until it is approved", Given).
3. For making the tooling available: the drafted tooling has been approved by a Pipeline tooling engineer other than its builder, and carries a Semantic Versioning version number ("Tooling is supplied for a declared mandatory change", second Given; decision, Delivery Practices & Tooling 4).

## Guarantees

1. Tooling is made available only for a change that has been declared mandatory, and only for that change ("No tooling is supplied for a change that has not been declared mandatory"; "Tooling is supplied for a declared mandatory change", last Then).
2. *Proposed.* Tooling drafted with AI help is available to no team, and no team is told to use it, until a person has approved it ("Tooling drafted with AI help reaches no team until it is approved"). Rests on the capability's candidate mode.
3. Once approved, the tooling is available to every affected Product Team for the pipeline it runs itself, and to Shared services management ("Tooling is supplied for a declared mandatory change"; context-map row into Shared services management). The tooling goes directly to the Product Teams; Shared services management does not pass it on (fifth open register, mgmt5-026).
4. No change is made here in any product, nothing is run in production and no team is tracked; each Product Team makes the change in its own product and Shared services management tracks it to the date ("Supplying the tooling makes, runs and tracks no change"; Technical domain map, Decisions from review; `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`, points 2 and 3).
5. A team that cannot do the work is not covered here; the Management Team arranges cover ("A team that cannot do the work is not covered by the Technical Team"; Technical domain map, Decisions from review).
6. *Proposed.* A declined draft is made available to no team ("Tooling drafted with AI help reaches no team until it is approved"; candidate mode).
7. Using the tooling is optional: no team is told it must use it unless it has been approved as a standard, and a team that makes the change another way may declare it with its own proof, its own record sent to Shared services management (scenario "A team may make and show the change without the tooling"; decisions, Delivery Practices & Tooling 6 and Architecture & Standards 14).
8. A team that uses the tooling gets a check result for its own product, which is accepted evidence that the change is made; the team passes it to Shared services management (scenario "The tooling's check result is accepted evidence"; decision, Delivery Practices & Tooling 6; needs agreement from `mgmt-shared-operations`).
9. When the tooling cannot be ready by the fixed date, Shared services management is told from CI/CD practices & pipeline tooling, on the two-way row that brings what gives way back (third open register, mgmt3-040 option B; a late method uses Technology portability & migration methods' own two-way row); nothing unapproved is made available to save time, and the tooling still binds no team unless it is approved as a standard (scenario "Shared services management is told when the tooling will be late"; open register, tech-078; decision, Architecture & Standards 14; needs agreement from `mgmt-shared-operations`). What gives way is decided by the Management Team by consensus, not here: the fixed date may move (never when it comes from a legal obligation), the change's scope may narrow, or teams may proceed with their own method or proof (guarantee 7) (The Board's answer C-16, 10 December 2026, on `mgmt-shared-operations`' Proposal 21(a)).
10. A fault in released tooling for a mandatory change, not being a packaged innovation, is handled by this subdomain, which warns the tooling's adopters using the one register; it does not go through Adopter fault notification (decision, Experimentation & Innovation 4; open register 2, tech2-021; worded as `pipeline-tooling-provision` guarantee 8; no scenario states it).
11. The tooling does not wait for the vendor choice. It is matched to the method as offered, and the parts that do not depend on the vendor are started at once; the parts that depend on the vendor follow the build-or-buy result. If the tooling cannot be ready by the fixed date, the late-tooling notice goes to Shared services management (guarantee 9). No minimum time between vendor selection and the fixed date is promised (scenario "The tooling does not wait for the vendor choice"; The Board, P-22, fifth open register, tech5-068, 11 December 2026; draft).

## Error behaviour

Codes marked (existing) are in the Technical `contracts/errors.md`; the others are new in this run and reported in its notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tooling is asked for a change that has not been declared mandatory | `tech.not-ready.mandatory-change-not-declared` | No tooling is made available; no team is bound (guarantee 1) | Takes the change to Shared services management, which declares changes mandatory |
| The tooling is to be made available and no person has approved it | `tech.not-ready.mandatory-change-tooling-not-approved` | The tooling is available to no team (guarantee 2) | Puts the drafted tooling to the Pipeline tooling engineer |
| *Proposed.* A draft to approve or decline, or the tooling for a change, is not recorded | `tech.not-found.mandatory-change-tooling-not-found` | Nothing is approved, declined or returned | Checks which change or draft is meant |
| *Proposed.* The Pipeline tooling engineer declines the drafted tooling | `tech.declined.mandatory-change-tooling-not-accepted` | The draft is available to no team (guarantee 6) | Drafts the tooling again, or raises why it cannot be drafted |
| The change is asked to be made in a product, run in production, or a team's work covered, by the Technical Team | `tech.not-permitted.mandatory-change-run-by-technical-team` | Nothing is made or run in any product (guarantees 4 and 5) | The Product Team makes the change in its own product; for cover, the Management Team arranges it |
| Tracking of teams to the fixed date is asked of this capability | `tech.not-permitted.mandatory-change-tracking-by-technical-team` | No team is tracked here (guarantee 4) | Asks Shared services management |
| A team is told it must use the tooling, or that only the tooling's check result counts as evidence | `tech.declined.mandatory-change-tooling-is-optional` | No team is bound to the tooling (guarantee 7) | The team makes and shows the change its own way, or uses the tooling by its own choice |
| *Proposed.* It is needed whether the tooling goes to every team or to every Product Team only | `tech.undecided.mandatory-change-tooling-recipients` | The tooling is available to the Product Teams; nothing more is assumed | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A team is stuck and it is needed what help this capability gives it | `tech.undecided.mandatory-change-help-for-stuck-team` | Nothing is done in the team's product (guarantee 4) | Stops and raises the open question (entry, open question 7) |
| The tooling cannot be ready in time for the fixed date | `tech.not-ready.mandatory-change-tooling-late` (new; listed in the open register notes under Error codes needed) | Shared services management has been told from CI/CD practices & pipeline tooling (mgmt3-040 option B); nothing is made available unapproved to save time (guarantees 2 and 9) | The Management Team decides by consensus what gives way: the date (never a date set by law), the scope, or teams proceeding with their own method or proof (C-16) |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: point 1 in precondition 1; point 2 in guarantee 4 and the second not-permitted error; point 3 in guarantee 4 and the first not-permitted error.
- `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`: point 4 in guarantee 4, for a change that follows from a choice of vendor.
- Context-map design principle "Practices and tooling, not execution" (`ontologies/technical/domain-models/context-map.md`; no catalog entry): guarantees 4 and 5.
- Decisions, Delivery Practices & Tooling 4 and 6 (Technical decisions from the steward survey; no catalog entry): precondition 3, guarantees 7 and 8.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` and decision Experimentation & Innovation 4: guarantee 10.

## Related capabilities

Edges to other capabilities of `tech:journey/shared-vendor-reselection` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Mandatory cross-team change coordination (`mgmt:capability/mandatory-cross-team-change-coordination`) | triggers | Mandatory change tooling | The declaration of the change is the trigger of *Supplying tooling for a mandatory cross-team change*; precondition 1. It comes on the two-way tooling row (fourth open register, tech4-060) |
| Cross-team migration method (`tech:capability/cross-team-migration-method`) | precedes | Mandatory change tooling | The method is supplied before the tooling is built (*Supplying tooling for a mandatory cross-team change*, stages 2 and 3; graph relation "source of the method"). Not `requires`: no source says tooling cannot be built without a method |
| Standard billing integration (`tech:capability/standard-billing-integration`) | precedes | Mandatory change tooling | Order of the journey only (stage 5, then stage 6): the integration to the new vendor's service is ready before the change is declared and tooled |
| Mandatory change tooling | precedes | Release deployment (`pt:capability/release-deployment`) | Order of the journey only (stage 6, then stage 7, "Switch-over in each product"); each Product Team deploys the change itself |

## Links

- Capability entry: [`../capabilities/mandatory-change-tooling.md`](../capabilities/mandatory-change-tooling.md)
- Specification: [`../specifications/mandatory-change-tooling.feature`](../specifications/mandatory-change-tooling.feature)
- Rules: [`../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, Decisions from review: "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"; "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change`](ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md) (draft, written in this run; two-way since tech4-060), [`ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice`](ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice.md) (the late-notice row, tech4-059), and [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) for the row "pipeline tooling, CI checks" into the Product Teams' DevOps (decision, Delivery Practices & Tooling 4).

## Open questions

1. *Closed* (Delivery Practices & Tooling 6): the check result is accepted evidence, or the team's own declared proof; either goes to Shared services management. Needs agreement from `mgmt-shared-operations`.
2. *Closed* (Delivery Practices & Tooling 6): use is optional.
3. *Closed* (Delivery Practices & Tooling 4): a Pipeline tooling engineer other than the builder approves.
4. *Closed* (fourth open register, tech4-060 and tech4-073, 11 December 2026): the declared change comes from Shared services management on the tooling row, widened to two-way; the method comes from Technology portability & migration methods on a Technical-internal row, both ways ("the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready"). `tech.undecided.mandatory-change-tooling-route` is retired, with no replacement. The outward half was already settled: the tooling reaches the Product Teams directly on the row "pipeline tooling, CI checks" (decision, Delivery Practices & Tooling 4), and late tooling is told to Shared services management (tech-078).
5. Whether every team or every Product Team receives the tooling (entry, open question 6).
6. What help a stuck team receives (entry, open question 7).
7. *Closed* (open register, tech-078, 9 December 2026; row settled by the third open register, mgmt3-040 option B): when the tooling cannot be ready by the fixed date, Shared services management is told from CI/CD practices & pipeline tooling (guarantee 9); the entry's open question 8 is closed.
8. *Closed* (open register 2, tech2-021, 10 December 2026): a fault in the tooling is warned about from here by its own command, `issue-fault-warning` (guarantee 10), not left as guarantee text only.
9. *Closed* (The Board's answer C-16, 10 December 2026; third open register, mgmt3-040 option B, conflict A1 and tech3-016, 10 December 2026): when the tooling cannot be ready by the fixed date, the Management Team decides by consensus what gives way (guarantee 9). The notice leaves from CI/CD practices & pipeline tooling and what gives way comes back to it, on one two-way row with Shared services management; it is the input "What gives way". The row's cross-domain contract carries the notice as an output fact and what gives way as an input fact, with no events (fourth open register, tech4-059). A late method (not tooling) comes from Technology portability & migration methods on its own two-way row.
