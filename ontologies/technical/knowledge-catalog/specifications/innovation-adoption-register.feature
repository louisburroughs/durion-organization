# id: tech:catalog/specification/innovation-adoption-register
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-disseminator
# capability: tech:capability/innovation-adoption-register
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; Reusable frameworks &
#          components; purpose "Demonstrate, don't police"; Decisions from review, "How many registers does the
#          Technical Team keep of what it has recommended and who adopted it?"),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason),
#          tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components
#          (Permitted interactions),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 2;
#          Architecture & Standards 9; Knowledge Engineering 4)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: whether items other than ontology quality tooling, not packaged here, are
# recommendations the register holds; what makes an item recommended and which role decides; how the teams'
# records reach this subdomain; whether
# changes and withdrawals of a recommendation pass through here; what the report to the origin team holds
# beyond the item and the adopting teams, and when it is sent.
# See Open questions in capabilities/innovation-adoption-register.md.
Feature: Innovation adoption reporting

  Scenario: A recommended packaged innovation is passed to the one register
    Given the Technical Team has recommended a packaged innovation
    When the recommendation is reported
    Then the recommendation is passed to the one register in Reusable frameworks & components
    And the entry is made by the Recommendation and adoption register
    And Packaging & dissemination keeps no register of its own

  Scenario: A team's adoption is passed against the recommendation it belongs to
    Given the register shows a recommended packaged innovation
    And a team has adopted it
    When the adoption is reported
    Then the adoption is passed to the register against that recommendation
    And the adoption report names the team and no person

  Scenario: An adoption of an item the register does not show is not passed
    Given the register does not show an item as recommended
    When a team's adoption of the item is to be reported
    Then no adoption is passed
    And the recommendation must be passed first, if the Technical Team recommends the item

  Scenario: A shared semantic model is not passed to the register
    Given a shared semantic model is registered in the Shared semantic model registry
    When its adoption by a team is to be reported
    Then nothing is passed to the recommendation and adoption register
    And the model stays in the Shared semantic model registry, governed by the team that built it

  Scenario: Reporting an adoption asks nothing of any team
    Given the Technical Team has recommended a packaged innovation
    When the recommendation or a team's adoption of it is reported
    Then no team is required to adopt it
    And nothing in any product is approved or changed

  Scenario: The team where an innovation started is told of its adoption
    Given a packaged innovation started in a Product Team that shared it with the Technical Team
    And a team's adoption of it is reported to the register
    When the adoption is reported
    Then the origin team is sent an adoption report on the "innovations discovered locally" link
    And the report names the adopting teams and no person
    And it asks nothing of the origin team

  Scenario: An adoption is counted from the team's own record
    Given the register shows a recommended packaged innovation
    When a team's adoption of it is to be reported
    Then the adoption is counted from the team's own record: its product's shipped-component record, or for ontology quality tooling its own dependency record
    And no report of the adoption is asked of the team
