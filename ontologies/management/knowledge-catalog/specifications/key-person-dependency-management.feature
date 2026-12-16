# id: mgmt:catalog/specification/key-person-dependency-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-responsibilities-steward
# capability: mgmt:capability/key-person-dependency-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations; basis "map"),
#          ontologies/management/domain-models/journey-map.md (corporate-continuity-plan stage 1; mgmt-key-person-dependency
#          stages 1, 2 and 4, and outcome),
#          ontologies/management/domain-models/domain-map.md (Decisions from review: company-wide view of key-person dependency;
#          break-glass access; the hiring decisions of 5 December 2026)
# rules: pt:catalog/policy/team-manages-its-own-key-person-dependency; the decision "Who holds emergency (break-glass) access
#        to critical accounts held by one person or one team?"
# Not covered, because undecided: whether the input to the continuity plan names members;
# who confirms a dependency and who judges that only a new member can relieve it;
# how often the review is held; what makes an account critical; a dependency nobody can take on with no hire in sight.
# See Open questions in capabilities/key-person-dependency-management.md.
Feature: Key-person dependency management
  Identifying where the Management Team's own work depends on a single member's knowledge, access or
  relationships, and reducing that dependency beyond the cover a named deputy gives.

  Background:
    Given an allocation of responsibilities among the Management Team's members exists

  Scenario: Single-person dependencies are identified and kept with the team
    Given the allocation of responsibilities and the deputy cover
    When the Management Team responsibilities steward has the team's key-person dependency identified
    Then each place where the team's work depends on a single member's knowledge, access or relationships is listed for the steward
    And the list is held in Responsibilities & TMLUs

  Scenario: A dependency is reduced where it sits, not by this capability
    Given a key-person dependency has been identified
    When the dependency is to be covered by a named deputy
    Then it is taken to Responsibility deputy cover
    And when reducing it needs a responsibility to move, it is taken to Responsibility allocation, where the team decides by consensus
    And no deputy is named and no responsibility is reallocated by key-person dependency management

  Scenario: A dependency only a new member can relieve is an input to the need, not a vacancy
    Given a key-person dependency that neither a deputy nor a reallocation within the team can relieve
    When it is passed on
    Then it goes to Membership & hiring as an input to the Management Team membership steward's needs assessment
    And no vacancy is opened on it

  Scenario: The continuity plan receives the team's input without taking over the team's view
    Given the corporate continuity plan is being prepared or revised
    When inputs on critical people are gathered
    Then which of the Management Team's responsibilities depend on a single member is given to Corporate continuity planning
    And the Management Team goes on managing its own key-person dependency in Responsibilities & TMLUs
    And no company-wide view of key-person dependency is assembled

  Scenario: Emergency access to an account one member holds is not held here
    Given a key-person dependency is an account only one member holds
    When emergency access to that account is needed
    Then emergency access is a matter for Workplace technology & support
    And key-person dependency management holds, grants and uses no access
