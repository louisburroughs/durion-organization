# id: mgmt:catalog/specification/sourcing-strategy-and-spend-overview
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-buyer
# capability: mgmt:capability/sourcing-strategy-and-spend-overview
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who runs workplace technology and buys for the corporation?"),
#          ontologies/management/domain-models/context-map.md (Procurement and Payables; design rules on
#          Product Teams),
#          ontologies/management/domain-models/journey-map.md (Managing a corporate vendor from selection to
#          exit, stage 1; Reviewing company-wide vendor spend, stages 2 and 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# The approval in these scenarios rests on the capability's candidate mode (AI-led and human-approved, with a
# deterministic secondary mode; the graph: "The spend view is compiled by rule and AI can draft category
# approaches; a role holder approves the strategy"). It is not a recorded decision.
# Not covered, because undecided: by which context-map row Payables' records reach Procurement; what the
# buying categories are; whether
# sourcing for a need must follow the category approach; the period and the readers of the overview; whether
# a payee can be a person.
# See Open questions in capabilities/sourcing-strategy-and-spend-overview.md.
Feature: Sourcing strategy and spend overview

  Scenario: The spend overview shows what the corporation spent with which vendors
    Given what was paid to each supplier for the corporation's purchases is available
    When the spend overview is compiled
    Then it shows what was spent with which vendors
    And compiling it places no order, chooses no supplier and pays nothing

  Scenario: A category approach stands once the Corporate buyer has approved it
    Given a spend overview has been compiled
    And a category approach has been drafted for a buying category of the corporation
    When the Corporate buyer approves the category approach
    Then that category approach stands for the corporation's own buying in the category

  @proposed
  Scenario: No category approach stands before the Corporate buyer has approved it
    Given a category approach has been drafted
    And the Corporate buyer has not approved it
    When the category approach for the buying category is asked for
    Then no category approach stands for the category

  Scenario: A category approach does not bind a Product Team's own buying
    Given a category approach stands for a buying category
    And a Product Team buys for itself in that category, within its limits
    When the Product Team chooses its supplier and places its order
    Then the category approach is not a condition of the Product Team's purchase
    And the Product Team's purchase is not approved or declined in Procurement

  Scenario: Team purchases are shown from Payables' records
    Given Product Teams have paid suppliers for their own purchases
    When the spend overview is compiled
    Then the teams' purchases are shown from Payables' records
    And no Product Team is asked to supply anything for the overview

  Scenario: A team vendor's risk goes to Enterprise risk
    Given the spend overview shows a risk with a vendor a Product Team uses
    When the risk is noticed in Procurement
    Then the risk is passed to Enterprise risk
    And nothing is decided about the team's vendor in Procurement
