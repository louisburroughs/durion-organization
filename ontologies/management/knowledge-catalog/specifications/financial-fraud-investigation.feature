# id: mgmt:catalog/specification/financial-fraud-investigation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/financial-fraud-investigation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting;
#          Decisions from review, "Who owns employee expenses, company cards and financial fraud?"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/suspected-financial-fraud;
#          mgmt:journey/supplier-or-third-party-claim),
#          ontologies/management/knowledge-graph/graph.yaml (capability description, edges and candidate mode)
# rules: mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy,
#        mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9),
#       ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 20),
#       ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-026)
# Not covered, because undecided: whether Human Resources also investigates the same facts on the main route;
# how records are preserved on the main route;
# when a finding becomes a claim; reporting to an authority.
# See Open questions in capabilities/financial-fraud-investigation.md.
Feature: Financial fraud investigation

  Scenario: A suspicion that implicates someone in Accounting & financial reporting is handed to Compliance
    Given a suspicion of financial fraud implicates someone in Accounting & financial reporting
    When it is taken up
    Then it is not investigated in Accounting & financial reporting
    And it passes to Compliance by named hand-over
    And the Compliance officer instructs an outside investigator

  Scenario: Findings reach Compliance without names
    Given an investigation has established its findings
    And they implicate nobody in Accounting & financial reporting
    When they are reported to Compliance
    Then no person is named in them

  @proposed
  Scenario: Suspected fraud is investigated with a person leading and AI analysing the transactions
    Given a fraud control has raised a fraud alert, or someone has reported suspected financial fraud
    When the suspicion is taken up for investigation in Accounting & financial reporting
    Then the Financial controller leads the investigation
    And AI analyses the transactions concerned
    And the facts and the loss are established by the investigation, not taken from the alert

  Scenario: The records of the area concerned are drawn on
    Given an investigation concerns payments, expenses, cards, billing, refunds or credits
    When the facts are being established
    Then the payment, expense, card, billing, refund and credit records relevant to the case are drawn on
    And the records stay where they are kept

  Scenario: Findings that a supplier or another party owes the corporation are reported as a failure
    Given an investigation has established that a supplier or another party failed to meet what it owes the corporation
    When the findings are reported
    Then the failure is reported for a claim against that party
    And the investigation does not pursue the claim itself

  Scenario: An employee's conduct is left to Employment & separation
    Given an investigation's findings concern the conduct of an employee
    When the findings are reported
    Then no outcome about the employee is decided in the investigation
    And the findings go to Employment & separation, where any conduct outcome is decided

  Scenario: Enterprise risk receives only the loss and the risk entry
    Given an investigation has established its findings
    And they implicate nobody in Accounting & financial reporting
    When they are reported to Enterprise risk
    Then Enterprise risk receives the loss and the risk entry
    And nothing else of the findings goes to Enterprise risk

  Scenario: The investigation neither changes the controls nor books the loss
    Given an investigation has established the facts and the loss
    When the investigation ends
    Then the fraud-prevention strategy and the fraud controls are unchanged by the investigation
    And the loss is not booked by the investigation
