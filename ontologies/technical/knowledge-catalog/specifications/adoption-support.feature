# id: tech:catalog/specification/adoption-support
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-disseminator
# capability: tech:capability/adoption-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; purpose "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; Decisions from review "How many
#          registers ...?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "packaged reusable assets";
#          section 2, open host service),
#          ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation
#          tool, stages 5 and 6; Adopting a packaged innovation, stages 1 to 5),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 6;
#          AI & Agent Engineering 9 and 11),
#          ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-51: who confirms a demonstration)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions;
#        tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1)
# Not covered, because undecided: whether the capability covers recommended frameworks and components not
# packaged here, and its division with Component adoption support; how teams learn that help is offered;
# which questions AI may answer unattended; help for a team that is not a Product Team; publishing the
# reasons for not recommending. See Open questions in capabilities/adoption-support.md.
Feature: Adoption support

  @proposed
  Scenario: A team that wants a recommended framework is shown it working
    Given the Technical Team has recommended an agent framework and the register shows it
    And a Product Team asks to see the framework
    And the Innovation generalizer has confirmed, against the validation evidence, that the demonstration honestly shows the framework's value
    When the Innovation disseminator demonstrates it
    Then the team has seen the framework working in a tools-development sandbox
    And the demonstration is recorded with the framework and the team

  Scenario: A demonstration is shown only once it is confirmed to show the value honestly
    Given a demonstration of a recommended tool or method has been prepared
    And the Innovation generalizer has not confirmed that it honestly shows the value
    When a Product Team asks to see it
    Then the demonstration is not shown to the team
    And the Innovation disseminator who prepared it cannot confirm it in the generalizer's place

  Scenario: An architecture is shown in Architecture demonstration, not here
    Given a packaged innovation is an architecture
    When a Product Team asks to see it demonstrated
    Then adoption support does not demonstrate it
    And the team is pointed to Architecture demonstration in Reference architectures & patterns

  Scenario: Help is not an approval gate
    Given a Product Team is considering a recommended framework
    When the Innovation disseminator offers help
    Then the team has been asked for no approval and given none
    And the team remains free not to adopt the framework

  @proposed
  Scenario: Help during implementation follows the team's own decision and leaves the work to the team
    Given a Product Team has decided by its own consensus to adopt a recommended framework
    When the Innovation disseminator helps the team during implementation
    Then the help is recorded with the framework and the team
    And the team implements the framework in its own product
    And nothing of the Technical Team runs in production

  Scenario: Help is not the record of an adoption
    Given the Innovation disseminator has helped a team adopt a recommended framework
    When the help is recorded
    Then nothing is recorded in the recommendation and adoption register by adoption support

  Scenario: A recommended agent framework is demonstrated here, not where it was evaluated
    Given Agent framework evaluation has recorded its findings and decided to recommend an agent framework
    When a Product Team asks to see the framework working
    Then the demonstration and the adoption help are given in adoption support
    And Agent framework evaluation gives no demonstration
