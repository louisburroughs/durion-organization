---
id: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/mandatory-cross-team-change-coordination, mgmt:subdomain/shared-services-management]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)
---

# A mandatory cross-team change is declared and tracked in Shared services management

Draft. Not agreed until the steward approves it.

1. **Published and tracked in Shared services management.** A change that every Product Team must make by a fixed date is published to the Product Teams, and tracked to that date, in Shared services management (Shared Operations, Management Team).[^1] Shared services management also takes a team's later-date requests.[^5]
   - **Who declares it, by recorded basis.** A change has one of three recorded bases: an approved standard, a decision to exit a vendor, or a published legal obligation. Compliance declares a change whose basis is a legal obligation. Shared services management declares one whose basis is an approved standard or a vendor-exit decision. A declaration with no recorded basis is not made.[^5]
2. **Method and tooling from the Technical Team.** The Technical Team supplies the method for the change (Technology portability & migration methods) and the tooling for it (CI/CD practices & pipeline tooling).[^2] The Technical Team does not run or track the change.[^3]
3. **The work is done by each Product Team in its own product.** Each Product Team does the work of the change in its own product.[^1]
4. **What crosses to the Product Teams.** The changes and their dates go out to the Product Teams, and their progress comes back.[^4]

## Classification

`application-policy`: a choice Durion has made about where a responsibility sits, recorded in the Management and Technical domain maps' Decisions from review. It states no law. Where a mandatory change is forced by a regulation, the regulation itself is an obligation published by Compliance, not this rule.

## Open questions

- Who declares a change mandatory: the Management Team by consensus, or the CEO or the CTO under the list Governance keeps (Management domain map, open question 6; gap in the journey *Running a mandatory cross-team change*, stage 2).
- What happens when a team will miss the fixed date (cover, an exception, escalation): not set (gap, same journey, stage 6).
- Whether the rule covers every Product Team only (Management decision wording) or every team, including Business Support and the Technical Team (the context-map rows for the method and the tooling say "every team").
- The context-map design rule says the only constraints a team must accept as they are are Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations. A mandatory change forced by a shared vendor's change or exit is none of these by name; how this rule fits that one is not recorded.

[^5]: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md`, conflict 13 (B: Compliance declares a change that comes from a legal obligation; Shared services management publishes it, tracks progress and takes later-date requests). Round 2: the obligation is listed as a third recorded basis; the declaration of standard and vendor-exit changes stays in Shared services management.
[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?".
[^2]: Same file, Decisions from review, "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"; `ontologies/management/domain-models/context-map.md`, Other Durion teams, the two Technical Team rows into Shared services management.
[^3]: `ontologies/technical/domain-models/domain-map.md`, Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?".
[^4]: `ontologies/management/domain-models/context-map.md`, Other Durion teams, "Product Teams | Shared services management | Mandatory cross-team changes and their dates out; progress back"; `ontologies/product-team/domain-models/context-map.md`, "Project management | Mandatory cross-team changes and their dates from the Management Team; progress back".
