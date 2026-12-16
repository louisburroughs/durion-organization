---
id: pt:catalog/contract/team-rebuild-cooperation
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/team-rebuild-cooperation
graph_nodes: [pt:capability/team-rebuild-cooperation]
sources:
  - pt:catalog/capability/team-rebuild-cooperation
  - pt:catalog/specification/team-rebuild-cooperation
  - pt:catalog/policy/team-selects-its-own-members
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 5)
---

# Team rebuild cooperation: capability contract

Promises Product portfolio management (Management Team) that, while it forms a team's first members or rebuilds a team, the team's side reaches it and the team chooses nobody through this capability; and promises the team that formed members are passed on to onboarding and TMLU negotiation and that, once membership has returned, its membership decisions are its own. It sits in **Membership & hiring** (Product Team, Management domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Notice of the formation or rebuild | That Product portfolio management is forming the team's first members or rebuilding the team | Product portfolio management, Management Team (`mgmt:capability/venture-establishment`, `mgmt:capability/product-team-rebuilding`). Carried by the context-map row "Notice that Product portfolio management is forming the team's first members or rebuilding the team" (The Board, 13 December 2026, contract-table review G1-104, G1-105) | no | always |
| The team's remaining membership | Who remains in the team and which responsibilities are held or left uncovered | Membership & hiring and Responsibilities & TMLUs (the team's own) | yes; held in the team's own records | when a team is rebuilt |
| The product's continuity needs | What the product needs to stay supported during the rebuild | Product succession & continuity (Continuity steward) | no | when a team is rebuilt |
| The formed members | The identity and published role of each person chosen, once the joining is recorded | Product portfolio management, Management Team, on the context-map row "Each formed member who has joined the team" (The Board, 13 December 2026) | yes; held in Human Resources (Management Team), and in Membership & hiring once the person has joined | always |
| The return of membership decisions | That membership decisions have passed back to the team: the team can reach consensus and the formed members' TMLUs are agreed (Strategy & Governance 12 and 4) | Product portfolio management, Management Team, as the notice on the context-map row "Notice that the formation or rebuild has ended" (The Board, 13 December 2026). Who judges that the test is met is Open (open question 3) | no | to end the capability |
| A remaining member's objection | A remaining member's objection, with reasons, to a person proposed to join | The remaining members (the team's own) | yes; held in the team's own records, and in Product portfolio management once given | when a member objects in a rebuild (steward survey, Management 5) |
| The answer to an objection | Product portfolio management's answer on record to each objection | Product portfolio management, Management Team. Carried by the two-way context-map row "Members' objections to a rebuild, with reasons; answers on record" | yes | for each objection made |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The team's account for the rebuild | The team's remaining membership and the product's continuity needs | Portfolio steward, Product portfolio management, Management Team, on the context-map row "The team's account for a rebuild", sent from Membership & hiring (The Board, 13 December 2026); no member is named unless the account cannot be given otherwise | yes; held in the team's own records, and in Product portfolio management once given |
| Members' objections | Each remaining member's objection, with reasons, to a person proposed to join | Portfolio steward, Product portfolio management, Management Team. Carried by the two-way context-map row "Members' objections to a rebuild, with reasons; answers on record" | yes |
| New members | That a formed member has joined the team | Responsibilities & TMLUs (context map, "new members"); New member onboarding, in Membership & hiring | yes; held in Membership & hiring |
| Membership back in the team's hands | That the team holds its own membership again | Membership & hiring (the team) | no |

## Preconditions

1. Product portfolio management is forming the team's first members or rebuilding the team (specification, scenarios 1 and 2; Product Team domain map, Decisions from review; made true by `mgmt:capability/venture-establishment` or `mgmt:capability/product-team-rebuilding`).
2. To pass a formed member on: the person has joined the team and the joining is recorded (scenario "Formed members negotiate their commitments with the team"; capability entry of New member onboarding, Starts when).
3. To record membership as back in the team's hands: Product portfolio management has returned membership decisions to the team (scenario "After membership has returned to the team, the team chooses its own members"). What shows this is Open (open question 3).

## Guarantees

1. During a formation or a rebuild the members are chosen in Product portfolio management; this capability never selects a member (scenarios "The members of a team being rebuilt are chosen in Product portfolio management" and "The first members of a new team are formed in Product portfolio management").
2. When a team is rebuilt, what the team knows of its remaining membership and the product's continuity needs reaches the Portfolio steward (scenario "The members of a team being rebuilt are chosen in Product portfolio management").
3. A formed member who has joined is passed on to New member onboarding and to Responsibilities & TMLUs; this capability sets no commitment and holds no TMLU (scenario "Formed members negotiate their commitments with the team").
4. Once membership decisions have returned to the team, the team selects its own members by consensus and they are not chosen in Product portfolio management (scenario "After membership has returned to the team, the team chooses its own members"). The capability promises nothing about when the return happens.
5. It never ends a person's employment (capability entry, Rules it depends on; no scenario).
6. In a rebuild, each remaining member's objection, with reasons, reaches Product portfolio management, and the team receives an answer on record to each; Product portfolio management still decides, and an objection does not stop the choice (scenario "The remaining members are consulted and may object with reasons"; steward survey, Management 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Cooperation is asked for and Product portfolio management is not forming or rebuilding the team | `pt.not-ready.team-formation-or-rebuild-not-under-way` | Nothing is recorded or passed on; the team's membership stays its own | Use the team's own Member selection and hiring or Technical Team member selection |
| The capability is asked to choose a member during a formation or a rebuild | `pt.not-permitted.member-choice-in-portfolio-management` | No member is selected here (guarantee 1) | Take the matter to Product portfolio management (Management Team) |
| A formed member is to be passed on and the person's joining the team is not recorded | `pt.not-ready.member-arrival-not-recorded` | Nobody is passed on (precondition 2) | Record that the member has joined, then start again |
| *Proposed.* Membership is to be recorded as back in the team's hands, and no rule says what shows that it is | `pt.undecided.membership-return-point` | Open: the point of return is not defined | Stop and raise the open question (open question 3) |
| *Proposed.* The team's side is needed and the team has no members yet, or too few to hold its roles or reach consensus | `pt.undecided.team-side-without-members` | Open: no source says who holds the team's side | Stop and raise the open question (open question 4) |

## Rules enforced

- `pt:catalog/policy/team-selects-its-own-members`: guarantee 4 (what returns to the team).
- `pt:catalog/invariant/consensus-not-voting`: guarantee 4 (how the team then decides).
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 3.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- Guarantee 6 rests on the steward survey decision Management 5 (7 December 2026); no policy states it yet.
- Precondition 1 and guarantee 1 rest on the decision "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? Product portfolio management" (Product Team and Management domain maps, Decisions from review); no policy or invariant in a catalog states it yet.

## Related capabilities

All in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/product-team-rebuilding` | triggers | `pt:capability/team-rebuild-cooperation` | Precondition 1: the trigger of `pt:journey/team-rebuild` is Product portfolio management rebuilding the team (Decided by The Board, 13 December 2026 (contract-table review, graph-change)) |
| `mgmt:capability/venture-establishment` | triggers | `pt:capability/team-rebuild-cooperation` | Precondition 1: the same trigger, for a new team's first members (Decided by The Board, 13 December 2026 (contract-table review, graph-change)) |
| `pt:capability/team-rebuild-cooperation` | precedes | `pt:capability/member-selection-and-hiring` | Guarantee 4: the team's own selection and hiring resume after the return (`mgmt:journey/product-team-rebuild`, stage 7). Whether it also runs during the rebuild is open (open question 5), so not `requires` |
| `pt:capability/team-rebuild-cooperation` | precedes | `pt:capability/technical-team-member-selection` | Stage 1 before stage 5 of `bss:journey/new-team-hiring-readiness`; mere order |
| `pt:capability/team-rebuild-cooperation` | precedes | `pt:capability/new-member-onboarding` | Guarantee 3: formed members are passed on to onboarding (`pt:journey/team-rebuild`, stages 1 and 2) |
| `pt:capability/team-rebuild-cooperation` | precedes | `pt:capability/tmlu-negotiation` | Guarantee 3: formed members negotiate their TMLU in Responsibilities & TMLUs (scenario "Formed members negotiate their commitments with the team") |

## Links

- Capability entry: [`../capabilities/team-rebuild-cooperation.md`](../capabilities/team-rebuild-cooperation.md)
- Specification: [`../specifications/team-rebuild-cooperation.feature`](../specifications/team-rebuild-cooperation.feature)
- Rules: [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Product Team domain map and Management domain map, Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"
- Cross-domain contracts it relies on: none. Context-map rows now link Membership & hiring and Product portfolio management (the start notice, the objections, the team's account, the formed members and the end notice), but no cross-domain contract is written for them yet (open question 1). The Management Team's side is `mgmt:catalog/contract/product-team-rebuilding` and `mgmt:catalog/contract/venture-establishment`, written in the same run.

## Open questions

1. The notice of a formation or rebuild now has a context-map row (The Board, 13 December 2026), and objections and answers travel on the two-way objections row. The team's account, the formed members and the end notice got their rows on the same day (The Board, 13 December 2026). The return of membership travels as the end notice. Still open: no cross-domain contract is written for these rows, and no agreed message tells Business Support that a team is being established or rebuilt (gap on stage 1 of `bss:journey/new-team-hiring-readiness`).
2. Settled; no longer open: the remaining members are consulted and may object with reasons; Product portfolio management answers each objection on record and decides (guarantee 6; steward survey, Management 5). The objections and answers travel on the two-way context-map row "Members' objections to a rebuild, with reasons; answers on record".
3. The test for the return is recorded (the team can reach consensus and the formed members' TMLUs are agreed; Strategy & Governance 12 and 4) and the notice that shows it has a context-map row (The Board, 13 December 2026). Who judges that the test is met is not defined (gaps in `pt:journey/team-rebuild`, stage 4, and `mgmt:journey/product-team-rebuild`, stage 7).
4. Who holds the team's side when a new team has no members yet or most have left, and who makes hiring decisions before a new team has enough members to reach consensus (gap on stage 5 of `bss:journey/new-team-hiring-readiness`).
5. Whether the team's own selection and hiring run while a formation or a rebuild is under way: the Management capability chooses members "until the team can select and hire for itself again"; the Business Support journey has the team make its own hiring decisions meanwhile.
6. What the team's account holds about named members who remain, and what Product portfolio management may keep of it, is not recorded. No legal point is stated here; US federal and state law (states not listed) and Canadian law on employee personal information would bear on it and no source is in the RAG.
7. What happens when a person chosen does not join, and what "lost most of its people" means, are not recorded.
8. Guarantee 5 has no scenario.
