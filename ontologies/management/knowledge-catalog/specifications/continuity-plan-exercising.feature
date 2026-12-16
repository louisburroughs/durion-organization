# id: mgmt:catalog/specification/continuity-plan-exercising
# status: accepted
# version: 1.0.0
# steward: mgmt:role/continuity-and-emergency-coordinator
# capability: mgmt:capability/continuity-plan-exercising
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns business continuity?",
#          "Which Management subdomain declares and coordinates an emergency?"), ontologies/management/domain-models/
#          journey-map.md (Keeping the corporate continuity plan ready, stages 4 and 5; Declaring and coordinating an
#          emergency, stage 7 and its outcome), ontologies/management/knowledge-graph/graph.yaml (description, mode
#          reason, relates_to edges), ontologies/management/domain-models/decisions-steward-survey.md (Risk &
#          Compliance 1 and 7), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-042),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
# rules: mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk,
#        mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
# Who holds the exercise rests on the capability's candidate mode (AI-assisted; the graph: "the people who would act in
# a disruption must rehearse it themselves").
# Not covered, because undecided: how often the plan is exercised and on which scenarios.
# See Open questions in capabilities/continuity-plan-exercising.md.
Feature: Continuity plan exercising

  Scenario: What an exercise shows is fed back to the plan without revising it
    Given the corporation's continuity plan has been approved
    When the people who would act in a disruption rehearse a scenario prepared from the plan
    Then what the exercise showed is recorded against the plan last approved
    And it is passed to Corporate continuity planning as an input for revising the plan
    And the plan last approved still stands until a revision is approved

  Scenario: Exercise findings reach risk reporting
    Given what an exercise of the corporation's continuity plan showed has been recorded
    When the findings are fed back
    Then the Enterprise risk officer receives them for risk reporting
    And Governance receives them only through risk appetite reporting

  Scenario: What a declared emergency showed reaches the continuity plan and the teams keep their reviews
    Given a declared emergency has been recorded in Enterprise risk with its binding decisions
    And the teams it concerned hold their own post-incident reviews
    When what the emergency showed is fed back
    Then it is recorded against the plan last approved and passed to Corporate continuity planning
    And the Enterprise risk officer receives it for risk reporting
    And each team's post-incident review remains the team's

  @proposed
  Scenario: No exercise of the corporate plan is held when no plan has been approved
    Given no corporate continuity plan has been approved
    When an exercise of the corporate plan is asked for
    Then no exercise is held as an exercise of the corporate plan
    And the plan is first taken to approval in Corporate continuity planning

  Scenario: A product's own recovery is not rehearsed in the corporate exercise
    Given a product's recovery needs rehearsing against its approved backup and recovery requirements
    When the corporation's continuity plan is exercised
    Then the product's recovery is not rehearsed as part of the corporate exercise
    And it stays with the Product Team that meets the requirements
