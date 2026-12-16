# id: mgmt:catalog/specification/fraud-prevention-strategy
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/fraud-prevention-strategy
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from
#          review, "Who owns employee expenses, company cards and financial fraud?"),
#          ontologies/management/domain-models/context-map.md (Compliance to Accounting & financial reporting),
#          ontologies/management/domain-models/journey-map.md (Investigating suspected financial fraud, stages 5
#          and 6; Setting and revising the fraud-prevention strategy, trigger, outcome and stages 1 and 4),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason, edge to Enterprise risk),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15;
#          Finance & Investor Relations 9),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
# rules: mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
# Not covered, because undecided: who agrees the strategy (the Compliance officer or the Management Team); what
# the strategy contains and how often it is reviewed; how the operation of the controls comes back to Compliance; whether
# the strategy reaches Payables directly; who changes a fraud control; whether payroll is covered.
# See Open questions in capabilities/fraud-prevention-strategy.md.
Feature: Fraud-prevention strategy

  Scenario: The strategy is set in Compliance and Finance operates the controls under it
    Given the corporation needs a strategy for preventing financial fraud
    When the Compliance officer sets the fraud-prevention strategy
    Then the strategy reaches Accounting & financial reporting
    And Finance operates the fraud controls under it
    And Finance does not set or change the strategy

  Scenario: A weakness a fraud case shows leads to a revision of the strategy
    Given a financial fraud investigation has reported findings that show a weakness the strategy does not address
    When the Compliance officer revises the fraud-prevention strategy
    Then the revised strategy reaches Accounting & financial reporting
    And no fraud control is changed by the revision itself

  Scenario: Setting the strategy operates no control and makes no finding about a person
    Given the fraud-prevention strategy is being set or revised
    When a fraud control is to be operated or changed, or the facts about a suspected fraud are to be established
    Then nothing of the kind is done by setting the strategy
    And the controls stay with Accounting & financial reporting and the facts with financial fraud investigation

  Scenario: Expenses and company cards are covered by the strategy and controlled in Accounting & financial reporting
    Given employee expenses and company cards sit in Payables
    When the fraud-prevention strategy covers them
    Then their fraud controls are operated in Accounting & financial reporting under the strategy

  Scenario: The fraud risk the strategy addresses reaches the enterprise risk register
    Given the fraud-prevention strategy has been set or revised
    When the fraud risk it addresses is reported
    Then the fraud risk is passed to Enterprise risk for the enterprise risk register

  Scenario: Fraud implicating anyone in Accounting & financial reporting is investigated under Compliance
    Given a suspected financial fraud implicates the Financial controller or anyone else in Accounting & financial reporting
    When the suspicion is to be investigated
    Then it is not investigated in Accounting & financial reporting
    And it is investigated under Compliance with an outside investigator

  Scenario: A finding implicating someone in Accounting & financial reporting passes by named hand-over
    Given a financial fraud control in Accounting & financial reporting has a finding
    And the finding implicates someone in Accounting & financial reporting
    When the finding is passed on
    Then it reaches Compliance by named hand-over
    And the Compliance officer instructs an outside investigator
    And every other finding reaches Compliance without names
