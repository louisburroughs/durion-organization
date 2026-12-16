# id: tech:catalog/specification/component-intake
# status: accepted
# version: 1.0.0
# steward: tech:role/component-maintainer
# capability: tech:capability/component-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (purpose, "Practices and tooling, not execution"
#          and "Demonstrate, don't police"; scope decision "Production operations"),
#          ontologies/technical/domain-models/context-map.md ("sourced or built components" and
#          "reusable components" into Reusable frameworks & components),
#          ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical
#          component, stage 6; Shared component from intake to retirement, stage 1),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-044, tech-045)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-08)
# Not covered, because undecided: the intake criteria beyond a licence record and a standing outcome; what
# happens to a declined candidate; whether intake makes a recommendation. See Open questions in
# capabilities/component-intake.md.
Feature: Component intake

  Scenario: The Component maintainer takes a sourced or built component into the reusable set
    Given the Sourcing analyst has handed over a component sourced or built after a build-or-buy outcome
    And the build-or-buy outcome stands and a licence record is kept for the component
    And a check of the candidate component has been prepared
    When the Component maintainer accepts the candidate component
    Then the component is in the maintained reusable set
    And its maintenance sits in Reusable frameworks & components

  Scenario: A packaged innovation is taken into the reusable set
    Given a packaged reusable component has been handed over from Packaging & dissemination
    And a licence record is kept for the component
    And a check of the candidate component has been prepared
    When the Component maintainer accepts the candidate component
    Then the component is in the maintained reusable set

  @proposed
  Scenario: A prepared check is not an intake
    Given a check of a candidate component has been prepared with AI
    And the Component maintainer has not accepted the candidate component
    When the component is to be released or relied on as part of the reusable set
    Then it is not in the maintained reusable set
    And nothing is released on it

  Scenario: A declined candidate is not taken in
    Given a check of a candidate component has been prepared
    When the Component maintainer declines the candidate component
    Then it is not in the maintained reusable set

  Scenario: A sourced component with no licence record or no standing outcome is not taken in
    Given a sourced or built component has been handed over
    When no licence record is kept for it, or its build-or-buy outcome does not stand
    Then it is not taken into the maintained reusable set

  Scenario: A withdrawn build-or-buy outcome stops pending intake and starts a review without removal
    Given a build-or-buy outcome has been withdrawn
    When a component it covers is awaiting intake
    Then its intake stops
    And for a component it covers that is already in the maintained reusable set, a review starts
    And no component is removed from the set automatically

  Scenario: Taking a component in obliges no team and runs nothing
    Given a component has been taken into the maintained reusable set
    When a Product Team decides what its product embeds
    Then the team's own choice stands unless an approved standard requires otherwise
    And the Technical Team runs the component in no product
