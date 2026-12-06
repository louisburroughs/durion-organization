# id: tech:catalog/specification/component-intake
# status: draft
# steward: TBD
# capability: tech:capability/component-intake
# sources: ontologies/technical/domain-models/domain-map.md (purpose, "Practices and tooling, not execution"
#          and "Demonstrate, don't police"; scope decision "Production operations"),
#          ontologies/technical/domain-models/context-map.md ("sourced or built components" and
#          "reusable components" into Reusable frameworks & components),
#          ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical
#          component, stage 6; Shared component from intake to retirement, stage 1),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: what the intake criteria are; whether a licence record must exist before
# a sourced component is taken in; what happens to a declined candidate; whether intake makes a
# recommendation. See Open questions in capabilities/component-intake.md.
Feature: Component intake

  Scenario: The Component maintainer takes a sourced or built component into the reusable set
    Given the Sourcing analyst has handed over a component sourced or built after a build-or-buy outcome
    And a check of the candidate component has been prepared
    When the Component maintainer accepts the candidate component
    Then the component is in the maintained reusable set
    And its maintenance sits in Reusable frameworks & components

  Scenario: A packaged innovation is taken into the reusable set
    Given Packaging & dissemination has handed over a packaged reusable component
    And a check of the candidate component has been prepared
    When the Component maintainer accepts the candidate component
    Then the component is in the maintained reusable set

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

  Scenario: Taking a component in obliges no team and runs nothing
    Given a component has been taken into the maintained reusable set
    When a Product Team decides what its product embeds
    Then the team's own choice stands unless an approved standard requires otherwise
    And the Technical Team runs the component in no product
