---
id: tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-research-experiments
  to: mgmt:subdomain/strategy
  carries: "Request for the Management Team's agreement to a research partnership, to Strategy; the agreement, or the refusal with its reason, back (Q-084)"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technology-research-experiments, mgmt:subdomain/strategy]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/decisions-steward-survey.md, tech:catalog/capability/research-partnership-coordination, tech:catalog/contract/research-partnership-coordination, tech:catalog/specification/research-partnership-coordination, mgmt:catalog/contract/strategic-partnership-planning, ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md, bss:catalog/contract/signature-routing]
---

# Technology research & experiments to Strategy, agreement to a research partnership: cross-domain contract

Promises the Management Team that a request for its agreement to a research partnership names the partner as an organisation only, states the research question and what would be shared, and runs nothing in production; and promises the Technical Team that the Management Team's answer, an agreement by consensus or a refusal with its reason, comes back on the same row. Nothing is shared with a partner before the agreement (Talent Development 11).

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Technology research & experiments | Request for the Management Team's agreement to a research partnership, to Strategy; the agreement, or the refusal with its reason, back (Q-084) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Strategy | Request for the Management Team's agreement to a research partnership, from Technology research & experiments; the agreement, or the refusal with its reason, back (Q-084; fourth open register, mgmt4-052) | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word the same two facts. The wording of the request is the one agreed in the fourth open register (mgmt4-052, settled by consent, 11 December 2026).

## Owner

Technology research & experiments (Technical Team, Experimentation & Innovation) owns the meaning of the request. Strategy (Management Team, Strategy & Governance) owns the Management Team's answer, agreed by consensus and recorded in Strategic partnership planning (Q-084). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/research-partnership-coordination` (operation `request-partnership-agreement`). Receiving capability: `mgmt:capability/strategic-partnership-planning` (input "Request for the Management Team's agreement to a research partnership").

Roles, as The Board answered (fourth open register, 11 December 2026): the Technology researcher (`tech:role/technology-researcher`) sends the request; on the Management side the Chief technology officer (`mgmt:role/chief-technology-officer`) puts the request to the Management Team and records its answer (R-11). The agreement itself is the Management Team's consensus.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Request for the Management Team's agreement to a research partnership | The partner organisation (no person at the partner), the shared research question and the agenda item it serves, why a partner is needed, the kinds of material that would be shared, and a statement that nothing runs in production | no (the partner is named as an organisation only; a person at the partner stays in Technology research & experiments) | Once a research partnership is recorded and before anything is shared with the partner (capability contract, precondition 3) |

Event: `tech:event/research-partnership-coordination/partnership-agreement-requested` (mgmt4-052).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Management Team's answer on a research partnership | That the Management Team agreed to the partnership by consensus, or refused it with its reason | no | Before anything is shared with the partner (Talent Development 11) |

Event: `mgmt:event/strategic-partnership-planning/research-partnership-decided` (mgmt4-052; named by the Management side).

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team, with the answer back. The agreement is the Management Team's reserved decision on a partnership (Q-084), not a routine approval gate on the team's research: the research agenda and the experiments stay the Technical Team's.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technology research & experiments | Send the request for a recorded partnership; read the answer; share nothing with the partner until the answer is an agreement and a research agreement exists | Name a person at the partner in the request; send anything to the partner on the strength of the request alone; *Proposed:* treat a refusal as open to override inside the team |
| Strategy (Management Team) | Agree by Management Team consensus, or refuse with its reason; record the answer in Strategic partnership planning | Set the team's research agenda; draft or sign the research agreement (drafted in Contract support, Business Support Team; with no purchase it is signed by the Management Team, C-02 A; where Durion pays, by the purchase rule, `bss:catalog/contract/signature-routing`, guarantee 15); run the joint research |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Research partnership | Technical Team | In the Technical glossary (draft). Whether the Management glossary holds the term is not checked here |
| Research partner | Technical Team | A university or member of the research community (capability contract, precondition 2) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Something is to be shared with the partner and the Management Team has not agreed, or has refused | `tech.not-ready.research-partnership-not-agreed` (existing) | Technology research & experiments shares nothing and waits for the answer, or *Proposed:* closes the partnership |
| *Proposed.* A request is about a partnership that is not recorded | `tech.not-found.research-partnership-not-found` (existing) | Records the partnership first |
| *Proposed.* The request is to be sent for a party that is not a university or member of the research community | `tech.declined.not-a-research-partner` (existing) | Goes to Technology scouting or Component sourcing instead |

## Links

- Capability contracts on each side: [`research-partnership-coordination.md`](research-partnership-coordination.md); Management Team: [`strategic-partnership-planning`](../../../management/knowledge-catalog/contracts/strategic-partnership-planning.md).
- Specifications: [`../specifications/research-partnership-coordination.feature`](../specifications/research-partnership-coordination.feature)
- Decisions: Q-084 (confirmed by The Board, 10 December 2026; Technical and Management `decisions-steward-survey.md`); Talent Development 11; fourth open register, mgmt4-052 (settled by consent), R-10 and R-11 (The Board, 11 December 2026).

## Open questions

1. The Management map's row names the Technical Team and Strategy; the sending subdomain is taken from the Technical map.
2. Whether the Management Team's answer has a time limit is not recorded.
3. Agreed by `mgmt-strategy-governance` (round 6): the Management side matches `strategic-partnership-planning`, input and output on this row. The Management side now lists both events in `strategic-partnership-planning.yaml` (it consumes `tech:event/research-partnership-coordination/partnership-agreement-requested` and emits `mgmt:event/strategic-partnership-planning/research-partnership-decided` on this contract; mgmt5-073, fifth open register, 11 December 2026), so the event names are settled on both sides.
