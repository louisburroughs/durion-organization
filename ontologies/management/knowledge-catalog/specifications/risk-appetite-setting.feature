# id: mgmt:catalog/specification/risk-appetite-setting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/risk-appetite-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 5),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066, mgmt-071),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037, mgmt2-038),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
# Not covered, because undecided: the thresholds of the tolerance measures (after four quarterly team risk
# reports); its review interval; who accepts a residual risk above it.
# See Open questions in capabilities/risk-appetite-setting.md.
Feature: Risk appetite setting

  Scenario: The risk appetite is drafted in Governance from Enterprise risk's input and submitted to the board
    Given input on the risk position has come from Enterprise risk
    When the risk appetite is drafted in Governance
    Then the draft is submitted for the board's approval
    And the draft is not the risk appetite in force

  Scenario: A risk that cannot be brought within the appetite leads to a new draft
    Given a risk cannot be brought within the risk appetite in force
    When it is reported to Governance in Enterprise risk's risk appetite reporting
    Then the risk appetite is drafted again in Governance and submitted for the board's approval
    And the new draft is made at the risk and capital input of delegated limit setting, or as a separate act of risk appetite setting
    And it is not drafted inside Enterprise risk's assessment against the appetite
    And the appetite in force stands until the board approves the new one

  Scenario: The approved appetite and each revision reach Enterprise risk
    Given the board has approved a risk appetite, or a revision of it
    When the approval is recorded
    Then the appetite in force reaches Enterprise risk from Governance
    And it is read in Enterprise risk when risks are assessed and ranked against it

  Scenario: Only the board's approval makes a risk appetite the one in force
    Given a risk appetite has been drafted
    And the board has not approved it
    When the risk appetite in force is asked for
    Then the draft is not given as the risk appetite

  Scenario: Enterprise risk does not originate the risk appetite
    Given the board has approved a risk appetite
    When it is applied in an assessment in Enterprise risk
    Then the appetite applied is the one set in Governance and approved by the board
    And it has not been set or changed in Enterprise risk

  Scenario: Delegated limits wait for the approved appetite
    Given the board has not approved the risk appetite
    When a delegated limit is to be drafted
    Then no limit is drafted

  Scenario: A drafted appetite states each of the six categories with a sentence, a level and tolerance measures
    Given the risk appetite is being drafted in Governance
    When the appetite is stated
    Then each of the six categories has one plain sentence, a level and its named tolerance measures
    And no threshold is given for a measure before four quarterly team risk reports have been made
