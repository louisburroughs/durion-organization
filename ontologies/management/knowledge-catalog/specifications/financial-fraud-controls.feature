# id: mgmt:catalog/specification/financial-fraud-controls
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/financial-fraud-controls
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Compliance;
#          Decisions from review, "Who owns employee expenses, company cards and financial fraud?"),
#          ontologies/management/domain-models/context-map.md (Compliance to Accounting & financial
#          reporting, "Fraud-prevention strategy"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/suspected-financial-fraud),
#          ontologies/management/knowledge-graph/graph.yaml (capability description and candidate mode)
# rules: mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
# Not covered, because undecided: what the controls are and what each requires; the limits the AI works
# within beyond holding; who may change a control; whether payroll is covered.
# See Open questions in capabilities/financial-fraud-controls.md.
Feature: Financial fraud controls

  Scenario: The controls are operated under Compliance's fraud-prevention strategy
    Given the fraud-prevention strategy has been set in Compliance
    When the fraud controls are operated in Accounting & financial reporting
    Then the controls operated are those the strategy calls for
    And the strategy itself is not set or changed by operating the controls

  Scenario: A transaction in an area the controls cover is checked
    Given the fraud controls are in operation
    When a payment, an expense claim, card spend, a billing item or an entry in the books arises
    Then the transaction is checked by the controls for its area

  @proposed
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

  Scenario: A control holds but never rejects, and another role releases
    Given a control has found an anomaly in a payment or claim
    When the control acts on it
    Then the payment or claim is held and not rejected
    And only a role other than the one that requested it may release it

  Scenario: A period locks only with every fraud alert cleared or carried forward
    Given a period is to be locked
    When an alert for the period is neither cleared nor carried forward with a reason
    Then the period does not lock

  Scenario: Findings reach Compliance without names
    Given the controls have findings for Compliance
    And no finding implicates someone in Accounting & financial reporting
    When the findings are passed to Compliance
    Then no person is named in them

  Scenario: A finding that implicates someone in Accounting & financial reporting is handed over by name
    Given a finding implicates someone in Accounting & financial reporting
    When it is passed to Compliance
    Then it is handed over by name
    And the Compliance officer instructs an outside investigator
