# id: tech:catalog/specification/agent-tooling-fault-notification
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/agent-tooling-fault-notification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Who owns AI governance
#          for product AI agents?" and "Who watches the risk from AI agents and from the AI model providers they
#          depend on?"),
#          ontologies/technical/domain-models/journey-map.md (Learning from a product agent incident),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason; relations),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1 and 2;
#          Experimentation & Innovation 5; Delivery Practices & Tooling 3),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-039; P-14; P-78)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: how findings about agent tooling reach Automation & agent tooling from Incident
# practice guidance; how the warning reaches a Product Team; when the recommendation is withdrawn instead; adopters the register does not show.
# See Open questions in capabilities/agent-tooling-fault-notification.md.
Feature: Agent tooling fault notification

  @proposed
  Scenario: Nothing reaches a team until the Agent tooling engineer confirms the fault and approves the notice
    Given analysis of a Product Team's agent incident suggests that recommended agent tooling is faulty
    And a warning and a corrected version have been drafted with AI
    And the Agent tooling engineer has not confirmed the fault or approved the draft
    When the warning is to be sent to the adopting teams
    Then no team receives the warning or the corrected version

  Scenario: A fault the Agent tooling engineer does not confirm is not notified
    Given a warning and a corrected version have been drafted for suspected faulty agent tooling
    When the Agent tooling engineer does not confirm the fault
    Then nothing is sent to any team
    And the recommended agent tooling stands as it was

  Scenario: An approved notice reaches every team the register shows as having adopted the tooling
    Given the Agent tooling engineer has confirmed the fault and approved the warning and the corrected version
    And the recommendation and adoption register shows the teams that adopted the tooling
    When the notice is sent
    Then every one of those adopting teams receives the warning and the corrected version
    And the notice names teams, never a person

  Scenario: The warning goes at once with the risk and a workaround, before the corrected version
    Given the Agent tooling engineer has confirmed the fault and approved the warning
    And no corrected version is ready yet
    When the warning is sent
    Then every adopting team the register shows receives it at once, with the risk and a workaround
    And the corrected version is sent to them when it is ready

  Scenario: A fault confirmed from an incident goes on to fault correction
    Given analysis of a Product Team's agent incident has led the Agent tooling engineer to confirm a fault in recommended agent tooling
    When the incident learning reaches the correction of the tooling
    Then the confirmed fault is handed to the correction of faulty agent tooling

  Scenario: The adopting team applies the correction in its own product
    Given an adopting team has received an approved warning and corrected version
    When the team decides what to do
    Then the team applies the correction in its own product, or does not
    And the Technical Team changes nothing in the product
    And the team is advised, not required, to take up the corrected version

  Scenario: The team keeps oversight of its own agent and its own risk report
    Given the fault was found from a Product Team's review of an incident involving its AI agent
    When the notice is sent
    Then the Product Team still oversees its own agent and reports its own agent risk to Enterprise risk
    And the notice judges no team's agent and reviews no incident

  Scenario: A security-relevant fault is referred once to Vulnerability tracking
    Given the Agent tooling engineer has confirmed a fault that could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability
    When the fault notice is approved
    Then the finding is referred once to Business Support's Vulnerability tracking, with no personal data
    And the warning to the adopting teams is not held back for the referral

  Scenario: A fault in doubt is referred
    Given the Agent tooling engineer has confirmed a fault and cannot tell whether it is security-relevant
    When the fault notice is approved
    Then the finding is referred to Business Support's Vulnerability tracking

  Scenario: Only allowed data is used to reproduce a fault
    Given a fault from a Product Team's agent incident is to be reproduced in a tools-development sandbox
    When customer or personal data from the incident is offered
    Then the data does not go into the sandbox
    And the fault is reproduced only with synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts
