# id: tech:catalog/specification/new-hire-onboarding
# status: accepted
# version: 1.0.0
# steward: tech:role/onboarding-guide
# capability: tech:capability/new-hire-onboarding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; scope decision
#          "Production operations"), ontologies/technical/domain-models/context-map.md (Management Team,
#          "new hires placed"), ontologies/technical/domain-models/journey-map.md,
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 9),
#          ontologies/management/domain-models/domain-map.md (Human Resources),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7 and other 14),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8),
#          survey-knock-on/conflicts/OUTCOME.md (conflict 7), open-points/OUTCOME.md (point 1), open-points/leftovers/OUTCOME.md (L1, L2)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/invariant/only-management-ends-employment
# The order employment, placement proposed, admission by the team's consensus, then onboarding rests on
# Talent Development 7; lab access and the existing sandbox rest on Talent Development other 14.
# Not covered, because undecided: when onboarding ends; a hand-over before devices and accounts are
# provided; no lab environment ready; a person who leaves during onboarding; what the Management Team
# hands over about the person.
# See Open questions in capabilities/new-hire-onboarding.md.
Feature: New-hire onboarding

  Scenario: A new hire admitted by the Technical Team is welcomed and works in its lab environment
    Given the Management Team has handed a new hire to the Technical Team as an employee
    And the new hire's placement in the Technical Team has been decided by the role holder
    And the Technical Team has admitted the new hire by consensus
    When the Onboarding guide welcomes the new hire
    Then the new hire is welcomed into the Technical Team
    And the new hire works in an existing tools-development sandbox of the Technical Team

  Scenario: A developing employee admitted by the Technical Team is welcomed in the same way
    Given a developing employee has been proposed for the Technical Team by themselves or by their team, with their consent
    And the Technical Team has admitted the developing employee by consensus
    When the Onboarding guide welcomes the developing employee
    Then the developing employee is welcomed into the Technical Team
    And the developing employee works in an existing tools-development sandbox of the Technical Team

  Scenario: A hire the Technical Team selected itself is onboarded without a placement
    Given the Technical Team selected a person in its own hiring
    And the Management Team has handed the person to the Technical Team as an employee
    When the Onboarding guide welcomes the person
    Then no placement is proposed for the person
    And the person is welcomed into the Technical Team

  Scenario: A person placed but not admitted is not onboarded
    Given a person's placement in the Technical Team has been decided by the role holder
    And the Technical Team has not admitted the person by consensus
    When onboarding is asked for the person
    Then onboarding does not start
    And the person is not a member of the Technical Team

  Scenario: A declined person starts no onboarding and no development plan
    Given the Technical Team has declined a person's placement and recorded the decline in Placed person admission
    When onboarding or development planning is asked for the person
    Then neither starts
    And the person is not marked unfit

  Scenario: Lab access is granted outside onboarding
    Given a person admitted to the Technical Team is to start work in the lab environment
    When the person needs access to a tools-development sandbox
    Then the request is made as part of Sandbox provisioning
    And the access is granted in Identity & access management
    And no new sandbox is set up for the person

  Scenario: Onboarding gives no work in production
    Given a person admitted to the Technical Team is being onboarded
    When the person starts work in the lab environment
    Then the work is in the Technical Team's own non-production tools-development sandboxes
    And the person is given no work in production

  Scenario: An onboarded person passes on to capability assessment
    Given a person admitted to the Technical Team works in its lab environment
    When the welcome and the introduction to the lab environment are complete
    Then the person passes on to capability assessment

  Scenario: Onboarding leaves the person's employment with the Management Team
    Given a person admitted to the Technical Team is being onboarded
    When onboarding ends
    Then the person's employment and placement remain as the Management Team set them
