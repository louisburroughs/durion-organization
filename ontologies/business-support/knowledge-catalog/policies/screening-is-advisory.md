---
id: bss:catalog/policy/screening-is-advisory
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/candidate-screening-support, bss:capability/preliminary-candidate-screening]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, mgmt:rag/organizational-operating-model]
---

# Screening is advisory: Business Support equips and hands back, the team decides

Draft. Not agreed until a steward approves it.

Preliminary screening of candidates is a service a team asks for. It filters candidates and hands the result back to the team that asked. It never makes, replaces or blocks the hiring decision: the team that asked makes it.

Three things follow from the recorded sources:

1. **At a team's request.** Screening is done only when a team asks for it.
2. **Preliminary.** The result is a filter for the team to use. Business Support does not select a candidate and does not reject one on the team's behalf.
3. **Not a gate.** A team does not need a screening, or any Business Support approval, to make its hiring decision. What a hire must fit are the corporate personnel and budget procedures, which belong to the Management Team (see Related rules).

## Where the rule is recorded

- Domain map, People Enablement: "People decisions stay with the Product Teams and the Management Team. Business Support equips them." (`ontologies/business-support/domain-models/domain-map.md`, "People Enablement")
- Domain map, Candidate screening support: "Preliminary filtering of candidates at a team's request; the team makes the hiring decision." (same file, subdomain table)
- Domain map, Scope decisions, "People enablement": "In scope, limited to training, materials, preliminary screening and finding recruiting partners. Hiring stays with the team that hires: a Product Team, or the Business Support, Technical or Management Team for its own members." (reworded 11 December 2026, bss4-037)
- Context map, Product Teams: "Every interface is a service they request or a published constraint with help to meet it. Hiring decisions, pricing within limits, customer relationships, marketing and analysis stay with the team." (`ontologies/business-support/domain-models/context-map.md`, section 4)
- Operating model (evidence, a working draft): Business Support "advises and the Product Team decides ... hiring decisions stay with the Product Teams and the Management Team", and enablers "do not acquire routine veto authority by providing expertise" (`mgmt:rag/organizational-operating-model`, "Business Support Team" and "Technical Team").

## Why it is a policy, not an invariant

It is a choice about how Durion divides people work between teams, recorded in a domain map that is itself `status: draft`. It could be changed by a decision. It is classified `application-policy`.

## Scope

Every team that asks: a Product Team, or the Business Support, Technical or Management Team for its own members. The domain map's scope decision says "Hiring stays with the team that hires" and that every team asks for screening and training the same way (third open register, bss3-028; reworded in the fourth, bss4-037). The graph has the Management, Business Support and Technical Teams' own hiring journeys using the same screening capability.

## Related rules

- The team selects its own members: [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- The team decides by consensus: [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- A hire fits corporate procedures: [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md)

## Open questions

1. Does the policy read "the requesting team" for every team (Management, Business Support and Technical Teams' own hiring too), or only Product Teams? The domain map's scope decision names Product Teams only. *Settled in part 10 December 2026 (third open register, bss3-028):* those three teams ask for screening the same way as a Product Team, from their own selection capability, and Business Support approves nothing about the request. *Settled 11 December 2026 (fourth open register, bss4-037):* the domain map's scope decision "People enablement" is reworded to name every team that hires, so the policy reads "the requesting team" for every team.
2. The graph's reason for the screening capability's mode says human review of a screening result "may be required by law (jurisdiction to check)". No recorded source states such a rule. If one applies, it is an external constraint with its own entry and its own evidence, not part of this policy.
3. May a team look at candidates the filter did not pass? "Preliminary" and "the team makes the hiring decision" suggest yes, but no source says so in terms.
