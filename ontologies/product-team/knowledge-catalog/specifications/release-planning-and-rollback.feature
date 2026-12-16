# id: pt:catalog/specification/release-planning-and-rollback
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/release-planning-and-rollback
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/contract/release-deployment; pt:catalog/contract/incident-response; tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 1); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10, Product Ontology 11, Product Ontology 14); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-017, pt2-036)
# Roles are from the Product Team graph (accepted, approval round 4a). No times, thresholds or risk levels are stated because none is recorded.
# The Delivery engineer's acceptance of the deployment risk rests on the graph's candidate mode (AI-led and human-approved)
#          and its reason ("a role accepts the deployment risk for each release"); that it is this role is Proposed.
# Not specified because undecided: how a higher-risk release is agreed;
#          notice of a release to customers themselves; when a roll-back is chosen over a fix; the state of production
#          after a failed deployment.
Feature: Release planning and rollback
  Planning each release, weighing its deployment risk, preparing the way back
  and telling those affected what is changing.

  # Graph mode reason; pt:journey/production-release, stage 1.
  @proposed
  Scenario: A release plan stands only once the Delivery engineer has accepted its deployment risk
    Given Product engineering has passed a release to DevOps
    And a plan for it, with its deployment risk weighed, has been drafted
    And the Delivery engineer has not accepted the deployment risk
    Then the plan does not stand and the release is not ready for Release deployment
    When the Delivery engineer accepts the deployment risk
    Then the release plan stands and the release is ready for Release deployment

  # Graph description ("preparing the way back"); Site reliability engineer, "Roll-back readiness";
  # pt:journey/production-release, stage 1 before stage 4.
  Scenario: Every planned release has a prepared way back before it is deployed
    Given a release is being planned
    When its plan is put forward for the Delivery engineer
    Then the plan includes the way back to the version running before it
    And the Site reliability engineer's view of roll-back readiness is part of it

  # pt:journey/production-release, stage 6 and outcome; pt:journey/product-incident, stage 4;
  # Site reliability engineer, "post-release health checks"; pt:catalog/contract/incident-response, guarantee 1.
  Scenario: A roll-back returns production to the prepared way back
    Given a release has failed in production, or a product incident is being handled and the release is to be taken back
    And a way back was prepared for the release
    When the roll-back has been approved
    Then production runs the version the way back leads to
    And the Site reliability engineer checks production health after the roll-back
    And a product incident stays with the Incident coordinator until service is restored

  # Product Team decisions-steward-survey.md, Product Development 1.
  Scenario: During a product incident the Incident coordinator decides the roll-back and the Delivery engineer carries it out
    Given a product incident is being handled
    And a way back was prepared for the release
    When the Incident coordinator decides to roll the release back
    Then the roll-back counts as approved
    And the Delivery engineer carries it out

  # Graph edge to Customer support ("destination of notice of what a release changes"); pt:journey/production-release, stage 3.
  Scenario: Customer support is told what a release changes
    Given a release plan stands
    When the release is to go to production
    Then Customer support is told what the release changes

  # Product Team decisions-steward-survey.md, Product Ontology 10 and 11.
  Scenario: The pre-release report is weighed in the release plan and blocks nothing by itself
    Given Catalog stewardship & change control has gathered its findings into a pre-release report
    And no approved standard makes a check in the report blocking
    When the release is planned
    Then the report is weighed with the release's deployment risk
    And no finding in it blocks the release by itself

  # Product Team decisions-steward-survey.md, Product Ontology 14.
  Scenario: A roll-back is reported to Catalog stewardship, which reverts the catalog only if the meaning is withdrawn
    Given a release that changed the catalog's meaning has been rolled back
    When the roll-back is reported to Catalog stewardship & change control
    Then the help content reverts with the release
    And the catalog reverts only if the meaning is withdrawn

  # Product Team context map, design principle 2; tech cross-domain contract, Permitted interactions.
  Scenario: An offered release and roll-back practice is advice the team adopts by choice
    Given the Technical Team offers a release or roll-back practice
    When the team plans its releases
    Then the team decides whether to use the practice
    And the Technical Team plans, deploys and rolls back nothing in the product

  # FINAL-SET.md (pt-029); open register 2, pt2-017 and pt2-036: delivery risk is a periodic input to the team's risk report.
  Scenario: Periodic delivery risk is an input to the team's risk report
    Given the team's periodic risk report is being prepared
    And deployment risk has been weighed for the period's releases
    When the Delivery engineer approves the drafted delivery-risk input
    Then the input goes to Project management for the team's risk report
    And nothing goes to Enterprise risk from here as a periodic report
    And an event keeps its own route
