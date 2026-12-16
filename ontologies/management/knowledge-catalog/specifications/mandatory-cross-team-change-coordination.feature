# id: mgmt:catalog/specification/mandatory-cross-team-change-coordination
# status: accepted
# version: 1.0.0
# steward: mgmt:role/shared-services-agreement-owner
# capability: mgmt:capability/mandatory-cross-team-change-coordination
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Who runs a change that
#          every Product Team must make by a fixed date?"; "Which Technical Team subdomain supplies the method
#          and tooling ...?"), ontologies/management/domain-models/context-map.md (Product Teams and Shared
#          services management), ontologies/management/domain-models/journey-map.md (Running a mandatory
#          cross-team change, stages 2 to 5; Exiting or replacing a critical vendor, stage 5),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3, 4 and 5),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 6;
#          Team Management 14),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-16)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
# Decided (Shared Operations 4): the Management Team declares by consensus, only on a recorded decision (an
# approved standard that forces change, or a decision to exit a vendor); the declaration triggers the Technical
# Team's method (needs agreement from tech-experimentation-innovation).
# Not covered, because undecided: what happens when a team will miss the fixed date of a change forced by a
# vendor's exit; whether Business Support and the Technical Team are bound; how a fixed date is chosen, and whether it may move other than as C-16 allows.
# See Open questions in capabilities/mandatory-cross-team-change-coordination.md.
Feature: Mandatory cross-team change coordination

  Scenario: A change every Product Team must make is declared mandatory with its fixed date
    Given an approved standard or a decision to exit a vendor forces every Product Team to change by a fixed date
    When the Management Team declares the change mandatory by consensus in Shared services management
    Then every Product Team receives the mandatory cross-team change and its fixed date
    And the Technical Team's method for the change is started
    And the work of the change is left to each Product Team in its own product

  Scenario: Compliance declares a change that comes from a legal obligation
    Given a published legal obligation forces every Product Team to change by a fixed date
    When Compliance declares the change mandatory
    Then Shared services management publishes the change and its fixed date to every Product Team
    And Shared services management tracks each team's progress to the date

  Scenario: A team asks for a later date
    Given a mandatory cross-team change has been declared and published with its fixed date
    When a Product Team asks for a later date
    Then Shared services management takes the request

  Scenario: No change is declared without a recorded decision behind it
    Given a change is proposed as mandatory
    And no approved standard forces it, no decision to exit a vendor has been recorded and no published legal obligation forces it
    When its declaration is asked for
    Then it is not declared mandatory
    And it binds no team

  Scenario: A vendor's exit plan alone does not force a change
    Given an exit plan for a vendor every product depends on has been accepted
    And the Management Team has not decided by consensus to exit the vendor
    When a mandatory change is to be declared on the exit
    Then nothing is declared

  Scenario: A prepared change binds no team until the Management Team has declared it
    Given a mandatory cross-team change has been prepared with AI help
    And the Management Team has not declared it mandatory by consensus
    When a Product Team's obligations are asked for
    Then the prepared change is not among them

  Scenario: Each team's progress is tracked to the fixed date without approving its plan
    Given a mandatory cross-team change has been declared with its fixed date
    When a Product Team reports its progress toward the fixed date
    Then the Shared services agreement owner sees that team's progress against the fixed date
    And the team's plan for the change is neither approved nor declined in Shared services management

  Scenario: The teams that have not shown the change done are known at the fixed date
    Given a mandatory cross-team change has been declared with its fixed date
    When the progress of every Product Team is read
    Then the teams that have shown the change done are known
    And the teams that have not are known as late

  Scenario: A team that cannot meet a change forced by a standard asks for an exception
    Given a mandatory cross-team change forced by an approved standard has been declared
    And a Product Team cannot make it by the fixed date
    When the team asks Standards for an exception
    Then the risk is entered in the enterprise risk register
    And the standard applies to the team meanwhile

  Scenario: The method and the tooling come from the Technical Team
    Given a mandatory cross-team change has been declared
    When a method or tooling for making the change is needed
    Then the method comes from the Technical Team's Technology portability and migration methods
    And the tooling comes from the Technical Team's CI/CD practices and pipeline tooling
    And neither is made in Shared services management

  Scenario: A team shows the change done with the tooling's check or its own proof
    Given a mandatory cross-team change has been declared
    When a Product Team shows the change done, with the check result of the Technical Team's tooling or with its own proof
    Then either is accepted as evidence in Shared services management
    And no team is made to use the Technical Team's tooling

  # Decided by The Board, C-16 (10 December 2026): any of the three may give way, never a date set by law.
  Scenario: The Management Team decides what gives way when the Technical Team cannot be ready
    Given a mandatory cross-team change has been declared
    And the Technical Team finds that the method or tooling the change counts on cannot be ready in time
    When the Technical Team tells Shared services management at once
    Then the notice is recorded in Shared services management
    And the Management Team decides by consensus that the fixed date moves, the change's scope is narrowed, or the teams proceed with their own method or proof
    And the Product Teams bound by the change and the Technical Team are told what gives way

  Scenario: A date set by law does not give way
    Given a mandatory cross-team change declared on a legal obligation has a fixed date that comes from that obligation
    And the Technical Team has told Shared services management that it cannot be ready in time
    When moving the fixed date is proposed as what gives way
    Then the date is not moved
    And the scope or the teams' own method or proof may give way instead
