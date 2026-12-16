# id: tech:catalog/specification/mandatory-change-tooling
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/mandatory-change-tooling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (CI/CD practices & pipeline tooling; Scope decisions,
#          "Production operations"; Decisions from review, "Does the Technical Team run a mandatory cross-team
#          change ...?" and "Which Technical Team subdomain supplies the method and tooling ...?"),
#          ontologies/technical/domain-models/context-map.md (Management Team, "The tooling for a mandatory change
#          every team must make by a fixed date"),
#          ontologies/technical/domain-models/journey-map.md (Supplying tooling for a mandatory cross-team change;
#          Reselecting the vendor for a shared component, stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and its reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 6)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Not covered, because undecided: whether every team or every Product Team receives it; what help a stuck team
# receives. How the declared change and the method reach this subdomain is settled (fourth open register, tech4-060
# and tech4-073: the two-way tooling row and the Technical-internal method row) and changes no scenario's outcome.
# Open register tech-078 (9 December 2026): Shared services management is told when the tooling cannot be ready
# by the fixed date. Third open register (mgmt3-040 option B, A1, tech3-016, 10 December 2026): the notice
# leaves from CI/CD practices & pipeline tooling and what gives way comes back to it on the same two-way row;
# a late method uses Technology portability & migration methods' own row.
# See Open questions in capabilities/mandatory-change-tooling.md.
Feature: Mandatory change tooling

  Scenario: Shared services management is told when the tooling will be late
    Given Shared services management has declared a mandatory cross-team change with its fixed date
    When the tooling for the change cannot be ready by the fixed date
    Then Shared services management is told from CI/CD practices & pipeline tooling
    And nothing unapproved is made available to save time
    And the tooling still binds no team unless it is approved as a standard

  Scenario: What gives way comes back to CI/CD practices & pipeline tooling
    Given Shared services management has been told that the tooling for a declared change will be late
    And the Management Team has decided by consensus what gives way
    When what gives way reaches CI/CD practices & pipeline tooling
    Then the tooling is drafted to the moved date or the narrowed scope, or no further tooling is drafted where teams proceed with their own method or proof
    And nothing is decided about what gives way in the Technical Team

  Scenario: Tooling is supplied for a declared mandatory change
    Given Shared services management has declared a mandatory cross-team change with its fixed date
    And a Pipeline tooling engineer other than its builder has approved the tooling for that change
    When the tooling is made available
    Then every affected Product Team can take the tooling into the pipeline it runs itself
    And Shared services management receives the tooling for the change
    And the tooling is for that declared change only

  Scenario: A team may make and show the change without the tooling
    Given the tooling for a declared mandatory cross-team change has been made available
    When a Product Team makes the change in its own product another way
    Then the team is not required to use the tooling
    And the team declares the change done to Shared services management with its own proof

  Scenario: The tooling's check result is accepted evidence
    Given a Product Team has made a declared mandatory change with the tooling in its own pipeline
    When the tooling's check on the team's product passes
    Then the check result is accepted evidence that the change is made
    And the team passes the result to Shared services management
    And the Technical Team reports nothing about the team itself

  @proposed
  Scenario: Tooling drafted with AI help reaches no team until it is approved
    Given tooling for a declared mandatory cross-team change has been drafted with AI help
    When the Pipeline tooling engineer has not approved it
    Then the tooling is available to no team
    And no team is told to use it

  Scenario: No tooling is supplied for a change that has not been declared mandatory
    Given a change has been prepared but Shared services management has not declared it mandatory
    When tooling for it is asked of CI/CD practices & pipeline tooling
    Then no tooling for a mandatory change is made available
    And no team is bound to anything by the request

  Scenario: Supplying the tooling makes, runs and tracks no change
    Given the tooling for a declared mandatory cross-team change has been made available
    When the change is to be made in a product and tracked to the fixed date
    Then each Product Team makes the change in its own product with its own pipeline
    And Shared services management tracks every team to the fixed date
    And the Technical Team makes the change in no product, runs nothing in production and tracks no team

  Scenario: A team that cannot do the work is not covered by the Technical Team
    Given a Product Team cannot make a declared mandatory change in its own product
    When cover for the work is needed
    Then the Management Team arranges the cover
    And the Technical Team does not operate the product or make the change in it

  # The Board, P-22 (fifth open register, tech5-068): contract guarantee 11.
  Scenario: The tooling does not wait for the vendor choice
    Given a change has been declared mandatory with a fixed date
    And the change needs a replacement vendor whose build-or-buy result is not yet known
    When the method for the change is offered
    Then the parts of the tooling that do not depend on the vendor are drafted at once, matched to the method
    And the parts that depend on the vendor are drafted when the build-or-buy result comes
    And if the tooling cannot be ready by the fixed date, Shared services management is told
