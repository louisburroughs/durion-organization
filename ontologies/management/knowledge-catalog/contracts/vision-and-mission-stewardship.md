---
id: mgmt:catalog/contract/vision-and-mission-stewardship
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/vision-and-mission-stewardship
graph_nodes: [mgmt:capability/vision-and-mission-stewardship]
sources:
  - mgmt:catalog/capability/vision-and-mission-stewardship
  - mgmt:catalog/specification/vision-and-mission-stewardship
  - mgmt:catalog/contract/strategic-theme-setting
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Vision and mission stewardship: capability contract

Promises those who draft, communicate and oversee the corporate strategy one current vision and mission, decided by people and never a draft, and a report of where drafted themes and goals align with them.

Decided (steward survey decisions, Strategy & Governance 2): the vision and mission fold into theme setting. They are decided with the themes and goals by the Management Team's consensus, and the board does not approve them (Strategy & Governance 1). This contract stands until the graph folds the capability into Strategic theme setting; its decision input is then that capability's.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proposed vision or mission, or a change | A draft; never the vision and mission | Strategy (Chief executive officer; Chief technology officer for the technology side) | no | when they are formulated or revised |
| The decision on the vision and mission | That the Management Team has decided them by consensus, with the themes and goals (Strategy & Governance 1 and 2) | Consensus decisions & escalation (Management Team) | no | before a vision and mission stand |
| Drafted themes and goals | A draft of the corporate themes and goals | Strategy (`mgmt:capability/strategic-theme-setting`) | no | for the alignment check |
| Decision rights and approvals | The authority within which strategy is set: Management Team consensus; the vision and mission are not in the board's reserved set (Strategy & Governance 1) | Governance | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The vision and mission that stand | The corporation's current vision and mission | Strategy (`mgmt:capability/strategic-theme-setting`); Brand & corporate communications (wording and communication); Governance (submission to the board for oversight; the board does not approve them) | no |
| The alignment report | Where drafted themes and goals align with the vision and mission and where they do not | Strategy (`mgmt:capability/strategic-theme-setting`) | no |

All three receiving subdomains are in the Strategy & Governance domain (shared kernel). No row carries the vision and mission beyond it (open question 1).

## Preconditions

1. For a vision and mission to stand: the Management Team has decided them by consensus, with the themes and goals; a draft is not enough ("A draft is not the vision and mission"; Strategy & Governance 1 and 2).
2. For the alignment check: a vision and mission stand and themes and goals have been drafted ("The themes and goals are checked against the vision and mission").

## Guarantees

1. When the strategy is renewed the vision and mission are reviewed, and the current ones are at hand for the drafting of the themes and goals ("The vision and mission are reviewed when the strategy is renewed").
2. A draft is never given, passed on or communicated as the vision and mission ("A draft is not the vision and mission").
3. Drafted themes and goals are checked against the vision and mission, and the result is reported to the drafting; the choice of themes and goals remains the Management Team's ("The themes and goals are checked against the vision and mission").
4. The vision and mission pass to Brand & corporate communications for wording and communication; the capability communicates nothing outside the company itself ("The vision and mission are communicated by Brand & corporate communications").

## Error behaviour

All codes below are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The vision and mission are asked for and none stand | `mgmt.not-found.vision-and-mission-not-set` | Nothing is returned as the vision and mission; no draft is returned in their place | Ask that they be formulated. *Proposed:* Open: what drafting of themes does meanwhile |
| A draft is to stand, be passed on or be communicated and the people accountable have not decided it | `mgmt.not-ready.vision-and-mission-not-decided` | The vision and mission that stand, if any, stay as they are (guarantee 2) | Take the draft to the decision |
| An alignment check is asked for and no themes and goals have been drafted | `mgmt.not-ready.no-draft-themes-to-align` | Nothing is reported as aligned | Draft the themes and goals first |
| The vision and mission are to be communicated outside the company by this capability | `mgmt.not-permitted.vision-and-mission-communicated-outside-communications` | Nothing is communicated (guarantee 4) | Pass them to Brand & corporate communications |
| *Proposed.* Drafted themes and goals do not align with the vision and mission | `mgmt.undecided.themes-not-aligned-with-vision-and-mission` | The report says where they do not align (guarantee 3). Open: what follows | Stop and raise the open question (entry, open question 3) |
| *Proposed.* The vision or mission is changed while themes, goals or communications rest on it | `mgmt.undecided.vision-and-mission-changed-while-relied-on` | The changed vision and mission pass on as in guarantee 4. Open: what happens to what rested on the old ones | Stop and raise the open question |

## Rules enforced

No catalog policy or invariant exists for this capability.

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: guarantee 4, as far as outside communication goes.
- Guarantee 3 upholds the Strategic theme setting contract (the choice remains the Management Team's).

## Related capabilities

Edges to capabilities of `mgmt:journey/corporate-strategy-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Vision and mission stewardship | precedes | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Stage 4 before stage 5: the current vision and mission are at hand for the drafting (guarantee 1). Mere order: theme setting's contract has no precondition on them |
| Vision and mission stewardship | precedes | Board reporting (`mgmt:capability/board-reporting`) | Stage 4 before stage 6: the graph has Governance as destination of "their submission to the board for oversight and approval". Mere order: the board oversees and does not approve (Strategy & Governance 1) |
| Vision and mission stewardship | precedes | Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | Stage 4 before stage 8: the graph has Brand & corporate communications communicate the vision and mission inside the company (guarantee 4) |

## Links

- Capability entry: [`../capabilities/vision-and-mission-stewardship.md`](../capabilities/vision-and-mission-stewardship.md)
- Specification: [`../specifications/vision-and-mission-stewardship.feature`](../specifications/vision-and-mission-stewardship.feature)
- Rules: none of its own; [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md)
- Decisions: Strategy & Governance 1 (Management Team consensus; the board oversees) and 2 (the vision and mission fold into theme setting). Management domain map, Decisions from review, "How do the executives fit a Management Team that decides by consensus?" bears on who decides.
- Cross-domain contracts it relies on: none. Every hand-over stays inside the Strategy & Governance domain.

## Open questions

1. The journey's outcome publishes the vision and mission "to every team and to Capital planning"; no context-map row carries them out of the domain. Reported as hand-overs with no row; no cross-domain contract was written.
2. *Settled* (Strategy & Governance 1 and 2): the vision and mission fold into Strategic theme setting and are decided by Management Team consensus. Folding the capability into Strategic theme setting is a graph change, listed in the notes; until it is made this contract stands.
3. The alignment check runs on drafted themes and goals (stage 5), after the review at stage 4; the journey shows the capability at stage 4 only.
4. "Vision" and "mission" are in no glossary.
