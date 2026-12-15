---
id: mgmt:catalog/capability/continuity-plan-exercising
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/continuity-plan-exercising]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Decisions from review, "Who owns business continuity?", "Which Management subdomain declares and coordinates an emergency?", "Who holds emergency (break-glass) access to critical accounts held by one person or one team?")
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Governance, "Risk appetite reporting")
  - ontologies/management/domain-models/journey-map.md (Keeping the corporate continuity plan ready, stages 4 and 5; Declaring and coordinating an emergency, stages 6 and 7)
  - ontologies/product-team/domain-models/journey-map.md (Assuring backup and recovery, stage 8)
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "proposal"; roles and journeys)
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/capability/corporate-continuity-planning
  - mgmt:catalog/capability/emergency-declaration-and-coordination
  - pt:catalog/capability/recovery-exercising
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
---

# Continuity plan exercising

Tests and rehearses the corporate continuity plan and feeds what the exercises show back into the plan.

**Scope of this draft.** Written for *Declaring and coordinating an emergency* (`mgmt:journey/cross-team-emergency`), stage 7, "Review and feedback into the continuity plan and risk register", where the journey places this capability to carry what a declared emergency showed back to the plan. The exercise itself is covered too, because that stage rests on the same feedback. The review of the emergency's binding decisions sits in Emergency declaration and coordination (second open register, mgmt2-042); this capability takes only what the emergency showed for the plan.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: the corporation's own continuity plan sits with Enterprise risk ([the corporate continuity plan sits in Enterprise risk](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md), point 1), and declaring and coordinating an emergency sits there too, alongside the plan (same policy, point 3).

What sits elsewhere, by the capability's graph edges and recorded decisions:

- Preparing, revising and approving the plan: Corporate continuity planning (same subdomain, `mgmt:capability/corporate-continuity-planning`). Findings from here are one of its inputs.
- Emergency (break-glass) access and corporate systems, when an exercise uses them: Workplace technology & support (Shared Operations), which takes part in exercises (graph relates_to: "participation in exercises of emergency access and corporate systems"; [policy](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), point 5).
- Governance receives exercise results only through risk reporting (graph relates_to: "destination of exercise results through risk reporting"; context-map row Enterprise risk to Governance, "Risk appetite reporting").
- Rehearsing a product's own recovery: each Product Team, in SRE ([Recovery exercising](../../../product-team/knowledge-catalog/capabilities/recovery-exercising.md); [policy](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md), point 2).
- The teams' post-incident reviews after an incident: the teams themselves (journey gap, *Declaring and coordinating an emergency*, stage 7: "the post-incident reviews belong to the teams").

## Roles

- Accountable: Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`; "feeding of exercise results into risk reporting").
- Named on journey stages without a graph edge to this capability: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`) and Brand and communications steward (`mgmt:role/brand-communications-steward`) (*Keeping the corporate continuity plan ready*, stage 4); Incident coordinator (Product Team, `pt:role/incident-coordinator`) and Security incident responder (Business Support Team, `bss:role/security-incident-responder`) (*Declaring and coordinating an emergency*, stage 7, each with their own team's post-incident review); Site reliability engineer (Product Team; *Assuring backup and recovery*, stage 8).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: the people who would act in a disruption must rehearse it themselves; AI can prepare scenarios and write up findings.

## Starts when

- In *Declaring and coordinating an emergency*, stage 7: a declared emergency has been recorded in Enterprise risk with its binding decisions, and the journey has reached its review (stage 6, closure, comes first; how an emergency is closed is not defined).
- In *Keeping the corporate continuity plan ready*, stage 4: an exercise is scheduled (journey trigger). How often, and on which scenarios, is not recorded.
- In *Assuring backup and recovery* (Product Team), stage 8, "Report to corporate continuity": a Product Team's recovery results are reported, on the row SRE to Enterprise risk (fourth open register, mgmt4-056, row 3).

## Ends when

What the exercise or the declared emergency showed has been recorded against the plan last approved, passed to Corporate continuity planning as an input, and made known to the Enterprise risk officer for risk reporting (graph description; graph role edge; *Keeping the corporate continuity plan ready*, stage 5). Revising the plan is not part of it: a revision stands only once approved in Corporate continuity planning.

## Exceptions

Settled by a recorded decision:

- A product's own recovery is not rehearsed here: product backup and recovery requirements follow the standards path and each Product Team meets them ([policy](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md), point 2).
- Emergency access used in an exercise is held and used in Workplace technology & support, not here ([policy](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), point 5).
- An exercise is not an emergency: declaring one sits in Emergency declaration and coordination on a referral ([policy](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), points 1 to 3).

Following from the capability's candidate mode (not a decision):

- The people who would act in a disruption hold the exercise themselves; an AI agent prepares scenarios and writes up findings, and does neither with no person.

Following from a recorded gap (not a decision):

- A team's post-incident review stays the team's; this capability takes its findings as given and does not hold or approve it (gap, *Declaring and coordinating an emergency*, stage 7).

Not settled; each is an open question:

- How often the plan is exercised, and on which scenarios (open question 3).

## Rules it depends on

- [The corporate continuity plan sits in Enterprise risk](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md) (Management Team, draft), points 1 to 3.
- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management Team, draft), points 1, 3 and 5.
- No rule on how often the plan is exercised, on what an exercise covers, or on what a review of a declared emergency must hold is recorded. None can be linked.
- No external constraint is linked: the RAG holds no source on any law, insurer or customer requirement to exercise a continuity plan (US federal, Delaware, the states involved, which are not listed; Canada).

## Used by

- `mgmt:journey/cross-team-emergency`, stage 7, "Review and feedback into the continuity plan and risk register" (this draft).
- `mgmt:journey/corporate-continuity-plan`, stages 4 "Exercise of the plan" and 5 "Feedback of exercise results into the plan and risk reporting".
- `pt:journey/backup-and-recovery-assurance`, stage 8, "Report to corporate continuity" (Product Team).

## Specification

[`../specifications/continuity-plan-exercising.feature`](../specifications/continuity-plan-exercising.feature)

## Contract

[`../contracts/continuity-plan-exercising.md`](../contracts/continuity-plan-exercising.md) (draft). No cross-domain contract was written: the findings stay in Enterprise risk and reach Governance through risk appetite reporting, whose row already has a contract ([`enterprise-risk-to-governance-risk-appetite-reporting`](../contracts/enterprise-risk-to-governance-risk-appetite-reporting.md)); the inputs from other domains and teams cross no recorded row.

## Open questions

1. *Decided 10 December 2026 (second open register, mgmt2-042):* the review of a declared emergency's binding decisions sits in `mgmt:capability/emergency-declaration-and-coordination`, at stage 7; this capability carries the lessons for the plan.
2. *Decided 7 December 2026 (steward survey Risk & Compliance 1):* Enterprise risk closes the emergency and its binding decisions are reviewed afterwards, so the review follows closure. The Board did not say where the review sits (open question 1); the survey's recommendation to hold it here as an unplanned exercise was not adopted in the decision.
3. How often the plan is exercised, which scenarios are rehearsed, and who takes part. Nothing is recorded.
4. No context-map row carries to Enterprise risk the teams' post-incident review findings (Product Team SRE; Business Support Security operations & incident response), or Workplace technology & support's and Brand & corporate communications' part in an exercise.
5. *Decided 7 December 2026 (steward survey Risk & Compliance 7):* continuity input names responsibilities only, so findings name responsibilities, never a person.
6. Whether any law, insurer or customer contract requires the plan to be exercised, or at what interval (US federal and the states involved, which are not listed; Canada). No source is in the RAG.
