# id: mgmt:catalog/specification/controller-fraud-outside-investigation
# status: draft
# steward: TBD
# capability: mgmt:capability/controller-fraud-outside-investigation
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15; Finance & Investor Relations 9),
#          ontologies/management/domain-models/domain-map.md (Compliance),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/suspected-financial-fraud)
# rules: mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy,
#        mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: what qualifies an outside investigator; reporting to an authority; preserving
# records; joining HR's investigation; who besides the Compliance officer reads the findings.
# See Open questions in capabilities/controller-fraud-outside-investigation.md.
Feature: Outside investigation of fraud implicating the Financial controller

  Scenario: A suspicion that implicates the Financial controller is investigated under Compliance by an outside investigator
    Given a suspicion of financial fraud implicates the Financial controller
    And it has been handed to Compliance by name
    When the suspicion is taken up
    Then it is not investigated in Accounting & financial reporting
    And the Compliance officer instructs an outside investigator
    And the Financial controller takes no part in the investigation

  Scenario: The outside investigator is engaged through Corporate purchasing
    Given the Compliance officer has decided that an outside investigator is needed
    When the investigator is to be engaged
    Then the engagement is a corporate purchase made through Corporate purchasing
    And the investigator is instructed only once the engagement is in place

  Scenario: The Compliance officer takes the stages the Financial controller would hold
    Given an investigation of the Financial controller is open
    When the findings are reported and the controls are corrected
    Then the Compliance officer holds the stages the Financial controller holds in any other case
    And the Financial controller holds none of them

  Scenario: Findings are recorded by a person and handed to those who must act
    Given the outside investigator has delivered its findings
    When the Compliance officer records them
    Then the findings are handed to Employment & separation for any conduct outcome
    And a loss that becomes a claim is handed to Disputes & claims
    And the loss is made known to Enterprise risk

  Scenario: The investigation decides no conduct outcome and pursues no claim
    Given the outside investigator has delivered its findings
    When the findings are recorded
    Then no outcome about the Financial controller's employment is decided in the investigation
    And no claim is taken in or pursued in the investigation

  Scenario: No AI agent instructs the investigator or records the findings
    Given an outside investigation is open
    When an AI agent is asked to instruct the investigator or record the findings
    Then it is refused
