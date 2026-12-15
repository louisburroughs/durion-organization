---
id: tech:catalog/capability/emergency-referral-and-response
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/emergency-referral-and-response]
sources:
  - ontologies/technical/domain-models/domain-map.md (Team Management, Consensus decisions & escalation; purpose rule "Practices and tooling, not execution"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (Management Team, row "Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way")
  - ontologies/technical/domain-models/journey-map.md (Referral and response in an emergency, stages 1 and 3)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?", "Which Management subdomain declares and coordinates an emergency?")
  - ontologies/management/domain-models/journey-map.md (Declaring and coordinating an emergency, stage 1)
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/capability/emergency-declaration-and-coordination
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination
  - tech:catalog/capability/escalation-to-management
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-046)
---

# Emergency referral and response

Referring to the Management Team a matter that crosses teams or cannot wait for the Technical Team's consensus, and carrying out the binding decisions the Management Team makes in a declared emergency. In *Declaring and coordinating an emergency* (`mgmt:journey/cross-team-emergency`) it is used at stage 1, "Referral of the incident".

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Technical Team's **Team Management** domain ("Making the team's own collective decisions by consensus. A matter the team cannot settle by consensus goes to Business Support's consensus facilitation ..., then to the Management Team for a decision", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Enterprise risk (Risk & Compliance, Management Team): "declaration and coordination of the emergency; the binding decisions". The context maps carry the flow both ways: "Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way" (Technical context map, Management Team), mirrored in the Management context map, section 3. The cross-domain contract for that row is owned by Enterprise risk ([contract](../../../management/knowledge-catalog/contracts/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination.md)); the referral is listed there as what Enterprise risk requires from the Technical Team.

What sits elsewhere:

- Declaring an emergency, deciding not to declare one, coordinating the response and making the binding decisions: Enterprise risk, as a reserved authority of the Management Team ([policy](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), points 1 and 2).
- An issue the team cannot resolve by consensus, which is not an emergency: Escalation to Management ([entry](escalation-to-management.md)), to the Management Team (Governance) for a decision.
- Replanning the team's work to carry out a binding decision: the graph names the Work coordinator as contributing for "replanning of the team's work"; in `tech:journey/emergency-referral-and-response` stage 3 the work itself also uses Work coordination (`tech:capability/work-coordination`, Project management). Recording the episode and the team's review use Team decision record keeping and Team process improvement (same journey, stage 4).
- Emergency (break-glass) access: Workplace technology & support, Management Team (same policy, point 5).

## Roles

- **Accountable:** Consensus facilitator (`tech:role/consensus-facilitator`).
- **Contributing:** Work coordinator (`tech:role/work-coordinator`), "Replanning of the team's work to carry out Management's binding emergency decisions" (graph).
- **On journey stages:** in `tech:journey/emergency-referral-and-response`, stage 1 (referral) and stage 3 (carrying out), the Consensus facilitator and the Work coordinator. In `mgmt:journey/cross-team-emergency`, stage 1 names the Consensus facilitator (`tech:role/consensus-facilitator`, round 4b); the stage still carries the gap "The Technical Team role that makes a referral is not named" (Open questions 2).
- **On the other side:** Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`), stage 2 of both journeys.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Deciding a matter cannot wait and carrying out binding decisions needs accountable people; AI can draft the referral and track actions."

So an AI agent may draft a referral and track the actions that carry out a binding decision, in a session a person is driving; it neither judges that a matter cannot wait nor refers it.

## Starts when

- A matter arises in the Technical Team that crosses teams or cannot wait for consensus (`tech:journey/emergency-referral-and-response`, trigger; `mgmt:journey/cross-team-emergency`, trigger "A team ... refers an incident that crosses teams or cannot wait for consensus").
- Or the Management Team declares an emergency whose binding decisions bind the Technical Team (`tech:journey/emergency-referral-and-response`, trigger "or the Management Team declares an emergency").

## Ends when

- For the referral: the matter has been referred to Enterprise risk, and what comes back (a declaration, or a decision not to declare) is recorded in the team.
- For the response: the team has carried out the Management Team's binding decisions and returned to normal consensus decision-making with the episode recorded (`tech:journey/emergency-referral-and-response`, outcome). Decided 10 December 2026 (open register 2, mgmt2-046): the closure is an input from Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9) and the emergency stays declared for the team until it arrives (Open questions 4).

## Exceptions

Settled by a source:

- **The team does not declare or lead the emergency.** The Management Team declares and coordinates it as a reserved authority and makes the binding decisions ([policy](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), point 1); in the cross-domain contract the Technical Team "May: Refer a matter; May not: Declare an emergency itself".
- **A referral that is not declared stays with the team.** No declared emergency exists, and the matter is handled in the team below that level (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 3; policy, point 3, as it applies to "a team").
- **Nothing the team says outside is approved here.** What Durion says outside during a declared emergency is approved in Brand & corporate communications (`mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3).
- **An issue that is only a failed consensus** goes through Escalation to Management, not here ([entry](escalation-to-management.md), Exceptions).

