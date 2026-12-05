# id: mgmt:catalog/specification/financial-fraud-controls
# status: draft
# steward: TBD
# capability: mgmt:capability/financial-fraud-controls
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Compliance;
#          Decisions from review, "Who owns employee expenses, company cards and financial fraud?"),
#          ontologies/management/domain-models/context-map.md (Compliance to Accounting & financial
#          reporting, "Fraud-prevention strategy"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/suspected-financial-fraud),
#          ontologies/management/knowledge-graph/graph.yaml (capability description and candidate mode)
# rules: mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
# Not covered, because undecided: what the controls are and what each requires; what happens to a
# transaction a control blocks or holds; what the controls do at the review and lock of a period; the
# limits the AI works within; who reviews an alert about someone who operates the controls; who may change
# a control; whether payroll is covered.
# See Open questions in capabilities/financial-fraud-controls.md.
Feature: Financial fraud controls

  Scenario: The controls are operated under Compliance's fraud-prevention strategy
    Given Compliance has set the fraud-prevention strategy
    When the fraud controls are operated in Accounting & financial reporting
    Then the controls operated are those the strategy calls for
    And the strategy itself is not set or changed by operating the controls

  Scenario: A transaction in an area the controls cover is checked
    Given the fraud controls are in operation
    When a payment, an expense claim, card spend, a billing item or an entry in the books arises
    Then the transaction is checked by the controls for its area

  Scenario: An anomaly is flagged and reviewed by the accountable role holder afterwards
    Given the fraud controls are in operation
    When a control finds an anomaly in a transaction
    Then an alert is raised for the anomaly
    And the Financial controller reviews the alert and its outcome afterwards

  Scenario: A flagged anomaly is available to start an investigation
    Given a control has raised an alert for an anomaly
    When suspected financial fraud is taken up for investigation
    Then the alert is available to the investigation as what was detected

  Scenario: Operating the controls establishes no facts about a person
    Given a control has raised an alert that points at a person
    When the alert is reviewed
    Then no finding about the person is made by the controls
    And establishing the facts and the loss is left to financial fraud investigation
