# id: tech:catalog/specification/technology-transfer-support
# status: accepted
# version: 1.0.0
# steward: tech:role/portability-method-steward
# capability: tech:capability/technology-transfer-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Technology portability & migration methods;
#          purpose; Decisions from review), ontologies/technical/domain-models/context-map.md and
#          ontologies/product-team/domain-models/context-map.md (the row "technology transfer support"),
#          ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory
#          cross-team change, stages 5 to 8; Supporting a Product Team's technology transfer),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4, 8 and 9;
#          Knowledge Engineering 12)
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management (points 1 to 3);
#        context-map design rules (no routine approval gates)
# The third scenario rests on the graph's candidate mode (AI-assisted) and its reason, not on a recorded
# decision.
# Not covered, because undecided: support for teams other than Product Teams; what flows back on the
# two-way row; help for a team that is stuck or late; advice before a team has decided to transfer. See Open questions in capabilities/technology-transfer-support.md.
Feature: Technology transfer support

  @proposed
  Scenario: A Product Team applying the method for a mandatory change is supported on its request
    Given the method for a declared mandatory change has been supplied
    And a Product Team applying the method in its own product asks for help
    When the Portability method steward gives the team guidance on applying the method
    Then the team has the guidance for its own work
    And the support given is recorded with the team and the method

  Scenario: The team carries out its own transfer
    Given a Product Team is being supported in moving its application to another technology
    When the work of the transfer is to be done
    Then the team does the work in its own product
    And the Technical Team does no work in the product and runs nothing in production

  @proposed
  Scenario: Analysis prepared with AI is not guidance until the Portability method steward gives it
    Given an AI agent has prepared analysis and examples for a team's transfer
    When the Portability method steward has not given them to the team
    Then the team has received no guidance from them

  Scenario: Support approves, requires and stops nothing
    Given a Product Team is being supported in its transfer
    When the team chooses how to carry out its transfer
    Then nothing the support gives approves, requires or stops the team's choice
    And the mandatory change is tracked to its fixed date in Shared services management, not in the Technical Team

  Scenario: Help during a transfer follows the team's own decision to transfer
    Given a Product Team has not decided to move its application to another technology
    And no mandatory change has been declared
    When help during a transfer is asked for
    Then no migration method is matched to a transfer for the team

  Scenario: A team that makes a mandatory change its own way is still supported
    Given the method for a declared mandatory change has been supplied
    And a Product Team makes the change in its own way instead of applying the method
    When the team asks for help
    Then the team is given guidance for its own work
    And nothing requires the team to follow the method, only to make the change by the fixed date

  Scenario: The Product Team runs the ontology check after its transfer
    Given a Product Team has moved its application to another technology
    And the transfer has been released
    When it is to be checked whether the transfer kept the product's ontology
    Then the Product Team checks it against the product's catalog and graph from before the transfer
    And Technology portability & migration methods supplies tooling and helps when the team asks
    And support gives no verdict of its own

  Scenario: A change that failed because of tooling is helped here; the fault goes to the supplier
    Given a Product Team's change failed because of tooling the Technical Team supplied
    When the team reports the tooling fault to the subdomain that supplied the tooling
    Then the team is given help with its change through this support
    And the tooling is corrected by the subdomain that supplied it, not here
