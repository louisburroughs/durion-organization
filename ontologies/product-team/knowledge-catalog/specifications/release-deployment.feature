# id: pt:catalog/specification/release-deployment
# status: draft
# steward: TBD
# capability: pt:capability/release-deployment
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/technical/domain-models/journey-map.md; mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management; tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Roles are candidates from the Product Team graph. No times or thresholds are stated because none is recorded.
# "Approved release" rests on the graph's mode reason; who approves a release is not recorded.
# Not specified because undecided: who approves a release and how a higher-risk release is agreed; what delivery
#          risk is reported and when; what happens when a team will miss a mandatory change's date; the state of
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

  # Journey tech:journey/shared-vendor-reselection, stage 6. Rules: mgmt policies/mandatory-cross-team-change-declared-in-shared-services-management (points 2 and 3); tech policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement (point 4).
  Scenario: The team switches its own product to a replacement vendor's integration
    Given the Management Team has declared a mandatory change to a replacement vendor for a shared component, with its date
    And the team's release carrying the switch-over has been approved for deployment
    When the release is deployed
    Then the product runs on the replacement vendor's integration
    And the Technical Team has deployed nothing in the product
