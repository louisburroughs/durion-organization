---
id: pt:catalog/capability/emergency-referral-and-response
status: accepted
steward: pt:role/team-governance-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/emergency-referral-and-response]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Management domain; Decisions from review, "What is reserved to the Management Team in an emergency?")
  - ontologies/product-team/domain-models/context-map.md (section 4, Management Team, Consensus decisions & escalation, emergency referrals row)
  - ontologies/product-team/domain-models/journey-map.md (Referring an emergency and carrying out the binding decisions)
  - ontologies/management/domain-models/domain-map.md (Decisions from review on emergencies)
  - ontologies/management/domain-models/journey-map.md (Declaring and coordinating an emergency)
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination
---

# Emergency referral and response

Recognizing when a situation crosses teams or cannot wait for consensus, raising it to the Management Team at once, and carrying out the binding decisions that come back while the team keeps handling its own product incident (graph description, candidate).

This capability is the team's side of an emergency: it refers and it carries out. It declares nothing and coordinates nothing across teams; declaring and coordinating an emergency sits in the Management Team's Enterprise risk (`mgmt:capability/emergency-declaration-and-coordination`). Handling the product incident itself sits in SRE (`pt:capability/incident-response`). Taking a failed consensus to the Management Team is Deadlock escalation, not this.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The Product Team's context map carries the flow from this subdomain: "Emergency referrals to the Management Team; its emergency declaration and coordination back", two-way. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to SRE ("source of the product incident that may need referral"), to Business Support's Security operations & incident response ("joint handling of security incidents below emergency level"), to the Management Team's Brand & corporate communications ("approval of outside messages in a declared emergency; delivery to its own customers by the team") and to Enterprise risk ("destination of the referral; declaration and coordination of the emergency; the binding decisions").

## Roles

- **Accountable:** Team governance liaison (`pt:role/team-governance-liaison`): "the team's agreed point of contact for requests and notices that cross into the Management Team's and Business Support's governance channels, carrying out what the team has decided".
- **Contributing:** Consensus facilitator (`pt:role/consensus-facilitator`): "Recording of the referral and of the binding decisions received". Work coordinator (`pt:role/work-coordinator`): "Fitting of the binding decisions into the team's planned work".
- **In the journey, on other sides:** Incident coordinator (`pt:role/incident-coordinator`, SRE) at stage 1; Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`) on the Management Team's side.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can flag signals and draft the referral, but judging that a situation cannot wait and acting on it needs accountable people."

## Starts when

A situation crosses teams or cannot wait for consensus (trigger of `pt:journey/emergency-referral`; stage 1 of `mgmt:journey/cross-team-emergency`, "Referral of the incident").

## Ends when

The referral is with the Management Team (Enterprise risk) and its answer has come back to the team: either the incident is not declared an emergency and stays with the team, or it is declared and each binding decision that binds the team has been taken into the team's work. The outcome of `pt:journey/emergency-referral` reads: "The Management Team's binding decisions are carried out in the team and the team's own incident handling continues". When an emergency ends for the team is open (the closure is not defined).

## Exceptions

Settled by the sources:

- **The team does not declare.** Declaring and coordinating an emergency that crosses teams or cannot wait for consensus, and making the binding decisions, is reserved to the Management Team (Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"; [cross-team emergencies are declared in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), points 1 and 2).
- **The team keeps handling its product incident.** Below the level of a declared emergency, and while a referral is with the Management Team, the product incident stays the team's (same decision; policy point 3).
- **Not declared means it stays with the team.** A referral the Management Team does not declare leaves no declared emergency; the incident stays with the team below that level (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 3).
- **Outside messages are approved elsewhere.** In a declared emergency, what Durion says outside is approved in Brand & corporate communications; the team still delivers messages to its own customers (same decision; [communications in the corporation's name](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), point 3). Delivery sits in Customer support, not here.
- **Break-glass access is not held here.** It is held by the Management Team in Workplace technology & support (same decision; code `pt.not-permitted.break-glass-access-held-by-management-team`).
- **A draft is not a referral.** An AI agent may flag signals and draft the referral; accountable people judge that the situation cannot wait and act on it (graph mode reason, a candidate).

Not settled; each is an open question:

- The criteria for "crosses teams or cannot wait for consensus" (gap on stage 1 of `pt:journey/emergency-referral` and stage 2 of `mgmt:journey/cross-team-emergency`).
- Who in the team may decide to refer when the situation cannot wait for the team's consensus.
- What the team may do between referral and declaration beyond handling its product incident.
- What a binding decision may require of the team, and how it sits with the team's consensus.
- How the team learns that the emergency is closed.
- Which referral route applies when the product incident is also a security incident (Business Support refers security incidents from Security operations & incident response).

## Rules it depends on

- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management Team, draft).
- [Communications in the corporation's name sit in Brand & corporate communications](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), point 3.
- [Security incidents are coordinated in Business Support below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): a binding decision is not a decision the team reached, and no vote stands in for one.
- The Product Team domain map's decision "What is reserved to the Management Team in an emergency?". No Product Team policy states it yet.

## Used by

- `mgmt:journey/cross-team-emergency`, "Declaring and coordinating an emergency", stage 1, Referral of the incident.
- Other journeys in the graphs, not taken through phase 5 here: `pt:journey/emergency-referral` (stages 1 to 3), `pt:journey/product-incident` (stage 6), `pt:journey/security-incident-product-side` (stage 3), `pt:journey/incident-customer-communication` (stage 4), `pt:journey/product-cover-handover` (stage 1).

## Specification

[`../specifications/emergency-referral-and-response.feature`](../specifications/emergency-referral-and-response.feature)

## Contract

[`../contracts/emergency-referral-and-response.md`](../contracts/emergency-referral-and-response.md) (draft). Cross-domain contract for the referral and what comes back, owned by Enterprise risk: [`enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md) (draft).

## Personal data

A product incident may concern people affected or involved (customers, members). Which facts a referral may hold is open. The team's record of the referral and of the binding decisions received is held in the team, in Consensus decisions & escalation. None of it is stored in this repository.

## Open questions

1. **Criteria.** When a situation crosses teams or cannot wait for consensus is not defined (journey gaps; Management policy, open question 1).
2. **Who decides to refer.** The referral exists because the matter cannot wait for consensus, so the team's consensus cannot be its condition; whether the Team governance liaison, the Incident coordinator or any member may refer alone is not recorded.
3. **Waiting for a declaration.** What the team may do between referral and declaration beyond handling its product incident (Management cross-domain contract, open question 3).
4. **Binding decisions and consensus.** What a binding decision may require of the team is open. Settled: a binding decision received is held in Team decision record, marked as received (Management 7).
5. **Closure.** How the team learns that an emergency is closed and the matter returned (Management contract, open question 3).
6. **Security incidents.** When the product incident is also a security incident, whether the team refers, Business Support refers (`bss:capability/security-incident-escalation`), or both.
7. **Which subdomain refers.** The Product Team's graph and context map place the referral in Consensus decisions & escalation; the Management graph relates the Management capability to SRE (Management cross-domain contract, open question 1).
8. **What a referral holds,** and which facts about people it may carry.
9. **Law.** No legal point is stated. Whether an incident creates a duty to notify anyone (US federal, Delaware, the states involved, which are not listed; Canada) has no source in the RAG; notification sits in Breach notification and Regulatory filings, not here.
