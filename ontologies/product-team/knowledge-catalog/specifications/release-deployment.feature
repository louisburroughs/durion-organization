# id: pt:catalog/specification/release-deployment
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/release-deployment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/technical/domain-models/journey-map.md; mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management; tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9); ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 5)
# sources (added): ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 14)
# Roles are from the Product Team graph (accepted, approval round 4a). No times or thresholds are stated because none is recorded.
# "Approved release" rests on the graph's mode reason and on Product Development 9 (approved by the Product engineer).
# Not specified because undecided: how a higher-risk release is agreed; what happens when a team will miss a mandatory change's date; the state of
#          production after a failed deployment.
Feature: Release deployment
  Deploying the product's releases to production.

  # Graph mode reason: "An approved release is deployed by the pipeline as code".
  Scenario: An approved release is deployed to production by the pipeline
    Given a release of the product has been approved for deployment
    When it is deployed
    Then the release is running in production
    And the Site reliability engineer can watch production health during and after the deployment

  Scenario: A release that has not been approved is not deployed
    Given a release of the product has not been approved for deployment
    When its deployment is asked for
    Then nothing is deployed
    And production runs as before

  # Product Team decisions-steward-survey.md, Product Development 9.
  Scenario: Every change bound for production counts as done only once deployed here
    Given a change bound for production, such as a customer integration or a mandatory change
    And the Product engineer has approved it
    When DevOps deploys it through Release deployment
    Then it may be handed back or reported as carried out
    And DevOps runs it and SRE supports it like the rest of the product

  # Product Team decisions-steward-survey.md, Product Development 9.
  Scenario: A change not yet deployed is not handed back or reported as carried out
    Given a customer integration or a mandatory change has been approved but not deployed through Release deployment
    When its hand-back or its completion is asked for
    Then it is not handed back and not reported as carried out

  # Technical decisions-steward-survey.md, Delivery Practices & Tooling 5.
  Scenario: For a contract change the documentation and permissions checks run before deployment
    Given a contract change has been built and its documentation updated
    When the release is to be deployed
    Then the Documentation and permissions checks have run in the team's own pipeline after the documentation update
    And they ran before the deployment

  # Journey tech:journey/shared-vendor-reselection, stage 6. Rules: mgmt policies/mandatory-cross-team-change-declared-in-shared-services-management (points 2 and 3); tech policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement (point 4).
  Scenario: The team switches its own product to a replacement vendor's integration
    Given the Management Team has declared a mandatory change to a replacement vendor for a shared component, with its date
    And the team has recorded its consensus to switch
    And the Product engineer has approved the release carrying the switch-over for deployment
    When the release is deployed
    Then the product runs on the replacement vendor's integration
    And the Technical Team has deployed nothing in the product

  # OUTCOME.md, conflict 14.
  Scenario: A switch-over release without the team's recorded consensus is not deployed
    Given the Product engineer has approved a release carrying a switch-over to a replacement vendor
    And the team has not recorded its consensus to switch
    When its deployment is asked for
    Then nothing is deployed
    And production runs as before

  # OUTCOME.md, conflict 14.
  Scenario: The team's consensus to switch does not replace the Product engineer's approval
    Given the team has recorded its consensus to switch
    And the Product engineer has not approved the release carrying the switch-over
    When its deployment is asked for
    Then nothing is deployed

  # OUTCOME.md, conflict 14.
  Scenario: The Product engineer's approval does not override a consensus not to switch
    Given the team has recorded its consensus not to switch yet
    And the Product engineer has approved a release carrying the switch-over
    When its deployment is asked for
    Then nothing is deployed as a switch-over

  # OUTCOME.md, conflict 14.
  Scenario: No Technical Team, Procurement or Standards approval is needed for a product's switch-over release
    Given the team has recorded its consensus to switch and the Product engineer has approved the release
    When the release is deployed
    Then no approval from the Technical Team, Procurement or Standards was needed
