# id: tech:catalog/specification/incident-practice-guidance
# status: accepted
# version: 1.0.0
# steward: tech:role/reliability-practice-engineer
# capability: tech:capability/incident-practice-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD &
#          reliability" and "Production operations"; Decisions from review "Who approves technical standards?"),
#          ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"),
#          ontologies/product-team/domain-models/journey-map.md (Handling a product incident, stage 4),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason; candidate roles),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 2),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
# Not covered, because undecided: what the capability does during one team's live incident; incident
# classification; how far practices reach into security incidents and customer data loss.
# See Open questions in capabilities/incident-practice-guidance.md.
Feature: Incident practice guidance

  @proposed
  Scenario: An incident practice is offered only once the Reliability practice engineer has accepted it
    Given an incident handling or post-incident review practice has been drafted with the help of AI
    When the Reliability practice engineer accepts the practice
    Then the practice is offered to every Product Team
    And it reaches the team's SRE on the row "reliability and observability practices & tooling"
    And DevOps reads it through SRE

  Scenario: A lesson from a team's post-incident review comes in directly
    Given a Product Team's post-incident review points to a gap in shared practice or tooling
    When the team shares the lesson with the Technical Team
    Then Incident practice guidance takes the lesson in as an input
    And the lesson does not pass through Product Team innovation intake
    And a lesson about a reliability practice or runbooks is passed to Reliability practice guidance

  Scenario: Runbook practice is pointed to, not offered here
    Given a Product Team looks for a practice on writing or keeping up runbooks
    When it reads the offered incident practices
    Then they point to the runbook practice in Reliability practice guidance
    And no separate runbook practice is offered by Incident practice guidance

  @proposed
  Scenario: A drafted practice that is not accepted, or is declined, is offered to no team
    Given an incident practice has been drafted
    When the Reliability practice engineer has not accepted it, or declines it
    Then the practice is offered to no Product Team
    And the practices already offered are unchanged

  Scenario: A Product Team handles its own incident with the practices it chooses
    Given incident practices are offered
    When a Product Team handles a product incident
    Then the team's Incident coordinator and Site reliability engineer handle it in the product
    And the Technical Team handles, commands and reviews no incident and decides nothing in it

  Scenario: An offered practice binds no team
    Given an incident practice is offered
    When a Product Team chooses not to use it
    Then the team is not required to use it
    And only a standard approved in the Management Team's Standards subdomain would bind the team

  Scenario: An offered practice does not change how security incidents are handled
    Given an incident practice is offered
    When a product incident involves security
    Then the incident is still handled jointly with Business Support's Security operations & incident response

  # Open register tech-076: a published constraint and a practice; no run-time forwarding by Technical tooling.
  Scenario: An offered practice names where a security cause passes to Security operations
    Given an incident practice is offered
    When a cause found in a product incident may be a security matter
    Then the practice names where it passes to Security operations & incident response, in the security-event format Business Support publishes
    And the Technical Team does not decide whether the cause is a security incident
    And Technical tooling forwards no security event at run time
