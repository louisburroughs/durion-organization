---
id: mgmt:catalog/contract/governance-to-employment-separation-complaints-about-management-team-members
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: mgmt:subdomain/employment-separation
  carries: "Complaints about Management Team members, for investigation"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - mgmt:subdomain/employment-separation
  - mgmt:capability/management-member-complaint-intake
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Employment & separation, "Complaints about Management Team members, for investigation")
  - ontologies/management/domain-models/domain-map.md (Governance and Employment & separation rows; Decisions from review on complaints about Management Team members)
  - mgmt:catalog/capability/management-member-complaint-intake
  - mgmt:catalog/specification/management-member-complaint-intake
  - mgmt:catalog/contract/management-member-complaint-intake
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 14)
---

# Complaints about Management Team members, to Employment & separation: cross-domain contract

A complaint received in Governance about a Management Team member below C-level is passed to Employment & separation for investigation. Nothing is promised about the investigation or its outcome, and no complaint about a C-level executive is passed on this link.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Employment & separation | Complaints about Management Team members, for investigation | Intake sits in Governance and investigation in Employment & separation, unless the complaint is about a C-level executive |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team, in different domains (Strategy & Governance; Human Resources).

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the complaint as received and its routing. Employment & separation (Human Resources domain) is its customer for this link and owns the investigation. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/management-member-complaint-intake` (graph edge to Employment & separation, "investigation of complaints about Management Team members other than C-level executives, by default").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A complaint about a Management Team member below C-level | The complaint as received: that it is raised, what it is about, the member it concerns. Open: what else it holds (intake contract, open question 2) | yes (held in Governance until passed on; in Employment & separation for the investigation) | Once its receipt is recorded and its route is to Employment & separation (intake contract, guarantee 1) |
| Who decides its outcome | The C-level executives, from the executive decision list | no | With the complaint |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed back from Employment & separation on this link | Open (open question 2) | no | Open |

The findings of the investigation go to the C-level executives (`mgmt:journey/management-member-complaint-investigation`, stage 5), not back over this link.

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Pass a received complaint about a member below C-level, naming the C-level executives as deciders | Pass a complaint about a C-level executive, a complaint about several members some of whom are at C-level, a report about Governance itself or a complaint about someone working in Governance, or a complaint about someone who is not a Management Team member (Strategy & Governance 14); take part in or decide the investigation through this link |
| Employment & separation | Investigate the complaint, with nobody investigating a complaint about themselves | Take a decision on the outcome on this link's account; send the complaint to the Management Team's consensus |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Complaint about a Management Team member | Management (proposed with this contract) | Received in Governance; a report about Governance itself is not one |
| C-level executive | Management | To start, the CEO and the CTO; the board sets the roles |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The complaint is about a C-level executive | `mgmt.not-permitted.c-level-complaint-outside-board` | Nothing is received on this link; the board handles it |
| A complaint is to be passed and its receipt is not recorded in Governance | `mgmt.not-ready.management-member-complaint-not-received` | Nothing is received; waits |
| *Proposed.* The person who raised the complaint withdraws it after it is passed | `mgmt.undecided.management-member-complaint-withdrawn` | Stop and raise the open question |

## Links

- Capability contracts on each side: Governance: [`management-member-complaint-intake`](management-member-complaint-intake.md). Employment & separation: [`complaint-investigation`](complaint-investigation.md).
- Specifications: [`../specifications/management-member-complaint-intake.feature`](../specifications/management-member-complaint-intake.feature)
- Rules: [`../policies/complaints-about-management-team-members-received-in-governance.md`](../policies/complaints-about-management-team-members-received-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who handles a complaint about a Management Team member?", "Where does investigating a complaint about a Management Team member sit?", "Can a Management Team member's complaint be investigated from inside?".

## Open questions

1. What a complaint holds when it crosses (intake contract, open question 2), and so the minimum Employment & separation receives.
2. Whether Employment & separation sends anything back on this link (for example that the investigation has started); nothing records it.
3. The row says "unless the complaint is about a C-level executive"; the domain map says investigation sits in Employment & separation "by default". Whether any other complaint is investigated elsewhere is not recorded.
4. How long the complaint stays in Governance once passed on is not recorded.
