---
id: tech:catalog/contract/conduct-and-conflict-of-interest-application
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/conduct-and-conflict-of-interest-application
graph_nodes: [tech:capability/conduct-and-conflict-of-interest-application]
sources:
  - tech:catalog/capability/conduct-and-conflict-of-interest-application
  - tech:catalog/specification/conduct-and-conflict-of-interest-application
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/common-member-selection
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Board answer 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-012)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
---

# Conduct and conflict-of-interest application: capability contract

Promises the Technical Team's members that, in a matter the team decides by consensus, a member's declared interest is known to the team before it decides, that a member stands aside where the conflict-of-interest rule requires it, and that the code and the rule applied are the ones Governance sets. It sits in **Consensus decisions & escalation** (Technical Team, Team Management domain) and is used at stage 6 of `tech:journey/member-hiring`, alongside the selection. It fills no slot of the common shape: it is a capability the team adds to the selection stage (the journey's `props.deviations`; deliberate difference, Management domain map, Decisions from review, 5 December 2026). The grouping of inputs and outputs is *Proposed*.

The content of the code and of the rule is not in a catalog. Wherever this contract would need it, it says Open.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The code of conduct and the conflict-of-interest rule | The code and the rule the team applies; content not in a catalog | Governance, Management Team (Technical Team context map, "Code of conduct and conflict-of-interest rule", into the Technical Team) | no | always |
| The matter under decision | Which matter is before the team for a consensus decision; in hiring, the selection for a vacancy | Consensus decisions & escalation (Consensus decision-making); in hiring, Membership & hiring (Member selection) | depends on the matter; yes in hiring (it names candidates), held in Membership & hiring | always |
| A member's declaration | That a member has an interest in the matter, and of what kind | The member, personally | yes; *Proposed:* held in Consensus decisions & escalation, the team's own records | when a member has an interest |
| That the member stands aside | That the member takes no part in the decision | The member, personally | yes; held as above | when the member has declared an interest (guarantee 8; Board answer 9) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The declared interests in the matter | Which members have declared an interest in the matter | The team's members; Consensus facilitator | yes; held in Consensus decisions & escalation |
| Who has stood aside | Which members take no part in the decision | Consensus decisions & escalation (Consensus decision-making); in hiring also Membership & hiring (Member selection) | yes; held as above |
| That no interest was declared | A fact about the matter | Consensus facilitator | no |
| *Proposed.* A conduct complaint | Open: what is passed on, and by whom | Employment & separation, Management Team (graph, "intake of conduct complaints"). No context-map row (open question 3) | yes |

## Preconditions

1. A matter is before the Technical Team for a consensus decision (specification, every scenario; made true by `tech:capability/consensus-decision-making`; in hiring, by `tech:capability/member-selection` at stage 6).
2. The code of conduct and the conflict-of-interest rule that Governance sets have reached the team (scenario "The team applies the code and the rule that Governance sets"; context-map row "Code of conduct and conflict-of-interest rule"; made true by `mgmt:capability/code-of-conduct-stewardship` and `mgmt:capability/conflict-of-interest-rule-setting`). Neither is in a catalog: see Error behaviour.
3. For standing aside: the member has declared the interest (scenario "A member stands aside where the rule requires it"; `tech:journey/conflict-of-interest-declaration`, stage 1 before stage 2).

## Guarantees

1. The code and the rule applied are the ones Governance sets; the team sets none of its own ("The team applies the code and the rule that Governance sets"; Management domain map, Decisions from review).
2. A declared interest is known to the team before it deliberates on the matter; in hiring, before it selects ("A member declares an interest in a matter the team is deciding"; "An interest in a candidate is declared when the team selects a new member").
3. Where the rule requires a member to stand aside and the member does, the decision is completed without that member, and it is still reached by consensus, never by a vote ("A member stands aside where the rule requires it"; `pt:catalog/invariant/consensus-not-voting`). Outside a selection, until Governance's rule exists, a member who declares an interest stands aside under the one shape of guarantee 8 (Board answer 9: Technical Team Management 8 is superseded by Management Team Management 10); what counts as an interest stays open (open question 1).
4. Declaring an interest and standing aside are the member's own acts: nobody, and no AI agent, declares or stands aside for a member ("No AI agent declares an interest or stands aside for a member").
5. It never decides the matter, and in hiring it never selects, ranks or rejects a candidate: the decision stays with the team's consensus and the selection stays the team's own ("An interest in a candidate is declared when the team selects a new member"; entry, Ends when).
6. It never investigates a conduct complaint and never decides its outcome: both sit in Human Resources, mainly Employment & separation (entry, Exceptions; Management domain map, Decisions from review; no scenario).
7. In a selection, until Governance's conflict-of-interest rule is recorded, a member who declares an interest stands aside and the other members select; if too few remain to reach consensus, the matter goes to Business Support's consensus facilitation, then to the Management Team, whose decision is input that returns the matter to the team, which must then agree itself ("Until Governance's rule is recorded, a member who declares an interest in a selection stands aside"; "Too few members remain to select after standing aside"; Team Management 7).
8. The shape is the same as the Management Team's decision conflict handling: anyone may raise a stake, the member declares it and stands aside, and the handling is judged and recorded only if the stake is disputed; a disputed stake goes to Governance's intake ("Anyone may raise a member's interest; the member declares it and stands aside"; "Handling of a stake is judged and recorded only if the stake is disputed"; "A disputed stake goes to Governance's intake"; Management steward survey, Team Management 10 and Team Management 9 as amended; open register 2, tech2-012; the rule itself is Governance's). Every team uses this one shape until Governance's rule exists: Technical Team Management 8 (each team keeps its own shape) is superseded by Management Team Management 10 (Board answer 9).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). After open register 2 (tech2-012; Board answer 9) no undecided code is raised for a declared or raised interest: the one shape of guarantee 8 applies. `tech.not-ready.too-few-members-to-decide` is a *Proposal* (tech2-034).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A declaration or a standing-aside is offered and no matter is before the team for a consensus decision | `tech.not-ready.no-matter-under-decision` | Nothing is recorded | Bring the matter to the team's consensus decision first (Consensus decision-making) |
| The code of conduct or the conflict-of-interest rule has not reached the team | `tech.not-found.conduct-code-or-rule-not-available` | Nothing is applied; the team makes up no rule of its own (guarantee 1) | Ask Governance (Management Team) for the code and the rule |
| A member has declared an interest in a matter other than a selection (in a selection, guarantee 7 applies) | No code: no refusal arises | The member stands aside and the others decide, under the one shape every team uses until Governance's rule exists (guarantee 8; Board answer 9); a disputed stake goes to Governance's intake (Management Team Management 9, amended) | The member may give facts when asked, then leaves the discussion and takes no part in consensus (P-40). What counts as an interest waits on Governance's conflict-of-interest rule (open question 1) |
| A standing-aside is recorded for a member who has declared no interest | `tech.not-ready.interest-not-declared` | Nobody is recorded as having stood aside | The member declares the interest first |
| A declaration or a standing-aside is made by an AI agent, or by anyone other than the member concerned | `tech.not-permitted.declaration-not-by-the-member` | Nothing is declared and nobody has stood aside (guarantee 4) | The member acts personally |
| An interest of a member is raised by someone else and the member has not declared it | No code: no refusal arises; anyone may raise the interest, the member declares it and stands aside (guarantee 8) | The handling is judged and recorded only if the stake is disputed; a disputed stake goes to Governance's intake (Management Team Management 9, amended) | The member declares the interest and stands aside (Management Team Management 10; open register 2, tech2-012) |
| *Proposed.* A conduct concern in the matter is to be passed on as a complaint | `tech.undecided.conduct-complaint-hand-over-not-defined` | Open: no context-map row carries it; this capability does not investigate it (guarantee 6) | Stop and raise the open question (open question 3). Complaint intake sits in Employment & separation, Management Team |
| So many members have stood aside from a selection that it cannot be completed | *Proposed:* `tech.not-ready.too-few-members-to-decide` (open register 2, tech2-034; *Proposal*, defined in `errors.md`) | The selection is not made; the matter goes to Business Support's consensus facilitation, then the Management Team, whose input on a hiring decision goes back to the team (guarantee 7; E-0 and E-2) | Take the failed-hiring route |
| *Proposed.* So many members have stood aside from a matter other than a selection that the decision cannot be completed, or an interest comes to light after the decision | Open: no code is defined | Open | Stop and raise the open question (entry, open question 5) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to the Technical Team): guarantee 3.
- Guarantees 1 and 6 and precondition 2 rest on decisions in the Management domain map ("Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; "Who owns employee relations ...?"); no policy or invariant in a catalog states them yet.
- Guarantee 4 rests on the specification's scenario "No AI agent declares an interest or stands aside for a member"; no rule in a catalog stands behind it.

## Related capabilities

Edges to capabilities of `tech:journey/member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/conduct-and-conflict-of-interest-application` | parallel_with | `tech:capability/member-selection` | Both at stage 6, "Selection of the new member": interests are declared while the team selects (precondition 1; guarantees 2 and 5; the journey's `props.deviations`, "used in this stage alongside the shape's") |

Not reported as an edge: in `tech:journey/team-consensus-decision` the declaration of interests (stage 2) comes before deliberation and consent (stage 3), which would read as this capability `precedes` `tech:capability/consensus-decision-making`. In the hiring journey consensus is also used at stage 3, before this capability, and that other journey has not been taken through phase 5; the order is left for the steward (open question 5).

## Links

- Capability entry: [`../capabilities/conduct-and-conflict-of-interest-application.md`](../capabilities/conduct-and-conflict-of-interest-application.md)
- Specification: [`../specifications/conduct-and-conflict-of-interest-application.feature`](../specifications/conduct-and-conflict-of-interest-application.feature)
- Rules: [consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; "Who owns employee relations: receiving conduct or wage complaints, investigating them, deciding outcomes short of termination and protecting people who report?"; (5 December 2026) the capabilities a team adds to a stage of the common shape are deliberate differences. Technical Team domain map, Decisions from review: "How does the Technical Team run itself?"
- Cross-domain contracts it relies on: none exists. The context-map row "Code of conduct and conflict-of-interest rule" (Governance out to the Technical Team) has no cross-domain contract; Governance owns what is exposed, so it would be written in the Management catalog (open question 2).
- Common versions it stands beside: [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md) and [Member selection (common)](../../../management/knowledge-catalog/contracts/common-member-selection.md), whose error rows for a personal stake stop on the same open question.

## Open questions

1. The content of the code of conduct and of the conflict-of-interest rule: what counts as an interest. A member who has stood aside may give facts when asked, then leaves the discussion and takes no part in consensus (P-40). Until it is recorded, every team uses the one shape (guarantee 8; Board answer 9): the member declares the interest and stands aside, and a disputed stake goes to Governance's intake.
2. No cross-domain contract carries the code and the rule from Governance to the team's Consensus decisions & escalation, although both context maps have the row. It is the Management Team's to write.
3. No context-map row carries a conduct complaint from Consensus decisions & escalation to Employment & separation; who decides that a concern has become a complaint, and what is passed on, are not recorded.
4. Where declarations and standings-aside are held, who may see them and for how long. *Proposed:* in the team's own records in Consensus decisions & escalation. In hiring they may bear on a candidate, whose applicant record sits in Business Support.
5. Whether declaring comes before every consensus decision as a step of its own, and how this capability is ordered against Consensus decision-making; what happens when too few members remain in a matter other than a selection, or when an interest comes to light after the decision. For a selection, guarantee 7 settles it until Governance's rule is recorded (Team Management 7).
6. Whether a candidate's tie to a member is asked of the candidate as well as declared by the member.
7. Which law, if any, bears on interests in a hiring decision: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province.
