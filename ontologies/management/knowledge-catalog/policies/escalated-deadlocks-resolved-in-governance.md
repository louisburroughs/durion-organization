---
id: mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/escalated-deadlock-resolution, mgmt:subdomain/governance]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
---

# Escalated deadlocks are resolved in Governance

Draft. Not agreed until the steward approves it. Points 2 and 3 touch Business Support and every team's Consensus decisions & escalation: needs agreement from `bss-coaching-advice`, `pt-management`, `bss-team-management` and `tech-team-management`.

1. **Where it sits.** Resolving a decision a team has escalated because it could not reach consensus sits in Governance, as part of the Management Team's reserved authority.[^1]
2. **Process history first, never coaching content.** When an issue escalates, the Management Team talks with Business Support first to learn which earlier steps have been taken. Only that process history is shared, never the content of coaching.[^2]
3. **A hiring decision is taken up only after consensus facilitation.** A team's hiring decision (to open the vacancy, or to select a candidate) is escalated only when consensus is still not reached after Business Support's consensus facilitation.[^3]
4. **For a hiring decision, the outcome is direction.** The outcome of an escalated hiring decision only returns the matter to the team, which must then reach consensus itself. No vacancy is opened and nobody is handed over for employment on the outcome alone.[^4]

## Classification

`application-policy`: a responsibility the domain map places in Governance and three decisions recorded in "Decisions from review". The escalation procedure and the criteria for persistent deadlock would be a `configurable-policy`; they are still to define, so no entry states them.[^5]

## Open questions

- The escalation procedure and the criteria for persistent deadlock are not defined (Product Team domain map, open question 2; operating model, "To define").
- What the outcome is for the team when the matter is not a hiring decision (whether it binds the team or returns the matter) is not recorded.
- Which role gives the resolution, and whether it is the Management Team's own consensus, is not recorded; the graph's accountable role is a candidate.
- Point 3 is recorded for hiring decisions only. Which steps must come first for any other matter is not recorded.
- The Management Team's own deadlocks follow another recorded route (Consensus decisions & escalation, Management Team) and are not covered here.

[^1]: `ontologies/management/domain-models/domain-map.md`, introduction ("It resolves issues escalated when teams cannot reach consensus") and Governance row ("resolving escalated deadlocks"); `mgmt:rag/organizational-operating-model` ("the Management Team holds reserved authority and resolves escalated decisions"; evidence, not policy).
[^2]: `ontologies/business-support/domain-models/domain-map.md`, Consensus facilitation & escalation support row and Decisions from review, "What is shared on escalation?"; `ontologies/management/domain-models/context-map.md`, Business Support Team to Governance ("On escalation, the steps already taken (never the content of coaching)").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" (5 December 2026); `ontologies/management/domain-models/context-map.md`, Business Support Team and Technical Team rows to Governance.
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026).
[^5]: `mgmt:rag/organizational-operating-model` ("To define: escalation procedure, criteria for persistent deadlock").
