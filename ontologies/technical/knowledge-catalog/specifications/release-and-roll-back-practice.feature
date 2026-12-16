# id: tech:catalog/specification/release-and-roll-back-practice
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/release-and-roll-back-practice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode reason, roles; candidate),
#          ontologies/technical/domain-models/domain-map.md (Scope decisions "DevOps, CI/CD & reliability" and
#          "Production operations"; Decisions from review, "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (open host service "Tooling the teams run themselves"),
#          ontologies/product-team/domain-models/journey-map.md (Releasing a product version to production, stage 1),
#          pt:catalog/contract/release-planning-and-rollback
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# The Pipeline tooling engineer accepts or declines a practice; the Reliability practice engineer contributes its
#          deployment-risk judgement and roll-back criteria as a required input before acceptance (The Board, R-09,
#          fourth open register, tech4-087).
# Open register (9 December 2026): tech-075 (lessons from release incidents come in directly), tech-033 (Delivery
#          Practices & Tooling 4: tooling released directly, Semantic Versioning, second approver).
# Not covered, because undecided: how a team agrees a higher-risk release; withdrawing a superseded practice. Settled since: a
#          practice reaches DevOps on the row "pipeline tooling, CI checks", widened to "... and release
#          practice" (open register 2, Q-126); scenario added by the third open register, tech3-012.
# See Open questions in capabilities/release-and-roll-back-practice.md.
Feature: Release and roll-back practice
  Defining and demonstrating practices and pipeline tooling for planning a release,
  judging its deployment risk and rolling it back.

  # Graph mode reason ("needs a person's judgement"); accepting role decided by The Board, R-09.
  Scenario: A release and roll-back practice is offered only once the Pipeline tooling engineer has accepted it
    Given a release and roll-back practice has been drafted, with AI help
    And the Pipeline tooling engineer has not accepted it
    Then no Product Team is offered the practice
    When the Pipeline tooling engineer accepts it
    Then the practice is offered to every Product Team

  Scenario: A drafted practice that is not accepted, or is declined, is offered to no team
    Given a release and roll-back practice has been drafted
    When the Pipeline tooling engineer declines it
    Then no Product Team is offered it
    And the practices already offered are unchanged

  # The Board, R-09 (fourth open register, tech4-087): contract precondition 2 and guarantee 1.
  Scenario: The Reliability practice engineer's judgement is a required input before acceptance
    Given a release and roll-back practice has been drafted
    And the Reliability practice engineer has not yet given its deployment-risk judgement and roll-back criteria
    When the Pipeline tooling engineer is asked to accept the practice
    Then the practice is not accepted and no Product Team is offered it
    When the Reliability practice engineer gives its deployment-risk judgement and roll-back criteria
    Then the Pipeline tooling engineer may accept or decline the practice
    And the Reliability practice engineer does not itself accept or decline it

  # tech:catalog/policy/tools-development-sandboxes-are-non-production, point 1; scope decision "Production operations".
  Scenario: Roll-back tooling is built and tested only in a tools-development sandbox
    Given a release and roll-back practice carries roll-back tooling
    When the tooling is built and tested
    Then it is built and tested in a tools-development sandbox
    And nothing is run in production by the Technical Team

  # pt:catalog/contract/release-planning-and-rollback, preconditions 2 and 4 and guarantee 6; graph edge to DevOps.
  Scenario: The Product Team plans, accepts the risk of and rolls back its own releases
    Given a Product Team plans a release using an offered release and roll-back practice
    When the release's deployment risk is to be accepted, the release deployed or a roll-back approved
    Then that is done in the Product Team's own Release planning and rollback and Release deployment
    And the Technical Team plans, accepts the risk of, deploys and rolls back nothing in the product

  # Technical domain map, purpose and Decisions from review "Who approves technical standards?"; open host service.
  Scenario: An offered practice binds no team
    Given a release and roll-back practice has been offered to the Product Teams
    When a Product Team plans its releases
    Then the team decides whether to use the practice
    And no risk level or roll-back rule in the practice binds the team unless a standard approved in Standards does

  # Open register tech-075: a direct input on the DevOps row "pipeline tooling, CI checks", two-way; no innovation intake.
  Scenario: A lesson from a release or roll-back incident comes in directly
    Given a Product Team has a lesson from a failed or risky release
    When the team shares it on the row "pipeline tooling, CI checks"
    Then the lesson is an input to the release and roll-back practice
    And it does not pass through Product Team innovation intake

  # Delivery Practices & Tooling 4 (open register tech-033).
  Scenario: Roll-back tooling is released directly, versioned and approved by a second engineer
    Given a release and roll-back practice carries roll-back tooling
    When the tooling is released to the Product Teams
    Then it is released directly on the row "pipeline tooling, CI checks"
    And it carries a Semantic Versioning number
    And a Pipeline tooling engineer other than the builder has approved it

  # Open register 2, Q-126 (row label widened to "pipeline tooling, CI checks and release practice"); third open register, tech3-012.
  Scenario: An accepted practice reaches DevOps on the widened pipeline tooling row
    Given the Pipeline tooling engineer has accepted a release and roll-back practice
    When the practice is offered to the Product Teams
    Then it reaches each Product Team's DevOps on the row "pipeline tooling, CI checks and release practice"
    And the team decides whether to use it
