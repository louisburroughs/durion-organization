---
id: bss:catalog/capability/policy-non-conformance-handling
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/policy-non-conformance-handling]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/capability/security-risk-assessment, bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk, bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)", "ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)"]
---

# Policy non-conformance handling

Records where a team cannot yet meet a security or privacy policy, assesses the risk that leaves open and works out with the team a path to meeting it.

This entry is written for the journey *Assessing security risk* (`bss:journey/security-risk-assessment-cycle`, stage 4). What the capability does in the other journeys that use it is covered only as far as the graph's description and the journey maps reach.

## Where it sits

Security policy & risk, in the Data Management & Security domain of the Business Support Team: "Security policies, standards and security risk assessment" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to Privacy & data protection ("assessment of shortfalls against privacy requirements"; same domain, shared model), to the Product Development domain of a Product Team ("report of the shortfall; carrying out of the agreed path"), to Enterprise risk in the Management Team ("destination of the open security risk") and to Technical standards in the Technical Team ("handling of the same question for approved technical standards").

Of those, only one has a context-map row in the direction it needs: Security policy & risk to the Management Team, "security risk", "Out to the team" (Business Support context map, section 4), realized by [`security-policy-risk-to-enterprise-risk-security-risk`](../contracts/security-policy-risk-to-enterprise-risk-security-risk.md). The rows to Product Teams and the Technical Team carry "security policies" out to the team only; no row carries a team's report of a shortfall in (open question 1).

## Roles

