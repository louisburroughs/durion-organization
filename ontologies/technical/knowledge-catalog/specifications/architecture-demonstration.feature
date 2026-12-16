# id: tech:catalog/specification/architecture-demonstration
# status: accepted
# version: 1.0.0
# steward: tech:role/reference-architect
# capability: tech:capability/architecture-demonstration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reference architectures & patterns; purpose
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision
#          "Production operations"),
#          ontologies/technical/domain-models/journey-map.md (Adopting a packaged innovation, trigger and
#          stages 1 and 2; Reference architecture from proven pattern to retirement, stage 2),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 6)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (points 1 and 2);
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions (point 1);
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-05)
# Not covered, because undecided: how the work divides with Adoption support; what "honestly demonstrates the value"
# is checked against; which data a demonstration may use. See Open questions in
# capabilities/architecture-demonstration.md.
Feature: Architecture demonstration

  @proposed
  Scenario: A demonstration is built to the aim the Reference architect set and confirmed before any team sees it
    Given a team has asked to see a packaged innovation working
    And the Reference architect has set the demonstration aim
    And a tools-development sandbox is ready
    When the demonstration is built
    Then it is shown to no team until the Reference architect confirms it honestly demonstrates the value it was set to show
    And once confirmed it is available in the tools-development sandbox to show to the team

  @proposed
  Scenario: Nothing is built before the demonstration aim is set
    Given a team has asked to see a packaged innovation working
    And the Reference architect has not set the demonstration aim
    When a demonstration is asked for
    Then no demonstration is built

  @proposed
  Scenario: A demonstration the Reference architect declines is shown to no team
    Given a demonstration has been built
    When the Reference architect finds it does not honestly demonstrate the value
    Then the demonstration is shown to no team

  Scenario: A demonstration runs only in a tools-development sandbox
    Given a demonstration is to be built
    When it is asked to run in production, in a team's product or in a Product Team's own sandbox
    Then nothing of the demonstration runs there
    And nothing of the Technical Team runs in production

  Scenario: A demonstration leaves the decision with the team
    Given a team has seen a confirmed demonstration
    When the team considers adopting the packaged innovation
    Then the team has been asked for no approval and given none
    And nothing is required of the team
    And the team decides by its own consensus whether to adopt
    And no adoption is recorded in the recommendation and adoption register by the demonstration
