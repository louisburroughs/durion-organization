# id: pt:catalog/specification/emergency-referral-and-response
# status: accepted
# version: 1.0.0
# steward: pt:role/team-governance-liaison
# capability: pt:capability/emergency-referral-and-response
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review, "What is reserved to the
#          Management Team in an emergency?"), ontologies/product-team/domain-models/context-map.md (section 4,
#          Consensus decisions & escalation, emergency referrals row), ontologies/product-team/knowledge-graph/graph.yaml
#          (candidate), mgmt:catalog/contract/emergency-declaration-and-coordination (guarantees 2, 3 and 6)
# rules: mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk,
#        mgmt:catalog/policy/outside-communications-in-the-corporations-name
# Not covered, because undecided: the criteria for an emergency; who in the team may decide to refer; what the team
# may do while waiting for a declaration; what a binding decision may require of the team; how the team learns the
# emergency is closed. See Open questions in capabilities/emergency-referral-and-response.md.
Feature: Emergency referral and response

  Scenario: A situation that crosses teams is referred to the Management Team and the team keeps handling its incident
    Given the team is handling a product incident
    And a person in the team has judged that the situation crosses teams or cannot wait for consensus
    When the Team governance liaison refers it to the Management Team
    Then the emergency referral is with Enterprise risk
    And the team keeps handling its product incident
    And the team has declared no emergency

  @proposed
  Scenario: A drafted referral is not a referral
    Given an AI agent has flagged signals and drafted an emergency referral
    When no person in the team has judged that the situation cannot wait
    Then nothing is referred to the Management Team
    And the draft stays in the team

  @proposed
  Scenario: A referral that is not declared an emergency stays with the team
    Given the team has referred a situation to the Management Team
    When the Management Team does not declare an emergency
    Then the team records that the referral was not declared
    And the incident stays with the team below the level of a declared emergency

  Scenario: A binding decision from a declared emergency is carried out in the team
    Given the Management Team has declared an emergency on the team's referral
    When a binding decision that binds the team comes back from Enterprise risk
    Then the binding decision is recorded in the team as a decision received, not as a decision the team reached
    And the Work coordinator fits it into the team's planned work

  Scenario: The team does not approve outside messages in a declared emergency
    Given the Management Team has declared an emergency on the team's referral
    When something is to be said outside about the emergency
    Then it is approved in Brand & corporate communications, not in the team
    And the team delivers the approved messages to its own customers
