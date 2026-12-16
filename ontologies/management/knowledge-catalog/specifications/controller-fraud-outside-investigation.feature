# id: mgmt:catalog/specification/controller-fraud-outside-investigation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/controller-fraud-outside-investigation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15; Finance & Investor Relations 9),
#          ontologies/management/domain-models/domain-map.md (Compliance),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/suspected-financial-fraud),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-022, mgmt2-031, mgmt2-032, mgmt2-033, mgmt2-034, mgmt2-097),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (5, 20),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-21, mgmt3-065; mgmt3-016),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-04, mgmt4-064; R-01, mgmt4-073; C-06),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (L4-21),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-012, mgmt5-013)
# rules: mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy,
#        mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: reporting to an authority (needs evidence).
# See Open questions in capabilities/controller-fraud-outside-investigation.md.
Feature: Outside investigation of fraud implicating someone in Accounting & financial reporting

  # Third open register, P-21 (mgmt3-065): policy content The Board set, draft, marked "needs evidence".
  Scenario Outline: Only an investigator that is independent, competent and bound is instructed
    Given the engagement of an outside investigator is in place and a legal hold has been requested
    And the investigator <fails>
    When the investigator is to be instructed
    Then nobody is instructed
    And the Compliance officer chooses another investigator that meets the three tests

    Examples:
      | fails |
      | has worked on Durion's accounting, books or audit in the last three years |
      | has a tie to Accounting staff |
      | has a lead who holds no forensic accounting or fraud examination credential |
      | has not signed a confidentiality and conflicts declaration |
      | will not report only to Compliance |

  # Fourth open register, P-04 (mgmt4-064): policy content The Board set, draft, marked "needs evidence".
  Scenario: The investigator is chosen by comparing at least two firms
    Given the Compliance officer has decided that an outside investigator is needed
    When the investigator is chosen
    Then at least two firms are asked for a proposal
    And each is checked against the three tests with evidence
    And the choice is made on fit, availability and cost, and the reasons are recorded
    And nobody implicated takes part in the choice

  Scenario: The board confirms the choice when a founder or a board member is implicated
    Given the suspicion implicates a founder or a board member
    When the Compliance officer has chosen an investigator
    Then the board, without the person implicated, confirms the choice
    And nobody is instructed before it has

  # Fourth open register, R-01 (mgmt4-073) and C-06.
  Scenario: On this branch the Records manager places the hold and receives what to preserve
    Given a suspicion implicating someone in Accounting & financial reporting has been handed to Compliance
    When the Compliance officer requests the legal hold on finance records
    Then the Compliance officer records in the hold request that implication of Accounting & financial reporting cannot be ruled out
    And the Records manager places the hold
    And which records to preserve goes to Records management & retention, not to Accounting & financial reporting

  Scenario: A suspicion that implicates someone in Accounting & financial reporting is investigated under Compliance by an outside investigator
    Given a suspicion of financial fraud implicates the Financial controller or anyone else in Accounting & financial reporting
    And it has been handed to Compliance by name
    When the suspicion is taken up
    Then it is not investigated in Accounting & financial reporting
    And the Compliance officer instructs an outside investigator
    And the person implicated takes no part in the investigation

  Scenario: Records are preserved by a legal hold before the investigator is instructed
    Given a suspicion implicating someone in Accounting & financial reporting has been handed to Compliance
    And no legal hold covering the records has been requested
    When the outside investigator is to be instructed
    Then nobody is instructed
    And the Compliance officer first requests a legal hold through Legal hold handling

  Scenario: The outside investigator is engaged through Corporate purchasing
    Given the Compliance officer has decided that an outside investigator is needed
    When the investigator is to be engaged
    Then the engagement is a corporate purchase made through Corporate purchasing
    And the investigator is instructed only once the engagement is in place

  Scenario: The Compliance officer takes the stages the Financial controller would hold
    Given an outside investigation is open
    When the findings are reported and the controls are corrected
    Then the Compliance officer holds the stages the Financial controller holds in any other case
    And the person implicated holds none of them

  Scenario: Compliance holds the hold notice and only what to preserve leaves Compliance
    Given the Compliance officer has requested a legal hold covering the records of an outside investigation
    When records must be preserved under it
    Then the hold notice is held in Compliance
    And Records management & retention is told only which records to preserve
    And Accounting & financial reporting is given nothing about the hold: not the hold notice, the hold request, the judgement or which records to preserve

  Scenario: Governance is told that an investigation of someone in Accounting & financial reporting is open
    Given an outside investigation of the Financial controller, or of anyone else in Accounting & financial reporting, has started
    When the investigator is instructed
    Then Governance is told that the investigation is open, for the board through board reporting
    And Governance is given none of the findings to act on

  Scenario: Findings are recorded by a person and each reader receives only what it must act on
    Given the outside investigator has delivered its findings
    When the Compliance officer records them
    Then the findings that concern an employee are handed to Employment & separation for any conduct outcome
    And what a claim or an insurance claim needs is handed to Disputes & claims
    And the loss and the risk entry are made known to Enterprise risk
    And Accounting & financial reporting receives only the established loss amount and the control failures it must correct
    And when the investigation closes the established loss and the control failures found go to Governance for the board

  Scenario: Accounting & financial reporting never receives the findings in full
    Given the findings of an outside investigation are recorded
    When the findings in full are asked for by, or are to go to, Accounting & financial reporting
    Then nothing beyond the established loss amount and the control failures it must correct is given

  Scenario: The outside investigation stays apart from Human Resources' investigation
    Given the findings of an outside investigation concern an employee
    When they are handed to Employment & separation
    Then Employment & separation decides any conduct outcome on them
    And Human Resources does not re-investigate the same facts or instruct or join the outside investigator

  Scenario: The investigation decides no conduct outcome and pursues no claim
    Given the outside investigator has delivered its findings
    When the findings are recorded
    Then no outcome about the employment of the person implicated is decided in the investigation
    And no claim is taken in or pursued in the investigation

  @proposed
  Scenario: No AI agent instructs the investigator or records the findings
    Given an outside investigation is open
    When an AI agent is asked to instruct the investigator or record the findings
    Then it is refused
