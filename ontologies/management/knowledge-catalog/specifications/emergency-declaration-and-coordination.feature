# id: mgmt:catalog/specification/emergency-declaration-and-coordination
# status: accepted
# version: 1.0.0
# steward: mgmt:role/continuity-and-emergency-coordinator
# capability: mgmt:capability/emergency-declaration-and-coordination
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Decisions from
#          review on declaring emergencies, emergency communications and break-glass access),
#          ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Brand & corporate
#          communications; section 3, the teams' emergency referral rows),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/insurance-claim, stage 1;
#          mgmt:journey/cross-team-emergency),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-042),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-23, mgmt3-067; R-15, mgmt3-092;
#          pt3-037),
#          ontologies/management/domain-models/reviews/approval/round-5c-specifications/ROUND-5C.md (B1, The Board,
#          round 5c, 15 December 2026)
# rules: mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk,
#        mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims,
#        bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
# Not covered, because undecided: the criteria for declaring; what a binding decision may cover during the emergency
# within what a team decides for itself (what outlasts closure is decided, P-23);
# who reviews the binding decisions afterwards (a role question); what a notice of a loss must hold.
# See Open questions in capabilities/emergency-declaration-and-coordination.md.
Feature: Emergency declaration and coordination

  Scenario: A referred incident is declared an emergency and coordinated in Enterprise risk
    Given a team has referred an incident that crosses teams or cannot wait for consensus
    When the Continuity and emergency coordinator declares the emergency
    Then the declared emergency is recorded in Enterprise risk
    And the team that referred the incident is told that the emergency is declared and coordinated from Enterprise risk
    And Brand & corporate communications is told that an emergency is declared

  Scenario: A referred incident that is not declared an emergency stays with its team
    Given a team has referred an incident to the Management Team
    When the incident is not declared an emergency
    Then no declared emergency is recorded
    And the incident stays with the team that handles it below the level of a declared emergency

  Scenario: A loss from a declared emergency that may be insured is made known for the insurance programme
    Given an emergency is declared and recorded in Enterprise risk
    When the emergency brings a loss or incident that may be covered by insurance
    Then notice of the loss or incident is given to the Enterprise risk officer
    And whether the insurer is notified is decided in Insurance programme management, not here

  Scenario: What Durion says outside during a declared emergency is approved in Brand & corporate communications
    Given an emergency is declared and recorded in Enterprise risk
    When something is to be said outside about the emergency
    Then it is coordinated and approved in Brand & corporate communications
    And no outside message is approved in Enterprise risk

  Scenario: Binding decisions taken during a declared emergency are recorded with it
    Given an emergency is declared and recorded in Enterprise risk
    When a person makes a binding decision in coordinating the response
    Then the binding decision is recorded with the declared emergency
    And the teams it binds are told of it

  # The Board, round 5c, 15 December 2026 (B1): in an emergency that cannot wait, the CEO or the CTO decides by its
  # domain, for its duration, and the decisions are reviewed afterwards (Risk & Compliance 1).
  Scenario: A binding decision is taken by the CEO or the CTO, by the emergency's domain
    Given an emergency is declared and recorded in Enterprise risk
    When a binding decision is needed in coordinating the response
    Then the CEO takes it if the emergency is in the CEO's domain, and the CTO takes it if the emergency is in the CTO's domain
    And the binding decision is recorded with the declared emergency for its duration only

  Scenario: The other founder role acts when the one whose domain it is is unavailable
    Given an emergency is declared and recorded in Enterprise risk
    And a binding decision is needed in the domain of the CEO or the CTO
    When the one whose domain it is is unavailable
    Then the other takes the binding decision
    And the record shows who took it

  Scenario: An emergency that touches both domains is decided part by part, and the shared part together
    Given an emergency is declared and recorded in Enterprise risk
    And it touches both the CEO's and the CTO's domains
    When binding decisions are needed
    Then the CEO and the CTO each decide the part in their own domain
    And they decide the shared part together by consensus, for the emergency's duration only
    And Governance tells the board at once
    And the decisions are reviewed afterwards as for any emergency decision

  Scenario: A shared part the founders cannot agree in time goes to the board
    Given an emergency touches both the CEO's and the CTO's domains
    And the CEO and the CTO cannot agree the shared part in the time the emergency allows
    When the shared part is still to be decided
    Then it goes to the board, which is the tie-breaker for the founder-level pair
    And nothing is recorded as binding on the shared part until the board decides

  Scenario: A binding decision cannot require the Technical Team to run anything in production
    Given an emergency is declared and recorded in Enterprise risk
    When a binding decision would require the Technical Team to run something in production
    Then the decision is not recorded as binding on the Technical Team

  Scenario: The emergency is closed in Enterprise risk and its binding decisions are reviewed afterwards
    Given an emergency is declared and recorded in Enterprise risk
    When the Continuity and emergency coordinator closes the emergency in Enterprise risk
    Then the closure is recorded with the declared emergency
    And the binding decisions taken during it stop binding
    And the teams are told that the emergency is closed and the matter is back with them
    And the binding decisions are marked for review afterwards

  # Third open register, P-23 (mgmt3-067), policy content The Board set, draft; pt3-037 for the Product Team event.
  Scenario: Only irreversible outside commitments and the records outlast the closure
    Given an emergency is declared and recorded in Enterprise risk
    And a contract was signed under a binding decision during it
    And another measure was decided during it
    When the Continuity and emergency coordinator closes the emergency in Enterprise risk
    Then the signed contract is recorded as standing
    And the other measure binds nobody after the closure
    And the emergency's records are kept
    And a referring Product Team is told by an event that the binding decisions no longer prevail

  @proposed
  Scenario: The binding decisions are reviewed in Enterprise risk after closure and the result goes to Governance for the board
    Given an emergency has been closed in Enterprise risk
    When the binding decisions taken during it are reviewed
    Then the review is recorded with the emergency in Enterprise risk
    And its result goes to Governance for the board through board reporting
    And no binding decision is changed by the review

  Scenario: The binding decisions are not reviewed before the emergency is closed
    Given an emergency is declared and not yet closed
    When the review of its binding decisions is to be recorded
    Then nothing is reviewed or sent to Governance

  Scenario: A member holding the incident role refers without waiting for the team's consensus
    Given a situation crosses teams or cannot wait for consensus
    When a member of the owning team who holds the incident role refers it through the team's Consensus decisions & escalation subdomain
    Then the referral is received without the team's consensus
    And a case is opened in Enterprise risk

  Scenario: A security referral does not wait for the Privacy officer's notification assessment
    Given Security operations & incident response is handling a security case that crosses teams or cannot wait for consensus
    When the case is referred from Security operations & incident response to Enterprise risk
    Then the referral is received before any notification assessment by the Privacy officer is made

  Scenario: A second referral of the same situation joins the case the first one opened
    Given a referral has opened a case in Enterprise risk
    When the same situation is referred by the owning team or from Security operations & incident response
    Then the second referral joins the open case
    And no second case is opened
