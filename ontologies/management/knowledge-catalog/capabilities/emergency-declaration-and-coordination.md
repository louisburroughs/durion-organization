---
id: mgmt:catalog/capability/emergency-declaration-and-coordination
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/emergency-declaration-and-coordination]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?", "Which Management subdomain declares and coordinates an emergency?", "Who coordinates and approves what Durion says outside during a declared emergency?", "Who holds emergency (break-glass) access to critical accounts held by one person or one team?")
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Brand & corporate communications; section 3, Product Teams, Business Support Team and Technical Team with Enterprise risk)
  - ontologies/management/domain-models/journey-map.md (Making an insurance claim, stage 1; Declaring and coordinating an emergency, stages 2, 3 and 6)
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "map"; roles and journeys)
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - mgmt:catalog/contract/insurance-programme-management
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "In an emergency that cannot wait for the Management Team's consensus, who takes the binding decisions?", 7 December 2026)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-041)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-042)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-23, mgmt3-067; R-15, mgmt3-092; pt3-037)
---

# Emergency declaration and coordination

Declares an emergency that crosses teams or cannot wait for consensus, coordinates the response across teams and makes the binding decisions until it is closed.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decisions: the Management Team declares and coordinates such an emergency as a reserved authority, in Enterprise risk, alongside the corporate continuity plan ([policy](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), points 1 and 2).

What sits elsewhere, by the capability's graph edges and recorded decisions:

- The reserved authority the declaration rests on is defined in Governance (Strategy & Governance).
- What is said outside during the emergency is coordinated and approved in Brand & corporate communications (Strategy & Governance).
- Emergency (break-glass) access, when the response needs it, is held in Workplace technology & support (Shared Operations).
- Security incidents below the level of a declared emergency are handled in Business Support's Security operations & incident response; product incidents below it by each Product Team (graph: SRE).
- Notifying an insurer of a loss is decided in Insurance programme management (Enterprise risk, `mgmt:capability/insurance-programme-management`); the defence of a claim is directed in Disputes & claims.

## Roles

- Accountable: Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`), "risk picture and insurer notification during the emergency".
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`) and Chief technology officer (`mgmt:role/chief-technology-officer`), "binding decisions in an emergency in their own domain, for its duration only, reviewed afterwards; each acts for the other if one is unavailable".
- Decided on 7 December 2026 (steward survey Risk & Compliance 1; Management domain map, Decisions from review): Enterprise risk declares, coordinates and closes the emergency; the binding decisions are taken by the CEO (`mgmt:role/chief-executive-officer`) or the CTO (`mgmt:role/chief-technology-officer`), by the emergency's domain, and if one is unavailable the other acts. *Decided 10 December 2026 (third open register, R-15, mgmt3-092):* the Continuity and emergency coordinator declares and closes an emergency; the Enterprise risk officer contributes; binding decisions stay with the CEO and the CTO. *Decided 9 December 2026 (open register, mgmt-087):* when an emergency touches both domains, the CEO and the CTO each decide the part in their own domain and decide the shared part together by consensus, for the emergency's duration only, reviewed afterwards as for any emergency decision; if they cannot agree in the time the emergency allows, the shared part goes to the board, which is the tie-breaker for the founder-level pair (the C-suite may have tie-breakers; teams may not). Governance tells the board at once through `mgmt:capability/board-reporting`. If one executive is unavailable the other acts, as recorded.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only, with AI-assisted as a secondary mode. Provider: in-house. Reason given in the graph: declaring an emergency and making binding decisions over teams needs an accountable person; AI can only support coordination and record-keeping.

## Starts when

- In *Making an insurance claim* (`mgmt:journey/insurance-claim`), stage 1 "Notice of the loss or claim to Enterprise risk": a declared emergency has brought a loss or incident that may be covered by insurance (journey trigger).
- In *Declaring and coordinating an emergency* (`mgmt:journey/cross-team-emergency`): a team, Business Support's security operations or a Management domain refers an incident that crosses teams or cannot wait for consensus (journey trigger).

## Ends when

- In *Making an insurance claim*: notice of the loss or incident has reached the Enterprise risk officer, so that Insurance programme management can decide whether the insurer is notified (stage 1 to stage 2).
- In general: the emergency is closed in Enterprise risk and returned to the teams, the binding decisions taken during it are recorded and stop binding, and they are reviewed afterwards (decided 7 December 2026, steward survey Risk & Compliance 1); lessons reach the continuity plan and the risk register (outcome of *Declaring and coordinating an emergency*, a candidate journey). *Decided 10 December 2026 (second open register, mgmt2-042):* the review afterwards sits in Enterprise risk, in this capability, at stage 7 of the journey; its result goes to Governance over row 42 for the board and reaches the board through `mgmt:capability/board-reporting`.

## Exceptions

Settled by a recorded decision:

