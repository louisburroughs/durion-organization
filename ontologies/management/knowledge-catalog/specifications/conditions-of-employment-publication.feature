# id: mgmt:catalog/specification/conditions-of-employment-publication
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/conditions-of-employment-publication
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Does new-hire
#          intake approve the hire a team has selected?"),
#          ontologies/management/domain-models/context-map.md (Product Teams and Talent acquisition)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions, mgmt:catalog/policy/hiring-within-corporate-procedures
# Not covered, because undecided: the list of conditions and their sources; where they are published;
# a condition that changes while a hire is under way; conditions that differ by place or role.
# See Open questions in capabilities/conditions-of-employment-publication.md.
Feature: Conditions of employment publication

  Scenario: The published conditions reach the teams with the hiring procedures
    Given a condition of employment has been published
    When a Product Team receives the hiring procedures
    Then the team receives the published conditions of employment with them

  Scenario: Only a published condition can be tested at intake
    Given a requirement has not been published as a condition of employment
    When a hire is put forward for approval at intake
    Then the hire is not tested against that requirement
    And the hire is not declined on it

  Scenario: Publishing a condition does not move the choice of person
    Given the conditions of employment have been published
    When a Product Team selects a person
    Then the choice of person remains the team's decision
