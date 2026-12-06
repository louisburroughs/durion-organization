# id: tech:catalog/specification/release-and-roll-back-practice
# status: draft
# steward: TBD
# capability: tech:capability/release-and-roll-back-practice
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode reason, roles; candidate),
#          ontologies/technical/domain-models/domain-map.md (Scope decisions "DevOps, CI/CD & reliability" and
#          "Production operations"; Decisions from review, "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (open host service "Tooling the teams run themselves"),
#          ontologies/product-team/domain-models/journey-map.md (Releasing a product version to production, stage 1),
#          pt:catalog/contract/release-planning-and-rollback
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# The Pipeline tooling engineer as the role that accepts a practice is Proposed (accountable role; graph mode reason
#          "needs a person's judgement").
# Not covered, because undecided: whether the Reliability practice engineer must agree before a practice is offered;
#          the route by which a practice reaches DevOps; how lessons from a failed release come in; how a team agrees
#          a higher-risk release; withdrawing a superseded practice.
# See Open questions in capabilities/release-and-roll-back-practice.md.
Feature: Release and roll-back practice
  Defining and demonstrating practices and pipeline tooling for planning a release,
  judging its deployment risk and rolling it back.

  # Graph mode reason ("needs a person's judgement"); accepting role Proposed.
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
