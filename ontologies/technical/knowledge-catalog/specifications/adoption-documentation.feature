# id: tech:catalog/specification/adoption-documentation
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-disseminator
# capability: tech:capability/adoption-documentation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; purpose "Demonstrate,
#          don't police"; Decisions from review on customer off-boarding),
#          ontologies/technical/domain-models/journey-map.md (Building customer off-boarding automation, stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; role relations),
#          tech:catalog/contract/customer-off-boarding-automation-tooling (guarantees 2, 3 and 6)
# rules: pt:catalog/policy/team-carries-out-customer-off-boarding
# Not covered, because undecided: what makes documentation sufficient; how the approved off-boarding tools reach
# Packaging & dissemination; how documentation reaches Customer success & accounts; whether it waits for the
# privacy check; how documentation is revised.
# See Open questions in capabilities/adoption-documentation.md.
Feature: Adoption documentation

  Scenario: Approved documentation lets a team adopt an item without its originators
    Given an innovation has been packaged, or approved off-boarding tools are to be documented
    And documentation has been drafted from the package and the experiment records, with the validation evidence and limits
    When the Innovation disseminator approves the documentation as accurate and sufficient
    Then the documentation is available to the teams
    And a team can understand and adopt the item without its originators

  @proposed
  Scenario: Drafted documentation reaches no team until the Innovation disseminator has approved it
    Given documentation has been drafted
    When the Innovation disseminator has not approved it, or declines it
    Then the documentation is not available to any team

  Scenario: Off-boarding tools are documented as approved and built
    Given the Off-boarding automation engineer has approved off-boarding tools
    When the tools are documented for the Product Teams
    Then the documentation covers only the approved tools and names the off-boarding process they were built to
    And it sets no off-boarding process and no data rule of its own

  Scenario: Documentation binds no team
    Given approved documentation is available to the teams
    When a team reads it
    Then adopting the item is the team's own choice
    And nothing in the documentation is binding unless it is a standard the Management Team's Standards subdomain has approved
