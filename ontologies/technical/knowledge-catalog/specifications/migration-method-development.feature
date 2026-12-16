# id: tech:catalog/specification/migration-method-development
# status: accepted
# version: 1.0.0
# steward: tech:role/portability-method-steward
# capability: tech:capability/migration-method-development
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Technology portability & migration methods;
#          purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from
#          review on the mandatory cross-team change),
#          ontologies/technical/domain-models/journey-map.md (Developing a technology migration method,
#          stages 2 to 4 and outcome), ontologies/management/domain-models/journey-map.md (Running a
#          mandatory cross-team change, stage 3),
#          ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-010, W row):
#          the measure is a product's catalog and graph before the transfer (Experimentation & Innovation 9);
#          a trial on a sample application is marked "ontology check missing" (open register tech-053),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126):
#          Cross-team migration method drafts and supplies the method of a declared mandatory change
#          (Experimentation & Innovation 8 for the trial before supply),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-83, tech3-066):
#          what a transfer must preserve; a loss is listed as a gap and the check blocks nothing
#          (scenario added for the fourth open register, tech4-034),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8 and 9),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-30 item 4)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management (points 2
#        and 3); tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1);
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# "Migration method" and "portability need" are proposed names.
# Not covered, because undecided: how the portability need and the ontology checks reach this subdomain.
# See Open questions in capabilities/migration-method-development.md.
Feature: Migration method development

  @proposed
  Scenario: A method drafted with AI help is not a migration method until the Portability method steward has decided it
    Given a portability need is stated
    And an AI agent has helped draft a way to transfer the application to the other technology
    When the Portability method steward has not decided the draft
    Then no migration method is recorded for the need

  Scenario: A decided migration method is shown as untried until transfer experiments have tried it
    Given the Portability method steward has decided a migration method for a portability need
    And no transfer experiment has tried it
    When the migration method is read
    Then it is shown with the need it answers
    And it is shown as not yet tried

  Scenario: Developing a migration method does no work in a product and runs nothing in production
    Given a technology a product depends on is likely to be outgrown
    When a migration method is developed for that portability need
    Then no work of a transfer is done in any product by the Technical Team
    And nothing of the method runs in production
    And no date is set, no vendor is selected and no tooling is supplied by it

  Scenario: The method of a declared mandatory change is not drafted here
    Given the Management Team has declared a change every Product Team must make by a fixed date
    When Migration method development is asked to draft the method of that change
    Then no method is drafted here as the method of the change
    And Cross-team migration method drafts and supplies it

  Scenario: A migration method developed here asks nothing of any team by itself
    Given the Portability method steward has decided a migration method
    When a Product Team reads it
    Then the method is not shown as recommended by the Technical Team
    And the Product Team is not required to follow it on this capability's authority

  Scenario: A method tried only on a sample application is marked "ontology check missing"
    Given the Portability method steward has decided a migration method
    And transfer experiments have tried it only on a sample application that has no product catalog
    When the method is to be recorded as preserving the ontology
    Then it is marked "ontology check missing"
    And it is not recorded as preserving the ontology

  Scenario: A loss found against a product's catalog is listed as a gap and blocks nothing
    Given the Portability method steward has decided a migration method
    And a check against a product's catalog and graph finds something covered before that is uncovered after, a new inconsistency, or a scenario that passed before and now fails
    When the result of the check is recorded with the method
    Then each loss is listed as a gap with the method
    And the method is not recorded as preserving the ontology
    And the method stays recorded and nothing is blocked
