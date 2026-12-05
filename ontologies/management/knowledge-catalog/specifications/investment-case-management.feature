# id: mgmt:catalog/specification/investment-case-management
# status: draft
# steward: TBD
# capability: mgmt:capability/investment-case-management
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Capital planning),
#          ontologies/management/domain-models/context-map.md (section 1, Strategy, Product portfolio
#          management and Capital planning; section 2, Strategy & Governance to Finance & Investor
#          Relations and to Human Resources; section 3, Product Teams and Product portfolio management)
# Not covered, because undecided: a case that does not fit its funding envelope; a case that does not
# follow the themes and goals; a Product Team that disagrees with its case; what workforce planning takes
# from the portfolio; cases for teams other than Product Teams.
# The approval scenarios rest on the capability's candidate mode (AI-led and human-approved).
# See Open questions in capabilities/investment-case-management.md.
Feature: Investment case management

  Scenario: An approved investment case is sent to Capital planning
    Given an investment case has been drafted for a product and its Product Team
    And the case states the product, the outcome, the capacity, the cost and the timing
    When the Portfolio steward approves the case
    Then the approved case is sent to Capital planning
    And it is the current investment case for that product and Product Team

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

  Scenario: A case is kept current
    Given a product has a current investment case
    When product results come back from the Product Team, or the strategic themes and goals or the funding envelopes change
    Then the case is refreshed
    And the refreshed case is approved again before it is sent to Capital planning

  Scenario: A case asks for capacity and never names people
    Given an investment case is drafted for a product and its Product Team
    When the case states the capacity it asks for
    Then the capacity is stated as roles, skills and timing
    And no person is named in the case