- Accountable: Security risk architect (`bss:role/security-risk-architect`).
- Contributing: Privacy officer (`bss:role/privacy-officer`), "assessment of shortfalls against privacy requirements".
- Receiving the open risk: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`, Management Team), per `bss:journey/policy-non-conformance`, stage 4, and `bss:journey/security-risk-assessment-cycle`, stage 5.
- The team that carries out the agreed path: its Product engineer (`pt:role/product-engineer`) is the role the graph's Product Development link points to; the journeys name no team role (open question 6).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "Agreeing a path with a team and judging the risk left open needs a person; AI records, assesses and drafts."

## Starts when

- "A team reports, or monitoring or testing finds, that it cannot yet meet a security or privacy policy" (`bss:journey/policy-non-conformance`, trigger).
- In `bss:journey/security-risk-assessment-cycle`, stage 4 ("Recommendation of treatment to owning teams"): a rated risk (stage 3) shows that an owning team does not yet meet a published security or privacy policy, and the treatment is to be worked out with that team. Which rated risks count as a shortfall rather than a recommended treatment is not recorded (open question 4).
- In `bss:journey/vendor-security-check`, stage 4: a vendor does not conform to the vendor security requirements. What follows is a gap in that journey (open question 3).

## Ends when

- The shortfall is recorded, its risk is known to Enterprise risk, and the team is on an agreed path to meeting the policy (`bss:journey/policy-non-conformance`, outcome).
- Follow-up ends when the policy is met (`bss:journey/policy-non-conformance`, stage 5, "Follow-up until the policy is met").

## Exceptions

Settled by a recorded source:

- **A shortfall is against a published policy.** A draft security policy "binds nobody and is never given to a team as a policy it must meet" (Business Support glossary, "Draft security policy"); a draft privacy requirement binds nobody either (`bss:catalog/contract/privacy-requirements-publication`). A gap against a draft is not recorded as a non-conformance.
- **The published policy still applies while the shortfall is open.** Security and privacy policies are accepted as they are ([security policy rule](../policies/security-policies-published-once-for-every-team.md), point 4; [privacy rule](../policies/privacy-requirements-published-once-for-every-team.md)). Recording a shortfall and agreeing a path do not set the policy aside.
- **The team carries out the path; Business Support helps and does not gate.** The graph gives the Product Development domain "carrying out of the agreed path"; the context map's Conformist row says Business Support "explains them and helps teams meet them"; the operating model says enablers "do not acquire routine veto authority by providing expertise" (quoted in the security policy rule, footnote 5).
- **A shortfall against a privacy requirement is assessed with the Privacy officer** (graph, Privacy & data protection and the Privacy officer's link).
- **The open risk reaches Enterprise risk only as an approved assessment.** The one row that carries security risk out passes a rating only once the Security risk architect has approved the assessment it comes from ([cross-domain contract](../contracts/security-policy-risk-to-enterprise-risk-security-risk.md)); the rating itself sits in Security risk assessment.
- **Accepting a risk instead of fixing it** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 11): the owning team accepts a security risk only within the risk appetite and where the policy allows, in writing and time-limited; the acceptance is recorded in Security policy & risk, where exceptions sit; nobody accepts a risk above the appetite.
- **A security-policy shortfall reaches this subdomain as an exception request** (Management decisions, Shared Operations 3, decided 7 December 2026): a team that cannot meet a security policy asks Security policy & risk for an exception, and the published policy applies meanwhile. A legal obligation cannot be excepted here. Exceptions to approved technical standards go to Standards, and certification findings go to Compliance; neither is handled here.
- **An agreed path that is not followed** goes to consensus facilitation (Business Support's Consensus facilitation & escalation support), then to the Management Team for a decision, sent by the team's Consensus facilitator; the decision binds the team (it is not a hiring decision); the policy keeps binding throughout (Data Management & Security 11, with the escalation path The Board set on 10 December 2026, `open-register-3/REVISIT.md` E-0 to E-3, which supersedes "then Governance"). A team does not send the matter to the board of directors itself.

Not settled; each is an open question:

- What the risk appetite is.
- What follows when a vendor does not conform (gap, `bss:journey/vendor-security-check`, stage 4; open question 3).
- The rating scale (gap, `bss:journey/security-risk-assessment-cycle`, stage 3).

## Rules it depends on

- [Security policies are published once, for every team, with help to meet them](../policies/security-policies-published-once-for-every-team.md) (Business Support Team, draft): the policy still applies; help, not a gate.
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the same for privacy requirements.
- [Every security and privacy policy has one exception route](../policies/one-exception-route-for-security-and-privacy-policies.md) (Business Support Team). No rule in any catalog says how a non-conformance is handled or what follows a path not followed.

## Used by

- `bss:journey/security-risk-assessment-cycle`, stage 4, "Recommendation of treatment to owning teams", beside Security risk assessment.
- Also, per the graph and not covered by this entry beyond the graph's description: `bss:journey/policy-non-conformance` (stages 1, 2, 3 and 5; its home journey) and `bss:journey/vendor-security-check` (stage 4).

## Specification

[`../specifications/policy-non-conformance-handling.feature`](../specifications/policy-non-conformance-handling.feature)

## Contract

[`../contracts/policy-non-conformance-handling.md`](../contracts/policy-non-conformance-handling.md) (draft). It relies on the existing cross-domain contract [`security-policy-risk-to-enterprise-risk-security-risk`](../contracts/security-policy-risk-to-enterprise-risk-security-risk.md); no other cross-domain contract was written, because no other context-map row carries what crosses.

## Evidence

Nothing in the Business Support or Management RAG covers how a shortfall against a security or privacy policy must be handled, in any jurisdiction. This entry states no law, standard or contractual duty. Whether US federal or state law (the states are not listed), Canadian law (federal or provincial) or a customer commitment requires a shortfall to be recorded, reported or closed within a time is listed as evidence needed.

## Open questions

1. **No context-map row carries a team's report of a shortfall into Security policy & risk**, or the agreed path back to the team. The rows to Product Teams and the Technical Team carry "security policies" out only; the cross-domain contract for Product engineering lists "report a shortfall (Policy non-conformance handling)" among what the team may do, but the row runs one way. The Management Team, which also works within security policies, has no row at all.
2. **Whether an interim exception can be granted, and by whom.** Decided (Data Management & Security 11): the owning team accepts, within the risk appetite and where the policy allows, in writing and time-limited, recorded in Security policy & risk. Every security and privacy policy has one exception route in Security policy & risk (The Board, 15 December 2026). Still open: the risk appetite.
3. **What follows a vendor's non-conformance** (exception, compensating control or not buying), gap in `bss:journey/vendor-security-check`, stage 4. The vendor and the buying decision belong to the team (`bss:catalog/policy/procurement-advice-is-advisory`).
4. **Which rated risks are non-conformances.** In the risk-assessment cycle, stage 4 uses both Security risk assessment (recommended treatment) and this capability; no source says when a rated risk becomes a recorded shortfall.
5. **What happens if the agreed path is not followed.** Decided (Data Management & Security 11, with E-0 to E-3 of 10 December 2026): consensus facilitation, then the Management Team for a binding decision, and the policy keeps binding. Still open: the context-map row from Security policy & risk to Consensus facilitation & escalation support for this hand-over.
6. **Which team role reports a shortfall and agrees the path.** The journeys name only Business Support and Technical Team roles at stage 3; the graph points to the Product Development domain. A role question; parked.
7. **When an approved technical standard is also involved**, the journey leads to the Management Team's Standards exception and non-conformance handling, and stage 3 uses the Technical Team's Standards exception advice. No context-map row links Security policy & risk to Standards or to Technical standards for this; how the two handlings meet is not recorded.
8. **Whether a report of a shortfall holds personal data.** Assumed not (a shortfall is about a team, product or system); to be reviewed where a shortfall concerns a named person's access.
9. **Whether every open risk from a shortfall goes to Enterprise risk**, or only some (the same question as open question 7 of the Security risk assessment entry).
