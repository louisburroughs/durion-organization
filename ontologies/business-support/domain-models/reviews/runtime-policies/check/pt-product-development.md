---
agent: pt-product-development
date: 2026-12-14
status: draft
---

# Check of the runtime policies draft: Product Development

## Answers

1. **Caller identity and tenant scope to both checks (policy 1, rule 6).** Yes, as a design requirement on Product engineering and DevOps: the runtime passes the caller's token and tenant id with every retrieval and every tool call, and never swaps in its own credential. It depends on the Technical Team's tooling carrying that identity through a decision (draft, line 51). One case the rule leaves out is work with no human caller, such as scheduled runs or an agent acting unattended (see Proposals).
2. **Ids-only logs and debugging (policy 3, rules 1 and 2).** Mostly yes. The decision id, ontology revision, model version, candidate ids and outcome let SRE replay a decision against the same published revision. Some failures can only be reproduced from the text. The 30-day exception in C2 covers that. The action trail also needs the ids of the records an agent acted on. Rule 2 should say those ids are allowed.
3. **Who keeps and disposes of logs.** This does not sit in DevOps. It sits in **SRE**, in *Production AI agent oversight* (`ontologies/product-team/knowledge-catalog/capabilities/production-ai-agent-oversight.md`, lines 37 and 76; open register 2, pt2-047). Its candidate accountable role is the Site reliability engineer, which is not agreed. The role question stays parked.

## Agreement with recommendations

- **A1 (a):** agree. Permissions without holders are what runtimes need.
- **A2 (a):** agree. It is time-limited and is not a routine gate.
- **B1 (a):** agree. Masking is built in Product engineering.
- **B2 (a):** no objection. It is outside my domain (`mgmt-strategy-governance`).
- **B3 (a):** agree. It keeps provider copies out of our disposal and hold duties.
- **C1 (a):** agree. 13 months covers a late-found incident and a yearly comparison.
- **C2 (a):** agree.
- **C3 (a):** agree. It matches SRE handling incidents with Security operations (domain map, line 30).

## Cross-team conflicts

1. **Subdomain named for disposal.** The draft (line 157) asks about DevOps. The catalog places disposal in SRE (`production-ai-agent-oversight.md`, line 76). Draft rule 5 names only the team, so nothing in the policy conflicts. **Changes:** none. Park it in the Product Team domain map's open questions.
2. **Personal data in the action trail.** Draft rule 2 says no personal data and no argument values. The catalog expects the trail may hold what a customer asked the agent (`production-ai-agent-oversight.md`, line 121). **Changes:** possibly a specification's outcome, that capability's trail content. It goes to the steward.
3. **Retention schedule to SRE.** No context-map row carries the schedule or holds to SRE (`production-ai-agent-oversight.md`, line 118). The draft's knock-on row (line 168) names "Product Teams" without a subdomain. **Changes:** none. Park it in the Product Team context map; it needs agreement from `bss-data-management-security`.

## Proposals

- *Proposal (builds on rule 6 and `bss:journey/agent-and-service-identity-lifecycle`).* Work with no human caller runs under the agent's own registered service identity. That identity's grants are set in Identity & access management and are never wider than the tool design allows. It needs agreement from `bss-data-management-security`.
- *Proposal (builds on rules 1 and 2).* Rule 2 adds: "ids of the records an action touched may be recorded; their values may not." It needs a decision by Security policy & risk.

No outside research was done for this check.