- An incident below the level of a declared emergency stays with the team that handles it: product incidents with the Product Team, security incidents with Business Support ([policy](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), point 3).
- What Durion says outside during the emergency is not approved here, but in Brand & corporate communications ([policy](../policies/outside-communications-in-the-corporations-name.md), point 3).
- Emergency access is not held or used here, but in Workplace technology & support ([policy](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), point 5).
- The defence of a claim arising from the emergency is not directed here ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 1).
- A binding decision is taken by the CEO or the CTO, by the emergency's domain, or by the other if one is unavailable; it binds for the emergency's duration only and is reviewed afterwards (steward survey Risk & Compliance 1; domain map, Decisions from review, 7 December 2026).
- A binding decision cannot require the Technical Team to run anything in production (domain map, decision on keeping a product running when its team cannot; steward survey, Risk & Compliance, already decided).
- A referral does not wait for the referring team's consensus: any member holding the incident role may refer. Security operations & incident response may also refer a security case. Nobody waits for the Privacy officer's notification assessment. The first referral opens the case and a later referral of the same situation joins it. The Technical Team refers only incidents in its own tooling (steward survey Risk & Compliance 2).
- An out-of-hours security alert or report that no role on Business Support's on-call rotation answers comes to the Management Team's emergency route as a referral, over the row "Emergency referrals to the Management Team"; how long Business Support waits before it escalates is decided there (steward survey, Business Support, Data Management & Security 5).
- A possibly insured loss is taken in by Insurance programme management from any incident or team, not only from a declared emergency (steward survey Risk & Compliance 3).
- A binding decision lapses when the emergency closes. Only two things outlast it: (1) an irreversible outside commitment made under it (a contract signed, a payment made, a notice sent), and (2) the emergency's records. Any other measure taken during the emergency is adopted afterwards, if at all, by the normal route (third open register, P-23, mgmt3-067; policy content The Board set, draft).
- When an emergency a Product Team referred is closed, the team is told so by an event on the declared-emergencies contract, so that its Incident coordinator knows the binding decisions no longer prevail (third open register, pt3-037).

Following from the capability's candidate mode (not a decision):

- No AI agent declares an emergency, decides not to declare one, or makes a binding decision.

Not settled; each is an open question:

- The criteria for declaring (parked as policy content in the steward survey).
- What a binding decision may cover during the emergency within what a team decides for itself (beyond the Technical Team's production limit). What outlasts closure is decided (P-23, above).
- Who reviews the binding decisions afterwards (a role question; where the review sits is decided, second open register mgmt2-042).

## Rules it depends on

- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management Team, draft; written in this run from the Decisions from review).
- [Communications in the corporation's name sit in Brand & corporate communications](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), point 3.
- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft), point 1.
- [Security incidents are coordinated in Business Support below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft).
- No external constraint is linked: no law on declaring an emergency, or on notifying regulators, insurers or customers in one, is in the RAG (US federal, Delaware, the states involved, which are not listed; Canada).

## Used by

- `mgmt:journey/insurance-claim`, stage 1, "Notice of the loss or claim to Enterprise risk".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/cross-team-emergency` (stages 2, 3 and 6; stage 7 for the review afterwards, second open register mgmt2-042, graph edge listed in its apply notes), `mgmt:journey/emergency-communications` (1), `mgmt:journey/customer-data-loss-risk-report` (5), `mgmt:journey/product-cover-arrangement` (2), `pt:journey/emergency-referral` (2), `pt:journey/product-incident` (6), `tech:journey/emergency-referral-and-response` (2) and `bss:journey/security-incident-response` (4).

## Specification

[`../specifications/emergency-declaration-and-coordination.feature`](../specifications/emergency-declaration-and-coordination.feature)

## Contract

[`../contracts/emergency-declaration-and-coordination.md`](../contracts/emergency-declaration-and-coordination.md) (draft). Cross-domain contracts written in this run for the rows Enterprise risk owns: [declared emergencies to Brand & corporate communications](../contracts/enterprise-risk-to-brand-corporate-communications-declared-emergencies.md), and the emergency declaration and coordination to [Product Teams](../contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md), [Business Support](../contracts/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md) and the [Technical Team](../contracts/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination.md).

## Open questions

1. *Settled in part (7 December 2026, steward survey Risk & Compliance 1):* Enterprise risk declares and closes; the CEO or the CTO takes the binding decisions by the emergency's domain. *Decided 9 December 2026 (open register, mgmt-087):* when an emergency touches both domains, each founder role decides its own part and they decide the shared part together, or the board does if they cannot agree in time. *Decided 10 December 2026 (third open register, R-15):* the Continuity and emergency coordinator declares and closes; the Enterprise risk officer contributes.
2. The criteria for "crosses teams or cannot wait for consensus" (parked as policy content in the steward survey).
3. *Settled in part (same decision):* the emergency is closed in Enterprise risk, and its binding decisions stop binding then and are reviewed afterwards. *Decided 10 December 2026 (second open register, mgmt2-042):* the review sits in Enterprise risk, in this capability (operation `record-binding-decision-review`, after `record-emergency-closure`, at stage 7), and its result goes to Governance over row 42 for the board. Still open: who reviews (a role question), and what a closure must record.
4. *Decided in part 10 December 2026 (third open register, P-23, mgmt3-067):* a binding decision lapses at closure; only irreversible outside commitments made under it and the emergency's records outlast it, and other measures are adopted afterwards by the normal route. Still open: what a binding decision may cover during the emergency within what a team decides for itself (the code `mgmt.undecided.emergency-binding-decision-scope` is narrowed to this).
5. What a notice of a loss from a declared emergency must hold for Insurance programme management. Every possibly insured loss, from any incident or team, is taken in by Insurance programme management (steward survey Risk & Compliance 3).
6. *Settled (steward survey Risk & Compliance 2):* the owning team refers through its Consensus decisions & escalation subdomain; for a Management domain that is the Management Team's own Consensus decisions & escalation, on the row Consensus decisions & escalation to Enterprise risk.
7. What the AI-assisted secondary mode may do (summaries, a log of decisions) and with which limits.
8. Whether the record of an emergency may hold facts about people (those affected, those involved), and under which privacy rule. Needs a requirement from `bss-data-management-security`.
9. Whether a law, an insurance policy or a customer contract requires notice within a time when an emergency is declared (US federal, Delaware, the states involved, which are not listed; Canada). No source is in the RAG; no law is stated.
10. *Decided 10 December 2026 (second open register, mgmt2-042):* the corporate review of a declared emergency's binding decisions is this capability's, at stage 7 of *Declaring and coordinating an emergency*; the stage 7 gap goes (listed in the apply notes). The teams' post-incident reviews stay the teams'.
