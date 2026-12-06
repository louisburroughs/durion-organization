# id: mgmt:catalog/specification/mandatory-cross-team-change-coordination
# status: draft
# steward: TBD
# capability: mgmt:capability/mandatory-cross-team-change-coordination
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Who runs a change that
#          every Product Team must make by a fixed date?"; "Which Technical Team subdomain supplies the method
#          and tooling ...?"), ontologies/management/domain-models/context-map.md (Product Teams and Shared
#          services management), ontologies/management/domain-models/journey-map.md (Running a mandatory
#          cross-team change, stages 2 to 5; Exiting or replacing a critical vendor, stage 5)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
# The declaration by a person rests on the capability's candidate mode (AI-assisted; the graph: "declaring a
# change mandatory overrides team autonomy and needs a person's decision"). Who that person is, is not decided.
# Not covered, because undecided: who declares a change mandatory; what happens when a team will miss the
# fixed date; whether Business Support and the Technical Team are bound; how a fixed date is chosen or moved.
# See Open questions in capabilities/mandatory-cross-team-change-coordination.md.
Feature: Mandatory cross-team change coordination

  Scenario: A change every Product Team must make is declared mandatory with its fixed date
    Given a standard, a regulation, a shared vendor's change or a vendor's exit forces every Product Team to change by a fixed date
    When the change is declared mandatory in Shared services management
    Then every Product Team receives the mandatory cross-team change and its fixed date
    And the work of the change is left to each Product Team in its own product

  Scenario: A prepared change binds no team until a person has declared it
    Given a mandatory cross-team change has been prepared with AI help
    And no person has declared it mandatory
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

  Scenario: The method and the tooling come from the Technical Team
    Given a mandatory cross-team change has been declared
    When a method or tooling for making the change is needed
    Then the method comes from the Technical Team's Technology portability and migration methods
    And the tooling comes from the Technical Team's CI/CD practices and pipeline tooling
    And neither is made in Shared services management
