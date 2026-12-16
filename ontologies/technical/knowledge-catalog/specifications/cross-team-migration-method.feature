# id: tech:catalog/specification/cross-team-migration-method
# status: accepted
# version: 1.0.0
# steward: tech:role/portability-method-steward
# capability: tech:capability/cross-team-migration-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Technology portability & migration methods;
#          Decisions from review "Does the Technical Team run a mandatory cross-team change ...?" and
#          "Which Technical Team subdomain supplies the method and tooling ...?"),
#          ontologies/technical/domain-models/context-map.md and ontologies/management/domain-models/context-map.md
#          (the row "The method for a mandatory change every team must make by a fixed date"),
#          ontologies/technical/domain-models/journey-map.md (Reselecting the vendor for a shared component,
#          stage 5; Supplying the method for a mandatory cross-team change),
#          ontologies/technical/knowledge-graph/graph.yaml (mode and mode reason; candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8;
#          Architecture & Standards 14),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 4),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-043: the declaration
#          arrives on the two-way row), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md
#          (tech4-073 links 1 to 3; tech4-060 part 3: the two scenarios before the last),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-22, tech5-068: the
#          last scenario; The Board, 11 December 2026)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management (points 1 to 3);
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# The third scenario rests on the graph's candidate mode (AI-assisted) and its reason, not on a recorded
# decision.
# Not covered, because undecided: whether "every team" includes Business Support and the Technical Team.
# See Open questions in
# capabilities/cross-team-migration-method.md.
Feature: Cross-team migration method

  Scenario: The method for a declared mandatory change is supplied to Shared services management
    Given Shared services management has declared the move to a replacement vendor mandatory, with its fixed date
    And Technology transfer experiments has tried the method and the trial was not declined
    When the Portability method steward has decided the method for the change
    Then the method is supplied to Shared services management for that change and its fixed date

  Scenario: No method is supplied for a change that has not been declared mandatory
    Given a move off a shared vendor is expected but Shared services management has not declared it mandatory
    When a method for the move is prepared
    Then it is not supplied as the method for a mandatory change

  @proposed
  Scenario: A method drafted with AI help is not supplied until a person has decided it
    Given an AI agent has drafted a method for a declared mandatory change
    When the Portability method steward has not decided the method
    Then no method is supplied for the change

  Scenario: Supplying the method runs and tracks nothing
    Given a method for a declared mandatory change has been supplied
    When the Product Teams make the change
    Then the Technical Team has done no work of the change in any product and runs nothing in production
    And the change is tracked to its fixed date in Shared services management, not in the Technical Team
    And the method has selected no vendor and set no date

  Scenario: A method is supplied only after a trial
    Given a method for a declared mandatory change has been decided
    And Technology transfer experiments has not tried it
    When the method is to be supplied
    Then no method is supplied for the change

  Scenario: A method whose trial was declined is revised, not supplied
    Given a method for a declared mandatory change has been tried
    And the trial was declined
    When the method is to be supplied
    Then the method is not supplied
    And it is revised and tried again

  Scenario: The method is offered; only the change by the fixed date binds
    Given the method for a declared mandatory change has been supplied
    When a Product Team makes the change its own way
    Then nothing requires the team to follow the method
    And the team is still bound to make the change by the fixed date

  Scenario: Shared services management is told of a late method
    Given Shared services management has declared a change mandatory, with its fixed date
    When the method cannot be ready by the fixed date
    Then Shared services management is told that the method is late
    And no untried or undecided method is supplied in its place

  Scenario: The method reaches the Product Teams as help to meet the change
    Given the Portability method steward has decided the method for a declared mandatory change and it has been tried
    When the method is supplied
    Then it is offered to the Product Teams that must make the change through Technology transfer support, as help to meet it
    And no Product Team needs the Technical Team's approval to make the change

  Scenario: The method goes to CI/CD practices & pipeline tooling to match the tooling
    Given the Portability method steward has decided the method for a declared mandatory change
    When the change needs tooling
    Then the method goes to CI/CD practices & pipeline tooling so that the tooling is matched to it
    And the matched tooling, or notice that it cannot be ready, comes back
    And no tooling is supplied by Cross-team migration method itself

  Scenario: The method does not wait for the replacement vendor
    Given Shared services management has declared a mandatory change that needs a replacement vendor
    And Component sourcing has not yet given its build-or-buy result
    When the Portability method steward has decided the method and it has been tried
    Then the method is supplied without waiting for the build-or-buy result
    And the request for the replacement vendor is one of the method's steps
