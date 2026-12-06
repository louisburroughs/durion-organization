# id: tech:catalog/specification/pipeline-ontology-checks
# status: draft
# steward: TBD
# capability: tech:capability/pipeline-ontology-checks
# sources: ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; Delivery Practices & Tooling;
#          purpose; scope decisions), ontologies/technical/domain-models/context-map.md ("ontology checks";
#          domain coupling), ontologies/technical/domain-models/journey-map.md (Releasing ontology quality and
#          validation tooling, stages 3 and 4; Integrating ontology checks into pipelines),
#          ontologies/product-team/domain-models/journey-map.md (Delivering a product feature, stage 6),
#          graph mode and mode reason (candidate)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: how a failed check bears on a team's release decision; which row carries the
# checks to a Product Team; the line with Ontology check integration; whether findings come back to the
# Technical Team; how teams running a faulty check are warned.
# See Open questions in capabilities/pipeline-ontology-checks.md.
Feature: Pipeline ontology checks

  Scenario: Only validated measurements are packaged as pipeline checks
    Given a coverage, freshness or consistency measurement has been validated on more than one ontology
    When it is packaged as pipeline ontology checks
    Then a release of the pipeline ontology checks says what each check tests
    And no measurement that has not been validated is in the release

  Scenario: A release of the checks is made available to pipeline tooling
    Given a release of the pipeline ontology checks exists
    When it is made available
    Then CI/CD practices & pipeline tooling can package it as pipeline steps
    And no Product Team is required to run it

  Scenario: A Product Team runs the ontology checks in its own pipeline
    Given a Product Team has taken the pipeline ontology checks into its own pipeline
    And a built feature is to be tested against the product's contracts and catalog rules
    When the team runs the checks on its own ontology
    Then the team has the ontology check findings
    And the Technical Team runs no pipeline and nothing in production

  Scenario: Ontology check findings change nothing and stay with the team
    Given a Product Team has run the pipeline ontology checks
    When the ontology check findings are produced
    Then no entry of the team's ontology is changed by the checks
    And the Technical Team approves or blocks nothing in the team's release
    And the Product Team remains accountable for its ontology

  Scenario: The same checks give the same findings on the same ontology
    Given a release of the pipeline ontology checks
    And an ontology that has not changed
    When the checks are run on it again
    Then the ontology check findings are the same
