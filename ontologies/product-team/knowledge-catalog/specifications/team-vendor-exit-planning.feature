# id: pt:catalog/specification/team-vendor-exit-planning
# status: draft
# steward: TBD
# capability: pt:capability/team-vendor-exit-planning
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/domain-map.md; ontologies/management/domain-models/journey-map.md; mgmt:catalog/policy/corporate-buying-sits-in-procurement; bss:catalog/policy/procurement-advice-is-advisory; bss:catalog/contract/contract-ending-and-transfer-support; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
# Roles are candidates from the graphs. "Vendor dependency assessment" and "vendor exit plan" are proposed names
# for what the capability produces.
# The approval by the Team purchasing coordinator rests on the graph's candidate mode (AI-led and human-approved),
# the graph's accountable role, and the steward survey decisions Finance 15 (the team drafts and approves its own plan;
# Business Support advises only) and Finance 7 (plans stand on the accountable role's approval).
# Not specified because undecided: what the plan holds when the product ends and no vendor is replaced;
#          who carries out the exit; what a dependency assessment tests.
# Decided 9 December 2026 (open point 2; ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md):
#          a team vendor's risk reaches Enterprise risk through the team's own risk report; the team keeps its own supplier risk result.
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

  # Rule: bss policies/procurement-advice-is-advisory. Decision: Finance 15.
  Scenario: Advice on dependency and exit leaves the decision with the team
    Given the Vendor relationship advisor of the Business Support Team has given advice on a team vendor's dependency or exit
    Then the Business Support Team neither approves nor refuses anything about the plan
    And the Business Support Team drafts no dependency assessment or exit plan for the team
    And the vendor exit plan changes only on the Team purchasing coordinator's approval

  # Decision: Finance 15.
  Scenario: A vendor already failing is met with renewal and exit advice
    Given a team vendor has failed or announced the end of its service
    When the Product Team asks the Business Support Team for advice on the way out
    Then the advice comes from Renewal and exit advice
    And the team activates its own approved exit plan

  # Decision: Finance 13.
  Scenario: A product's end leaves shared vendors untouched
    Given the Management Team has decided to retire the product
    And the product uses a vendor every product depends on
    When the product's vendors are settled in the wind-down
    Then the shared vendor and its contract with Procurement are left untouched
    And no exit plan for the shared vendor is prepared in the team

  # Decision: Finance other 18. Needs agreement from pt-product-development.
  Scenario: A model change notice reaches the team's buying through Product engineering
    Given the Technical Team has given notice that an AI model the product depends on changes or is ending
    When the notice reaches the Product Team
    Then it reaches Product engineering first
    And Product engineering passes it to Purchasing & outside services and to SRE
    And the notice is an input to Team vendor exit planning for that vendor

  # Journey: mgmt:journey/product-financial-wind-down, stage 3; Product Team domain map ("The Management Team's Payables pays");
  # bss:catalog/contract/contract-ending-and-transfer-support, guarantee 3
  Scenario: An exit plan ends no contract and pays no supplier
    Given the Management Team has decided to retire the product
    And a vendor exit plan stands for a team vendor of that product
    When the plan is used in the product's wind-down
    Then no contract with the vendor is ended by the plan alone
    And no supplier is paid by the team
