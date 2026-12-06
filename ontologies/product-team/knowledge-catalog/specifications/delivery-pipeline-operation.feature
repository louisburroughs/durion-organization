# id: pt:catalog/specification/delivery-pipeline-operation
# status: draft
# steward: TBD
# capability: pt:capability/delivery-pipeline-operation
# sources: ontologies/product-team/domain-models/domain-map.md (DevOps; Product Development),
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate mode, secondary mode and reason),
#          ontologies/technical/domain-models/journey-map.md (Supplying tooling for a mandatory cross-team change, stage 5),
#          tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks (Permitted interactions),
#          pt:catalog/contract/release-deployment (precondition 1)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
# Not covered, because undecided: whether the team must use the tooling supplied for a mandatory change;
# what counts as evidence that the change is done; how the tooling reaches DevOps; how progress reaches
# Project management; who besides the Delivery engineer approves a pipeline change.
# See Open questions in capabilities/delivery-pipeline-operation.md.
Feature: Delivery pipeline operation

  Scenario: A built change is built and checked in the team's pipeline
    Given Product engineering has passed on a built change
    When the team's pipeline runs on it
    Then the change is built and its checks are run as code
    And the result is recorded for the change

  Scenario: A change to a pipeline stands only once the Delivery engineer approves it
    Given a change to the team's pipeline has been drafted with AI help
    When the Delivery engineer has not approved it
    Then the pipeline runs as before
    And the drafted change does not stand

  Scenario: The team runs the Technical Team's tooling in its own pipeline
    Given the Technical Team has made pipeline tooling available to the team
    When the Delivery engineer has approved taking the tooling into the team's pipeline
    Then the team runs the tooling in its own pipeline
    And the Technical Team runs nothing for the team

  Scenario: A declared mandatory change is built and checked in the team's own pipeline
    Given a change has been declared mandatory and is part of the team's approved planned work
    And the team has taken the tooling supplied for it into its own pipeline
    When the team's pipeline runs on the change the team has built
    Then the change is built and checked in the team's own pipeline
    And nothing is run in the product by the Technical Team

  Scenario: The pipeline deploys only a release approved for deployment
    Given a verified change has not been approved for deployment
    When the pipeline would deploy it
    Then nothing is deployed and production runs as before
