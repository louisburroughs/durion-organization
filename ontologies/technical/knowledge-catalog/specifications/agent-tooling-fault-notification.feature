# id: tech:catalog/specification/agent-tooling-fault-notification
# status: draft
# steward: TBD
# capability: tech:capability/agent-tooling-fault-notification
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Who owns AI governance
#          for product AI agents?" and "Who watches the risk from AI agents and from the AI model providers they
#          depend on?"),
#          ontologies/technical/domain-models/journey-map.md (Learning from a product agent incident),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason; relations),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1 and 2)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: how incident findings reach the Technical Team; how the warning reaches a Product
# Team; when the recommendation is withdrawn instead; adopters the register does not show; referral of a security
# effect; incident data in a sandbox. See Open questions in capabilities/agent-tooling-fault-notification.md.
Feature: Agent tooling fault notification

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
