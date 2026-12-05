# id: mgmt:catalog/specification/company-card-administration
# status: draft
# steward: TBD
# capability: mgmt:capability/company-card-administration
# sources: ontologies/management/domain-models/domain-map.md (Payables; Decisions from review, who owns
#          employee expenses, company cards and financial fraud),
#          ontologies/management/domain-models/context-map.md (Payables to Accounting & financial
#          reporting, "Payments"), ontologies/management/knowledge-graph/graph.yaml (candidate mode and
#          the edge from Employment & separation)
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
