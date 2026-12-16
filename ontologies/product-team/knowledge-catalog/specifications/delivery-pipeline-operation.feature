# id: pt:catalog/specification/delivery-pipeline-operation
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/delivery-pipeline-operation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (DevOps; Product Development),
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate mode, secondary mode and reason),
#          ontologies/technical/domain-models/journey-map.md (Supplying tooling for a mandatory cross-team change, stage 5),
#          tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks (Permitted interactions),
#          pt:catalog/contract/release-deployment (precondition 1),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3, 8),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-056)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
# Not covered, because undecided: how progress reaches
# Project management; who besides the Delivery engineer approves a pipeline change.
# See Open questions in capabilities/delivery-pipeline-operation.md.
Feature: Delivery pipeline operation

  Scenario: A built change is built and checked in the team's pipeline
    Given Product engineering has passed on a built change
    When the team's pipeline runs on it
    Then the change is built and its checks are run as code
    And the result is recorded for the change

  @proposed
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

  # Product Team decisions-steward-survey.md, Product Development 8.
  Scenario: A Technical Team check the team has adopted returns a change that fails it
    Given the team has adopted a Technical Team check into its pipeline, from the row "pipeline tooling, CI checks"
    When a change fails that check
    Then the change is returned to Product engineering
    And it goes no further toward release

  # Product Team decisions-steward-survey.md, Product Development 8.
  Scenario: Ontology check results are read by Catalog stewardship & change control
    Given the team's pipeline runs an adopted ontology check
    When the result is recorded
    Then Catalog stewardship & change control can read it

  # Fourth open register tech4-056 (R-45): the Technical Team warns adopters; DevOps reads it as advice.
  @proposed
  Scenario: A warning of faulty delivery tooling is advice and DevOps decides what to do
    Given the team's pipeline uses a version of API contract tooling the team adopted
    When the Technical Team warns the adopters that the version has a fault
    Then DevOps decides whether to roll back or keep that tooling version
    And any roll-back stands only once the Delivery engineer approves it as a pipeline change
    And nothing in the team waits on the Technical Team

  # Product Team decisions-steward-survey.md, Product Development 3.
  Scenario: Tooling offered for a mandatory change is the team's to adopt
    Given the Technical Team offers tooling for a declared mandatory change
    When the team plans how to make the change
    Then the team decides whether to take the tooling into its pipeline
    And the change is still made by the fixed date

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
