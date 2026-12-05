# id: pt:catalog/specification/team-vendor-exit-planning
# status: draft
# steward: TBD
# capability: pt:capability/team-vendor-exit-planning
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/domain-map.md; ontologies/management/domain-models/journey-map.md; mgmt:catalog/policy/corporate-buying-sits-in-procurement; bss:catalog/policy/procurement-advice-is-advisory; bss:catalog/contract/contract-ending-and-transfer-support
# Roles are candidates from the graphs. "Vendor dependency assessment" and "vendor exit plan" are proposed names
# for what the capability produces.
# The approval by the Team purchasing coordinator rests on the graph's candidate mode (AI-led and human-approved)
# and on the graph's accountable role; the graph's mode reason says "the team approves", so who approves is open.
# Not specified because undecided: whether the team's consensus approves the plan; what the plan holds when the
#          product ends and no vendor is replaced; who carries out the exit; what a dependency assessment tests;
#          how supplier risk reaches Enterprise risk.
Feature: Team vendor exit planning
  Assessing how far the product depends on each of the team's own vendors and
  preparing how to replace one, including a second source and the return of data.

  # Graph description and mode; journeys pt:journey/team-vendor-review-and-renewal stage 2, pt:journey/team-vendor-exit stage 2
  Scenario: An exit plan for a team vendor stands once it is approved
    Given a provider is a team vendor
    And a vendor dependency assessment and a vendor exit plan have been drafted for it
    And the plan says how the vendor would be replaced, with a second source and the return of data
    When the Team purchasing coordinator approves the plan
    Then the vendor dependency assessment and the vendor exit plan stand for that team vendor

  # Graph mode (candidate)
  Scenario: A drafted exit plan that is not approved does not stand
    Given a vendor exit plan has been drafted for a team vendor
    When the Team purchasing coordinator declines the plan
    Then the plan does not stand
    And no risk is recorded as accepted

  # Management domain map, Decisions from review: "Procurement, including supplier risk and exit planning"
  Scenario: Exit planning for a vendor every product depends on stays with Procurement
    Given a vendor is one every product depends on
    When an exit plan for that vendor is asked for in the team
    Then no vendor exit plan is prepared in the team
    And supplier risk and exit planning for that vendor stay with Procurement of the Management Team

  # Rule: bss policies/procurement-advice-is-advisory
  Scenario: Advice on dependency and exit leaves the decision with the team
    Given the Vendor relationship advisor of the Business Support Team has given advice on a team vendor's dependency or exit
    Then the Business Support Team neither approves nor refuses anything about the plan
    And the vendor exit plan changes only on the Team purchasing coordinator's approval

  # Journey: mgmt:journey/product-financial-wind-down, stage 3; Product Team domain map ("The Management Team's Payables pays");
  # bss:catalog/contract/contract-ending-and-transfer-support, guarantee 3
  Scenario: An exit plan ends no contract and pays no supplier
    Given the Management Team has decided to retire the product
    And a vendor exit plan stands for a team vendor of that product
    When the plan is used in the product's wind-down
    Then no contract with the vendor is ended by the plan alone
    And no supplier is paid by the team
