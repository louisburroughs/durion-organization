# id: mgmt:catalog/specification/investment-case-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/investment-case-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Capital planning),
#          ontologies/management/domain-models/context-map.md (section 1, Strategy, Product portfolio
#          management and Capital planning; section 2, Strategy & Governance to Finance & Investor
#          Relations and to Human Resources; section 3, Product Teams and Product portfolio management)
# Not covered, because undecided: how a changed portfolio envelope comes back into a case already approved; a case that does not
# follow the themes and goals; a Product Team that disagrees with its case; what workforce planning takes
# from the portfolio; cases for teams other than Product Teams.
# Decided in Strategy & Governance 11 and Product Team Finance 9 (decisions-steward-survey.md): the funding request and
# the results report scenarios.
# The approval scenarios rest on the capability's candidate mode (AI-led and human-approved).
# See Open questions in capabilities/investment-case-management.md.
Feature: Investment case management

  @proposed
  Scenario: An approved investment case is sent to Capital planning
    Given an investment case has been drafted for a product and its Product Team
    And the case states the product, the outcome, the capacity, the cost and the timing
    When the Portfolio steward approves the case
    Then the approved case is sent to Capital planning
    And it is the current investment case for that product and Product Team

  @proposed
  Scenario: A case that is not approved is not sent
    Given an investment case has been drafted for a product and its Product Team
    And the Portfolio steward has not approved it
    When investment cases are sent to Capital planning
    Then the draft is not sent
    And no funding is requested on the draft

  Scenario: The investment case is the single message from the portfolio to Capital planning
    Given a product needs funding
    When the funding is requested of Capital planning
    Then it is requested through the product's investment case
    And nothing else from the portfolio model is sent to Capital planning in its place
    And the case is stated in the portfolio's own terms, which Finance translates into its own

  @proposed
  Scenario: A case is kept current
    Given a product has a current investment case
    When product results come back from the Product Team, or the strategic themes and goals or the funding envelopes change
    Then the case is refreshed
    And the refreshed case is approved again before it is sent to Capital planning

  Scenario: A team's request for extra funding is a separate request
    Given a Product Team's need does not fit its budget
    When the team asks for extra funding
    Then the request goes to Product portfolio management as a funding request
    And it is decided in Product portfolio management with Capital planning

  # ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (9)
  Scenario: The decision back on a funding request returns to the requesting team
    Given a Product Team's Team budget & P&L has sent a funding request
    And Capital planning has given its part of the answer
    When the request is decided in Product portfolio management
    Then the decision back goes to the team's Team budget & P&L on the same row
    And the team's agreed budget is unchanged until the team agrees a revision by its own consensus

  Scenario: A team's health and financial risk reach the portfolio review inside its results report
    Given a Product Team sends its results report
    When the portfolio review is prepared
    Then the team's health and financial risk come inside the report

  Scenario: A case asks for capacity and never names people
    Given an investment case is drafted for a product and its Product Team
    When the case states the capacity it asks for
    Then the capacity is stated as roles, skills and timing
    And no person is named in the case
