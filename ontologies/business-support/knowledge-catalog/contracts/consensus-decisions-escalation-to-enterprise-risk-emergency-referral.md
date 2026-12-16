---
id: bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/enterprise-risk
  carries: Referral of a possible emergency, to Enterprise risk
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-decisions-escalation, mgmt:subdomain/enterprise-risk, mgmt:capability/emergency-declaration-and-coordination]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/escalation-to-management-team, bss:catalog/contract/escalation-to-management-team, mgmt:catalog/contract/emergency-declaration-and-coordination, mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-060), ontologies/management/domain-models/reviews/open-register-5/register-business-support.md (W row bss5-022)]
---

# Consensus decisions & escalation to Enterprise risk, emergency referral: cross-domain contract

Promises Enterprise risk (Management Team) that the Business Support Team refers to it an issue of the team that crosses teams or cannot wait for consensus, and declares and leads no such emergency itself. Promises the team that the Management Team, not the team, decides whether an emergency is declared. Written for the fifth open register (W row bss5-022); draft.

## Context-map link realized

- Business Support Team context map, Management Team table: "Consensus decisions & escalation | Referral of a possible emergency, to Enterprise risk".
- Management Team context map: "Consensus decisions & escalation | Enterprise risk | Referral of a possible emergency | Decided 7 December 2026 (Risk & Compliance 2)".

The row is one-way. The Product and Technical Teams' rows also carry the declaration and coordination back ([`enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md)); this row does not, so nothing comes back on it (open question 1). A security incident is referred from Security operations & incident response on its own row, not here.

## Owner

Consensus decisions & escalation (Business Support Team, Team Management) owns what is exposed: the referral. Enterprise risk (Management Team) receives it and owns the decision whether to declare an emergency (`mgmt:capability/emergency-declaration-and-coordination`). (A subdomain says where the responsibility lives; the roles are named under Permitted interactions.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The emergency referral | That the Business Support Team has an issue that crosses teams or cannot wait for consensus, and what is known of it; a risk found between quarterly risk reports that cannot wait for the next report included (fourth open register, bss4-060). *Proposed:* Event `bss:event/escalation-to-management-team/emergency-referred` (a Proposal, named by `bss-team-management`) | depends on the matter | When the team refers the issue (`bss:operation/escalation-to-management-team/hand-over-emergency-referral`) |

## Required

None on this row. Whether the team learns of a declaration, and how, is open (open question 1).

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative. It is not an approval gate on the team's routine work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Business Support Team); the Business Support consensus steward (`bss:role/bss-consensus-steward`) sends it | Refer an issue that crosses teams or cannot wait for consensus | Declare or lead an emergency that crosses teams (escalation contract, guarantee 7); refer a security incident here |
| Enterprise risk (Management Team) | Declare or decline an emergency (the Continuity and emergency coordinator), coordinate it and record the binding decisions, which the CEO or the CTO takes by the emergency's domain | Treat the referral as the team's own consensus decision |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Emergency referral | Management Team | As used on the Product and Technical Teams' rows; not yet in the Business Support glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team is asked to declare or lead an emergency that crosses teams | `bss.declined.own-cross-team-emergency-not-led-by-team` | Nothing is declared by the team; the issue is referred |
| *Proposed.* What makes an issue one that cannot wait for consensus is not defined | `bss.undecided.own-emergency-referral-route` | Open (escalation contract, open question 2) |

## Links

- Capability contract on this side: [`escalation-to-management-team.md`](escalation-to-management-team.md), guarantee 7; Management Team side: `mgmt:capability/emergency-declaration-and-coordination` ([contract](../../../management/knowledge-catalog/contracts/emergency-declaration-and-coordination.md)).
- Decisions: Risk & Compliance 2 (7 December 2026); bss4-060 (fourth open register); W row bss5-022 (fifth open register).

## Open questions

1. Whether the declaration and coordination come back to the Business Support Team on this row, as on the Product and Technical Teams' rows; the row is drawn one-way.
2. What makes an issue one that "cannot wait for consensus", and who in the team may refer it besides the consensus steward (escalation contract, open question 2).
3. Enterprise risk adds the `consumes` entry for `bss:event/escalation-to-management-team/emergency-referred` on `mgmt:operation/emergency-declaration-and-coordination/record-emergency-declaration`, as for the other teams' referrals.