Following from the capability's candidate mode (not a decision):

- No AI agent judges that a matter cannot wait, refers it, or decides how a binding decision is carried out.

Not settled; each is an open question:

- What kind of matter the Technical Team refers, given that it runs nothing in production (Technical domain map, scope decision "Production operations": "None").
- The criteria for "crosses teams or cannot wait for consensus".
- How a binding decision sits with the team's consensus, and what happens if it would have the team operate something in production.

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management Team, draft), points 1, 3, 4 and 5.
- [Communications in the corporation's name sit in Brand & corporate communications](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), point 3.
- Technical domain map, scope decision "Production operations" ("None. The Technical Team runs only its own tools-development sandboxes"): a recorded scope decision with no catalog entry, cited directly.
- No external constraint is linked: the RAG holds no source on any legal duty to refer, report or notify in an emergency (US federal, Delaware, the states involved, which are not listed; Canada).

## Used by

- `mgmt:journey/cross-team-emergency`, "Declaring and coordinating an emergency", stage 1, Referral of the incident.
- Also, in the graph, not taken through phase 5 for this capability: `tech:journey/emergency-referral-and-response` (stages 1 and 3).

## Specification

[`../specifications/emergency-referral-and-response.feature`](../specifications/emergency-referral-and-response.feature)

## Contract

[`../contracts/emergency-referral-and-response.md`](../contracts/emergency-referral-and-response.md) (draft). The crossing to Enterprise risk is governed by the Management Team's cross-domain contract [`enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination.md); no Technical Team cross-domain contract is needed.

## Personal data

A referred matter may concern people (cross-domain contract, Required: "Open: may concern people; held by the team"). It is held in the team's own records, in Consensus decisions & escalation, and once referred in Enterprise risk; none is stored in this repository. Whether the referral and the emergency record may hold facts about people is open (`mgmt:catalog/capability/emergency-declaration-and-coordination`, open question 8).

## Open questions

1. **What the Technical Team refers.** It runs nothing in production, and the triggers speak of incidents; which of its matters can cross teams or fail to wait for consensus is not recorded (cross-domain contract, open question 1; `mgmt:journey/cross-team-emergency`, stage 1).
2. **Which Technical Team role refers** (gap, `mgmt:journey/cross-team-emergency`, stage 1). The graph makes the Consensus facilitator accountable, and since round 4b the stage names the Consensus facilitator, but its gap still says no Technical Team role that refers is named; the Technical journey names the Consensus facilitator and the Work coordinator. Role question, parked for the Management domain map.
3. **The criteria for "crosses teams or cannot wait for consensus"**, and how the team judges a matter meets them without consensus (`mgmt:catalog/contract/emergency-declaration-and-coordination`, open question 2).
4. **Closed** (open register 2, mgmt2-046): the closure is an input from Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`); the emergency stays declared for the team until it arrives; no code replaces `mgmt.undecided.emergency-closure`.
5. **What a binding decision may cover** and how it sits with the team's consensus (`mgmt:catalog/capability/emergency-declaration-and-coordination`, open question 4); in particular whether a binding decision may have the Technical Team operate something in production, against the scope decision "Production operations: None".
6. **Whether a referral can be withdrawn** when the matter falls away before Enterprise risk decides. Not recorded.
7. **Personal data** in a referral (above).
