# id: tech:catalog/specification/pipeline-ontology-checks
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-quality-toolsmith
# capability: tech:capability/pipeline-ontology-checks
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; Delivery Practices & Tooling;
#          purpose; scope decisions), ontologies/technical/domain-models/context-map.md ("ontology checks";
#          domain coupling), ontologies/technical/domain-models/journey-map.md (Releasing ontology quality and
#          validation tooling, stages 3 and 4; Integrating ontology checks into pipelines),
#          ontologies/product-team/domain-models/journey-map.md (Delivering a product feature, stage 6),
#          graph mode and mode reason (candidate)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 3 and 9;
#            Experimentation & Innovation 4), ontologies/product-team/domain-models/decisions-steward-survey.md
#            (Product Development 3 and 8); Experimentation & Innovation 9; open-register-2/FINAL-SET.md (tech2-022)
# Not covered, because undecided: the line with Ontology check integration; which capability carries the
# warning to teams running a faulty check.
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

  @proposed
  Scenario: The same checks give the same findings on the same ontology
    Given a release of the pipeline ontology checks
    And an ontology that has not changed
    When the checks are run on it again
    Then the ontology check findings are the same

  Scenario: A failed check is a finding the team weighs
    Given a Product Team has run the pipeline ontology checks
    And a check has failed
    When the team decides on its release
    Then the failed check is a finding the team weighs
    And whether a failed check blocks the team's pipeline is set by the team
    And the failed check is a non-conformance only where an approved standard requires the check

  Scenario: The checks reach a Product Team by both routes
    Given a release of the pipeline ontology checks exists
    When it is offered to Product Teams
    Then the packaged pipeline steps reach DevOps on "pipeline tooling, CI checks"
    And the tools reach Catalog stewardship & change control on "ontology validation tooling" from the coverage, freshness and consistency capabilities, not from this one

  Scenario: Findings reach the Technical Team only when the team shares them
    Given a Product Team has ontology check findings
    When the team has not chosen to share them
    Then nothing of the findings reaches the Technical Team
    And the team may share them on "ontology validation tooling" when it chooses

  Scenario: An adopted check is enforced by the team's own pipeline
    Given a Product Team has chosen to adopt a pipeline ontology check into its pipeline
    When the check fails on a change
    Then the check runs as one of Delivery pipeline operation's checks in DevOps
    And the failure returns the change in the team's pipeline
    And the Technical Team enforces nothing
