# id: bss:catalog/specification/product-results-explanation
# status: accepted
# version: 1.0.0
# steward: bss:role/product-economics-analyst
# capability: bss:capability/product-results-explanation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (row "team P&L explained, profit participation"; Financial Advisory -> Product Teams),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/profit-rule-or-limit-change-impact, stage 3),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description; a candidate),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-055, bss-069, bss-080),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-035, P-31)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support,
#        bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog,
#        bss:catalog/policy/financial-advice-is-advisory,
#        pt:catalog/policy/team-allocates-its-own-profit-participation
# Written for bss:journey/profit-rule-or-limit-change-impact, stage 3. Roles named here are accepted roles (approval round 4a).
# Scenarios cover only what recorded sources settle. No scenario is written for: a limit not yet published in the service catalog, or a change
# to the outside-buying or signature limit; see the capability entry's open questions.
Feature: Product results explanation
  Walks a team through its numbers, explaining what drove the period's results
  and how its profit participation was derived. It changes no figure and decides nothing.

  Scenario: A team is walked through its numbers
    Given a product-level P&L view has been built for a Product Team's product
    And the team's profit participation has been calculated under the profit participation rules in force
    And the calculated profit participation has been confirmed against the books in Accounting & financial reporting
    When the team's numbers are explained to it
    Then the team is shown what drove the period's results
    And the team is shown how its profit participation was derived from them
    And the explanation reaches the team as "team P&L explained" in Team budget & P&L

  Scenario: A team is shown what a changed rule or limit does to its numbers
    Given the Management Team has changed a profit participation rule or the team pricing limit
    And the effect of the change has been modelled for a Product Team
    When the effect is explained to the team
    Then the Team finance steward and the Pricing steward are shown what the change does to the team's numbers
    And the changed rule or limit is stated as the Management Team set it

  Scenario: Every affected team is told of a change before it applies
    Given the Management Team has changed a profit participation rule or the team pricing limit with an effective date
    When the effect of the change is explained
    Then every affected team is told, the Technical, Business Support and Management Teams included
    And the effect is explained before the effective date on a modelled figure
    And the explanation states the effective date

  Scenario: A change to the pricing limit is explained without a calculated participation
    Given the Management Team has changed the team pricing limit and no profit participation rule
    When the effect of the change is explained to an affected team
    Then no calculated profit participation is needed for the explanation

  Scenario: An explanation of figures that feed pay is reviewed before the team receives it
    Given an explanation of a team's profit participation has been prepared
    When a Business Support role has not yet reviewed it
    Then the explanation is not given to the team

  Scenario: A disputed figure goes first to Product economics & profit participation
    Given a figure has been explained to a team
    When the team disputes the figure
    Then the dispute is taken up first in Product economics & profit participation
    And a dispute about the rules goes on to Accounting & financial reporting

  Scenario: Explaining the numbers changes none of them
    When a team's numbers are explained to it
    Then the figures stay as they were reported
    And the team books and actuals stay as the Management Team keeps them
    And no profit participation rule and no delegated limit is changed by the Business Support Team

  Scenario: What the team does about its numbers stays with the team
    Given the effect of a changed rule or limit has been explained to a Product Team
    When the team decides whether to adjust its prices or its budget
    Then the decision stays with the team
    And the explanation is not an approval or a refusal of anything the team plans

  # Third open register, bss3-035 (10 December 2026).
  Scenario: Another team's question on its share is a profit participation query
    Given a team that is not a Product Team has a question about its own share of company profits
    When it asks for an explanation of a period's results
    Then no product results explanation is given to it
    And its question is taken up as a profit participation query
