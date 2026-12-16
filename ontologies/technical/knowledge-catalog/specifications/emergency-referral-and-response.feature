# id: tech:catalog/specification/emergency-referral-and-response
# status: accepted
# version: 1.0.0
# steward: tech:role/consensus-facilitator
# capability: tech:capability/emergency-referral-and-response
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk (points 1 and 3)
# sources: ontologies/technical/domain-models/context-map.md (Management Team, Consensus decisions & escalation,
#          emergency referrals row), ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode
#          reason of the capability), ontologies/technical/domain-models/journey-map.md (Referral and response in an
#          emergency), ontologies/management/domain-models/domain-map.md (Decisions from review on emergencies),
#          mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination,
#          mgmt:catalog/contract/emergency-declaration-and-coordination (guarantee 3),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-046)
# Not specified because undecided: what kind of matter the Technical Team refers; the criteria for "crosses teams
# or cannot wait for consensus"; which Technical Team role refers; what a binding decision may cover and how it
# sits with the team's consensus.
# See Open questions in capabilities/emergency-referral-and-response.md.
Feature: Emergency referral and response
  Referring to the Management Team a matter that crosses teams or cannot wait for the Technical Team's
  consensus, and carrying out the binding decisions the Management Team makes in a declared emergency.

  Scenario: A matter that crosses teams is referred to the Management Team
    Given a matter has arisen in the Technical Team that crosses teams or cannot wait for consensus
    When the Consensus facilitator refers it to the Management Team
    Then the emergency referral is with Enterprise risk
    And the Technical Team has declared nothing

  Scenario: The Technical Team does not declare or lead an emergency itself
    Given a matter has arisen in the Technical Team that crosses teams or cannot wait for consensus
    When the team is asked to declare or lead an emergency
    Then no emergency is declared by the team
    And the matter is referred to the Management Team instead

  @proposed
  Scenario: A drafted referral is not a referral
    Given an AI agent has drafted an emergency referral
    And no person in the team has judged that the matter crosses teams or cannot wait for consensus
    When the draft is ready
    Then nothing is referred to the Management Team

  Scenario: A referral that is not declared an emergency stays with the team
    Given the Technical Team has referred a matter to the Management Team
    When the Management Team decides not to declare an emergency
    Then no declared emergency exists for the matter
    And the matter stays with the Technical Team

  Scenario: A binding decision in a declared emergency is carried out and recorded in the team
    Given the Management Team has declared an emergency
    And it has made a binding emergency decision that binds the Technical Team
    When the decision is made known to the team
    Then the team carries it out, with its work replanned by the Work coordinator
    And the decision and what the team did are recorded in the team
