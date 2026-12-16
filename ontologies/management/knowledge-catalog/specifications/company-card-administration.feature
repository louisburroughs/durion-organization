# id: mgmt:catalog/specification/company-card-administration
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payables-specialist
# capability: mgmt:capability/company-card-administration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Payables; Decisions from review, who owns
#          employee expenses, company cards and financial fraud),
#          ontologies/management/domain-models/context-map.md (Payables to Accounting & financial
#          reporting, "Payments"), ontologies/management/knowledge-graph/graph.yaml (candidate mode and
#          the edge from Employment & separation)
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8, 9)
# rules: mgmt:catalog/policy/spend-reported-back-to-each-team, mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: who may hold a card and with what limit; who asks and whether the team
# confirms; whether a leaver's withdrawal waits for approval; spend that cannot be matched; a lost or
# misused card; how the card issuer is paid. See Open questions in
# capabilities/company-card-administration.md.
Feature: Company card administration

  Scenario: A company card is issued once a role holder has approved it
    Given a company card has been asked for an employee
    And the Payables specialist has approved the issue
    When the card is issued
    Then the employee holds a company card

  @proposed
  Scenario: No card is issued without a role holder's approval
    Given a company card has been asked for an employee
    And the Payables specialist has not approved the issue
    When the card is to be issued
    Then no card is issued

  Scenario: A leaver's card is withdrawn
    Given an employee who holds a company card is leaving
    And Employment & separation has given the leaver signal
    When the card is withdrawn
    Then the card can no longer be used

  Scenario: Spend on a card is settled, reconciled and recorded in the books of the team it belongs to
    Given spend has been made on a company card for a team
    When the spend is settled and reconciled
    Then the spend is passed on for recording
    And the spend is in the books of that team

  Scenario: Each card records the vendors it pays
    Given a company card pays a vendor for a team
    When the card's record is looked at
    Then it shows the vendors the card pays

  Scenario: The cards that pay a retired product's vendors are withdrawn
    Given a product is being retired
    And product retirement execution has ended its vendors and handed over the cards that pay them
    When the cards are withdrawn
    Then they can no longer be used

  Scenario: Card spend held by a fraud control waits for release
    Given a financial fraud control has held spend on a company card
    When the spend is to be settled
    Then it is not settled and not rejected
    And it waits until a role other than the requester releases it
