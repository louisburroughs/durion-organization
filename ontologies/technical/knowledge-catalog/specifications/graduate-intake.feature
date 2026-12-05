# id: tech:catalog/specification/graduate-intake
# status: draft
# steward: TBD
# capability: tech:capability/graduate-intake
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          5 December 2026, placement is not part of hiring),
#          ontologies/technical/domain-models/context-map.md (External parties, "graduate hires";
#          Management Team, "new hires placed"),
#          ontologies/technical/domain-models/journey-map.md (Bringing graduate hires into the Technical Team),
#          ontologies/management/domain-models/journey-map.md (Placing a person in the Technical Team),
#          ontologies/management/domain-models/domain-map.md (Human Resources, Talent acquisition)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what the capability does while the person to place is being identified
# (stage 1 of the placement journey); whether a placed graduate also needs the Technical Team's own
# selection; what makes a hire a graduate hire; what a university or research partner passes or is told;
# a graduate who leaves before intake ends; what an intake record holds.
# See Open questions in capabilities/graduate-intake.md.
Feature: Graduate intake

  Scenario: A graduate hire placed in the Technical Team is received into onboarding
    Given the Management Team has placed a graduate hire in the Technical Team as an employee
    When the Onboarding guide receives the graduate hire
    Then the graduate hire has entered onboarding
    And an Onboarding guide is assigned to the graduate hire
    And an initial assessment is scheduled with the Capability assessor

  Scenario: Nobody is received who has not been handed to the team as an employee
    Given a graduate has not been handed to the Technical Team as an employee
    When the graduate is put to graduate intake
    Then the graduate is not received into onboarding
    And the hiring of the graduate is left to corporate hiring procedures

  Scenario: Scheduling an assessment assesses nobody
    Given a graduate hire has entered onboarding
    When an initial assessment is scheduled for the graduate hire
    Then no assessment of the graduate hire exists
    And the assessment is left to the Capability assessor's judgement

  Scenario: Intake leaves hiring, placement and employment where they are
    Given a graduate hire is being received into onboarding
    When graduate intake ends
    Then nobody has been hired or placed by graduate intake
    And the graduate hire's employment and placement remain as the Management Team set them
