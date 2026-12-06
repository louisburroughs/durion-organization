# id: tech:catalog/specification/reliability-practice-guidance
# status: draft
# steward: TBD
# capability: tech:capability/reliability-practice-guidance
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD &
#          reliability" and "Production operations"; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/journey-map.md (Improving practice from reliability incidents, stage 4;
#          Adopting reliability practice, stages 2 and 3 and outcome),
#          ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"),
#          ontologies/product-team/knowledge-catalog/glossary.md (Runbook; Reliability target (team's own)),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason; candidate roles)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: the line with Incident practice guidance on runbooks; the route that carries
# reliability practices to SRE; how a lesson from a team's post-incident review comes in; how a team's own targets
# relate to service levels promised to customers; what is checked before acceptance.
# See Open questions in capabilities/reliability-practice-guidance.md.
Feature: Reliability practice guidance

  Scenario: A reliability practice is offered only once the Reliability practice engineer has accepted it
    Given a reliability practice on service-level targets or runbooks has been drafted with the help of AI
    When the Reliability practice engineer accepts the practice
    Then the practice is offered to every Product Team

  Scenario: A drafted practice that is not accepted, or is declined, is offered to no team
    Given a reliability practice has been drafted
    When the Reliability practice engineer has not accepted it, or declines it
    Then the practice is offered to no Product Team
    And the practices already offered are unchanged

  Scenario: A Product Team sets its own targets and runbooks with the practices it chooses
    Given reliability practices are offered
    When a Product Team sets its own reliability targets and writes its runbooks
    Then the team sets the targets and its Site reliability engineer approves the runbooks in the team's own work
    And the Technical Team sets no target, approves no runbook and runs nothing in the product

  Scenario: An offered practice binds no team
    Given a reliability practice is offered
    When a Product Team chooses not to use it
    Then the team is not required to use it
    And only a standard approved in the Management Team's Standards subdomain would bind the team
