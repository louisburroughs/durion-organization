# id: tech:catalog/specification/new-hire-onboarding
# status: draft
# steward: TBD
# capability: tech:capability/new-hire-onboarding
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; scope decision
#          "Production operations"), ontologies/technical/domain-models/context-map.md (Management Team,
#          "new hires placed"), ontologies/technical/domain-models/journey-map.md,
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 9),
#          ontologies/management/domain-models/domain-map.md (Human Resources)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: whether a placed person also needs the Technical Team's own selection;
# when onboarding ends (lab environment only, or development plan and mentor too); a hand-over before
# devices and accounts are provided; no lab environment ready; a person who leaves during onboarding;
# what the Management Team hands over about the person.
# See Open questions in capabilities/new-hire-onboarding.md.
Feature: New-hire onboarding

  Scenario: A new hire handed to the Technical Team is welcomed and works in its lab environment
    Given the Management Team has handed a new hire to the Technical Team as an employee
    And the new hire is placed in the Technical Team
    When the Onboarding guide welcomes the new hire
    Then the new hire is welcomed into the Technical Team
    And the new hire works in the Technical Team's lab environment

  Scenario: A developing employee placed in the Technical Team is welcomed in the same way
    Given the Management Team has placed a developing employee in the Technical Team
    When the Onboarding guide welcomes the developing employee
    Then the developing employee is welcomed into the Technical Team
    And the developing employee works in the Technical Team's lab environment

  Scenario: Onboarding gives no work in production
    Given a person placed in the Technical Team is being onboarded
    When the person starts work in the lab environment
    Then the work is in the Technical Team's own non-production tools-development sandboxes
    And the person is given no work in production

  Scenario: An onboarded person passes on to capability assessment
    Given a person placed in the Technical Team works in its lab environment
    When the welcome and the introduction to the lab environment are complete
    Then the person passes on to capability assessment

  Scenario: Onboarding leaves the person's employment with the Management Team
    Given a person placed in the Technical Team is being onboarded
    When onboarding ends
    Then the person's employment and placement remain as the Management Team set them
