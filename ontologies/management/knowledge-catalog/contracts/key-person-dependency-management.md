---
id: mgmt:catalog/contract/key-person-dependency-management
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/key-person-dependency-management
graph_nodes: [mgmt:capability/key-person-dependency-management]
sources:
  - mgmt:catalog/capability/key-person-dependency-management
  - mgmt:catalog/specification/key-person-dependency-management
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/corporate-continuity-planning
  - mgmt:catalog/contract/responsibility-deputy-cover
  - mgmt:catalog/contract/break-glass-access-custody
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5 and 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Key-person dependency management: capability contract

Promises the Management Team that it knows where its own work depends on a single member's knowledge, access or relationships, that each such dependency is taken to the capability that can reduce it, and that the capability itself names no deputy, reallocates no responsibility, opens no vacancy, holds no access and assembles no company-wide view. It sits in **Responsibilities & TMLUs** (Management Team, Team Management domain) and is used at stage 1 of `mgmt:journey/corporate-continuity-plan`, where it gives the team's input on critical people to Corporate continuity planning. The grouping of inputs and outputs, and the term *key-person dependency finding*, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The allocation of responsibilities | Which member holds which responsibility | Responsibilities & TMLUs (Responsibility allocation) | yes; held in Responsibilities & TMLUs | always |
| The deputy cover | For each responsibility a member holds, the named deputy or the lack of one | Responsibilities & TMLUs (Responsibility deputy cover) | yes; held in Responsibilities & TMLUs | always (the description: "beyond the cover a named deputy gives") |
| Knowledge, access and relationships held by one member | That a piece of knowledge, an account or a relationship the team's work relies on rests with one member; never credentials | The team's own records and the members concerned. *Proposed:* Open: no role for a member as such; what counts as a critical account is undecided (entry, open question 7) | yes | always |
| The coverage findings | Subdomains with no responsible member, from the latest coverage review | Responsibilities & TMLUs (Responsibility coverage review) | no (a finding names a subdomain) | when a review has been held |
| The call for inputs to the continuity plan | That the corporate continuity plan is being prepared or revised and inputs on critical people are gathered | Continuity and emergency coordinator (Enterprise risk). *Proposed:* Open: no context-map row (entry, open question 1) | no | in `mgmt:journey/corporate-continuity-plan`, stage 1 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The key-person dependency findings | Each place where the team's work depends on a single member, with the responsibility it bears on | Responsibilities & TMLUs (held); Management Team responsibilities steward | yes; held in Responsibilities & TMLUs |
| A dependency to cover by a deputy | Which responsibility needs a named deputy | Responsibilities & TMLUs (Responsibility deputy cover) | no (names a responsibility) |
| A dependency that needs a responsibility moved | Which responsibility the team is asked to reallocate | Responsibilities & TMLUs (Responsibility allocation) | no (names a responsibility) |
| A dependency only a new member can relieve | Which responsibility or capacity the team cannot cover from its present members; names no person (*Proposed*, following Member departure handover) | Membership & hiring; Management Team membership steward | no |
| The team's input on critical people | Which of the Management Team's responsibilities depend on a single member | Enterprise risk (Corporate continuity planning; Continuity and emergency coordinator). *Proposed:* Open: no context-map row; whether it names members (entry, open questions 1 and 2) | *Proposed:* open; treated as by responsibility |
| *Proposed.* Accounts only one member holds | Open: what is passed, if anything; never credentials | Open (Workplace technology & support; graph, "emergency access to critical accounts held by one person"). No context-map row | Open |
| The team's residual key-person dependency, for its risk report | The residual dependency, carried in the team's one approved risk report per cycle ("no risk" when none); a group too small to hide a person is merged or withheld, with the reason given (steward survey decisions, Risk & Compliance 5 and 7) | Project management ([Team risk reporting](team-risk-reporting.md), `mgmt:capability/team-risk-reporting`), which sends the Management Team's one risk report per cycle to Enterprise risk on the row "Project management to Enterprise risk" (second confirmation cycle, Q-083; The Board, C-14, 10 December 2026) | by responsibility; no member named |

## Preconditions

