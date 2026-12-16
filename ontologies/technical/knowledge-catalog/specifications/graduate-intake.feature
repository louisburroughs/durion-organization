# id: tech:catalog/specification/graduate-intake
# status: accepted
# version: 1.0.0
# steward: tech:role/onboarding-guide
# capability: tech:capability/graduate-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          5 December 2026, placement is not part of hiring),
#          ontologies/technical/domain-models/context-map.md (External parties, "graduate hires";
#          Management Team, "new hires placed"),
#          ontologies/technical/domain-models/journey-map.md (Bringing graduate hires into the Technical Team),
#          ontologies/management/domain-models/journey-map.md (Placing a person in the Technical Team),
#          ontologies/management/domain-models/domain-map.md (Human Resources, Talent acquisition),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7 and 11;
#          Experimentation & Innovation 11),
#          open-register-3/FINAL-SET.md (P-73: no waiting period; a new readiness finding or assessment counts as a change),
#          open-register-4/FINAL-SET.md (tech4-068: a person declined at placement can have no readiness finding,
#          so the change is a new assessment made outside the Technical Team, or any other change against the record)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what makes a hire a graduate hire; what a university passes, and what may
# be shared about a named graduate; a graduate who leaves before intake ends; what an intake record holds.
# See Open questions in capabilities/graduate-intake.md.
Feature: Graduate intake

  Scenario: A graduate hire admitted by the Technical Team is received into onboarding
    Given the role holder has decided the placement of a graduate hire in the Technical Team as an employee
    And the Technical Team has admitted the graduate hire by consensus
    When the Onboarding guide receives the graduate hire
    Then the graduate hire has entered onboarding
    And an Onboarding guide is assigned to the graduate hire
    And an initial assessment is scheduled with the Capability assessor

  Scenario: Nobody is received who has not been handed to the team as an employee
    Given a graduate has not been handed to the Technical Team as an employee
    When the graduate is put to graduate intake
    Then the graduate is not received into onboarding
    And the hiring of the graduate is left to corporate hiring procedures

  Scenario: A graduate not admitted by the team is not received
    Given the placement of a graduate hire in the Technical Team has been decided
    And the Technical Team has not admitted the graduate hire by consensus
    When the graduate is put to graduate intake
    Then the graduate is not received into onboarding
    And graduate intake takes no part in identifying whom to place

  Scenario: A declined placement starts nothing in graduate intake
    Given the placement of a graduate hire in the Technical Team has been decided
    And the Technical Team has declined the placement by consensus, with a team-level reason and no comparison of people
    When the placement returns to Technical Team placement as an uncompleted placement
    Then graduate intake and onboarding do not start
    And no applicant record is created for the person
    And the person's employment is unchanged

  Scenario: A further placement into the same team is a new admission consensus
    Given the Technical Team has declined a placement of a graduate hire
    When a further placement of the person into the Technical Team is proposed
    Then the Technical Team reaches a new admission consensus
    And the earlier decline is not appealed
    And the Technical Team decides whether and when a further placement may be asked

  Scenario: A declined placement is recorded without profiling or marking the person
    Given the Technical Team has declined the placement of a graduate hire
    When the decline is recorded in Placed person admission
    Then the record holds a team-level reason, whether the team would consider another ask and what would have to change
    And the person is not marked unfit
    And no count of declines is kept
    And no onboarding or development plan is started for the person

  Scenario: A further ask for the same person states what has changed
    Given the Technical Team has declined the placement of a graduate hire and recorded what would have to change
    When the same person is put to the Technical Team again from Talent acquisition without stating what has changed against that record
    Then the ask is not put to the Technical Team
    And the role holder may still place the person elsewhere or leave the person where they are

  Scenario: A further ask that states a change needs no waiting period
    Given the Technical Team has declined the placement of a graduate hire and recorded what would have to change
    And a new assessment of the person has been made outside the Technical Team since the decline
    When the same person is put to the Technical Team again from Talent acquisition, stating that change
    Then the ask is put to the Technical Team without any waiting period
    And the Technical Team reaches a new admission consensus

  Scenario: A person declined at placement has no readiness finding to state as a change
    Given the Technical Team has declined the placement of a graduate hire and recorded what would have to change
    When a further ask for the same person is prepared
    Then no readiness finding of the person can be stated as the change, because the person is not a Technical Team member
    And the change stated is a new assessment made outside the Technical Team, or another change measured against the decline record

  Scenario: A hiring university is not a research partner
    Given graduates are hired from a university with which no research partnership is recorded
    When graduate intake gives feedback on how the graduates fared
    Then Research partnership coordination is not used
    And the feedback is drawn from Talent Development's own facts

  Scenario: Nothing goes to a research partner without an agreed partnership and a research agreement
    Given feedback on how graduates fared is to be given to a research partner
    When the Management Team has not agreed the partnership, or no research agreement is in place
    Then nothing about the graduates is told to the research partner
    And any feedback given later is drawn from Talent Development's own facts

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