1. An allocation of responsibilities among the Management Team's members exists (specification, Background; made true by `mgmt:capability/responsibility-allocation`).
2. For taking a dependency on to deputy cover, reallocation or Membership & hiring: the dependency has been identified ("A dependency is reduced where it sits, not by this capability", Given).
3. For passing a dependency to Membership & hiring: it has been found that neither a named deputy nor a reallocation within the team can relieve it ("A dependency only a new member can relieve is an input to the need, not a vacancy", Given). *Proposed:* Open: who finds so (entry, open question 5).
4. For the input to the continuity plan: the plan is being prepared or revised and inputs on critical people are gathered ("The continuity plan receives the team's input without taking over the team's view", Given; journey stage 1).

## Guarantees

1. Each place the records show where the team's work depends on a single member's knowledge, access or relationships is listed for the Management Team responsibilities steward and held in Responsibilities & TMLUs ("Single-person dependencies are identified and kept with the team").
2. A dependency to be covered by a deputy is taken to Responsibility deputy cover, and one that needs a responsibility moved to Responsibility allocation; this capability names no deputy and reallocates no responsibility ("A dependency is reduced where it sits, not by this capability").
3. A dependency only a new member can relieve goes to Membership & hiring as an input to the membership need; no vacancy is opened and no need is stated on it by this capability ("A dependency only a new member can relieve is an input to the need, not a vacancy"; Management domain map, Decisions from review, 5 December 2026).
4. In the continuity journey, which of the team's responsibilities depend on a single member is given to Corporate continuity planning; the team goes on managing its own key-person dependency and no company-wide view is assembled ("The continuity plan receives the team's input without taking over the team's view"; `pt:catalog/policy/team-manages-its-own-key-person-dependency`, point 2; `mgmt:catalog/contract/corporate-continuity-planning`, guarantee 5).
5. The capability holds, grants and uses no access; emergency access to an account only one member holds is a matter for Workplace technology & support ("Emergency access to an account one member holds is not held here"; Management domain map, Decisions from review, break-glass access).
6. *Proposed:* No member is named in the input to the continuity plan on an assumed rule: the work stops on the open question (entry, open question 2). The team's residual key-person dependency reaches Enterprise risk only in the team's one approved risk report per cycle, and a group too small to hide a person is merged or withheld with the reason given (steward survey decisions, Risk & Compliance 5 and 7; second open register, Confirmation 16). No scenario yet.

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). New codes are proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No allocation of responsibilities exists to work from | `mgmt.not-ready.allocation-of-responsibilities-missing` (existing; worded for the coverage review, would need widening) | No dependency is listed | Has the responsibilities allocated (Responsibility allocation), then starts again |
| *Proposed.* A dependency is to be taken on or read and none has been identified for what is asked | `mgmt.not-found.key-person-dependency-not-found` (new) | Nothing is passed on; the absence is not a finding that no dependency exists | Has the team's key-person dependency identified first |
| The capability is asked to name a deputy, reallocate a responsibility, open a vacancy or grant access | `mgmt.not-permitted.reduction-outside-key-person-dependency-management` (new) | Nothing of the deputy cover, the allocation, the vacancy or access changes (guarantees 2, 3 and 5) | Takes it to Responsibility deputy cover, Responsibility allocation, Membership & hiring or Workplace technology & support |
| A view of another team's key-person dependency, or a company-wide view, is asked for or offered | `mgmt.not-permitted.company-wide-key-person-view` (new) | No view beyond the Management Team's own is assembled or held (guarantee 4) | Leaves each team's dependency with that team |
| *Proposed.* A dependency is to be passed to Membership & hiring and nobody has found that only a new member can relieve it | `mgmt.undecided.new-member-only-dependency-not-judged` (new) | Nothing is passed to Membership & hiring | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The input to the continuity plan would name the member a dependency rests on | `mgmt.undecided.key-person-input-names-members` (new) | The input is given by responsibility only (guarantee 6) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Whether an account counts as critical is needed | `mgmt.undecided.critical-account-not-defined` (existing) | The account is listed as held by one member without being called critical | Stops and raises the open question (entry, open question 7) |
| *Proposed.* When a scheduled review of key-person dependency is due is needed | `mgmt.undecided.key-person-review-schedule-not-defined` (new) | No review is reported as due or overdue | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `pt:catalog/policy/team-manages-its-own-key-person-dependency`: guarantee 4; error `mgmt.not-permitted.company-wide-key-person-view`. The policy states the Product Team's side of a decision that covers all four teams.
- `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`: the plan is prepared in Enterprise risk; this capability only gives an input (guarantee 4).
- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`: guarantee 6, for any people-risk signal once a route exists.
- Management domain map, Decisions from review, break-glass access (no catalog policy states it yet): guarantee 5.
- Management domain map, Decisions from review, 5 December 2026 (a stated need is not a consensus decision of its own; the only consensus before selection opens the vacancy): guarantee 3.

## Related capabilities

Edges to capabilities of `mgmt:journey/corporate-continuity-plan` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Key-person dependency management (`mgmt:capability/key-person-dependency-management`) | precedes | Corporate continuity planning (`mgmt:capability/corporate-continuity-planning`) | The journey gathers inputs on critical people at stage 1 and prepares or revises the plan at stage 3; the continuity contract lists "The Management Team's own key-person dependency" among its inputs. Mere order, not `requires`: the input crosses no context-map row and whether it names members is undecided |

Outside this journey, `mgmt:journey/mgmt-key-person-dependency` stage 5: this capability `precedes` [Team risk reporting](team-risk-reporting.md) (the residual dependency is an aggregate input to the team's report; *Proposed*, mirroring the Product Team's `key-dependency-tracking` `precedes` `team-risk-reporting`, pt-030; listed in the apply notes for the steward).

No edge to the other capabilities of stage 1 (supplier risk and exit planning, break-glass access custody, cash flow and treasury management): each gathers a separate input and no source makes one depend on another. Break-glass access custody is related through accounts only one member holds, but no context-map row carries anything between them (entry, open question 1).

## Links

- Capability entry: [`../capabilities/key-person-dependency-management.md`](../capabilities/key-person-dependency-management.md)
- Specification: [`../specifications/key-person-dependency-management.feature`](../specifications/key-person-dependency-management.feature)
- Rules: [`../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md`](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md), [`../policies/corporate-continuity-plan-sits-in-enterprise-risk.md`](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md), [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md)
- Decisions: Management domain map, Decisions from review: "Who holds the company-wide view of key-person dependency?"; "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"; "Who owns business continuity?"; the hiring decisions of 5 December 2026.
- Neighbouring contracts: [`corporate-continuity-planning`](corporate-continuity-planning.md) (Inputs; guarantee 5); [`responsibility-deputy-cover`](responsibility-deputy-cover.md); [`break-glass-access-custody`](break-glass-access-custody.md) (guarantee 7).
- Cross-domain contracts it relies on: none exists, and none was written. What passes to Responsibility deputy cover, Responsibility allocation and Membership & hiring stays inside the Team Management domain. No context-map row links Responsibilities & TMLUs with Enterprise risk or with Workplace technology & support.

## Open questions

1. No context-map row carries the team's input on critical people or its aggregate people-risk signal to Enterprise risk, or anything about accounts only one member holds to Workplace technology & support (entry, open question 1).
2. Whether the input to the continuity plan names members (entry, open question 2).
3. *Settled (Risk & Compliance 5 and 7; second open register, Confirmation 16):* the residual dependency goes in the team's one approved risk report per cycle; a group too small to hide a person is merged or withheld with the reason given (guarantee 6); `mgmt.undecided.team-people-risk-signal-route` is no longer raised here. *Settled (second confirmation cycle, Q-083; The Board, C-14, 10 December 2026):* the report is assembled and sent by the new candidate capability [Team risk reporting](team-risk-reporting.md), in Project management, on the row Project management to Enterprise risk (to be drawn by the cartographer); this capability's residual dependency is an input to it.
4. How often the review is held (entry, open question 4).
5. Who finds that only a new member can relieve a dependency (entry, open question 5).
6. Who confirms a listed dependency (entry, open question 6).
7. What counts as a key-person dependency and as a critical account (entry, open question 7).
8. How this capability, Responsibility coverage review and Responsibility deputy cover divide the work (entry, open question 8).
