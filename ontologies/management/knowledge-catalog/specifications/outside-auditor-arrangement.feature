# id: mgmt:catalog/specification/outside-auditor-arrangement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-secretary
# capability: mgmt:capability/outside-auditor-arrangement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review on the
#          independent audit, the outside auditor as a role and roles held outside Durion),
#          ontologies/management/domain-models/context-map.md (External parties, External auditors and Governance),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability, mode and roles),
#          mgmt:catalog/contract/financial-statement-preparation (precondition 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 8)
# rules: mgmt:catalog/policy/outside-audit-arranged-in-governance
# Not covered, because undecided: what makes an auditor independent; which listed signatory signs the engagement (it is signed through Above-limit contract signature); what follows
# when the auditor does not take the engagement or reports late.
# See Open questions in capabilities/outside-auditor-arrangement.md.
Feature: Outside auditor arrangement

  Scenario: An outside auditor is arranged for an audit that is due
    Given an audit of Durion's books and controls is due
    And the Corporate secretary has selected an auditor outside Durion
    And the board has appointed that auditor
    And the engagement has been ordered through Procurement
    When the Corporate secretary engages the auditor
    Then an outside auditor stands as arranged for the audit of Durion's books and controls
    And the audit engagement has the outside auditor report to the board

  Scenario: No auditor stands as arranged until a role holder has engaged it
    Given a comparison of possible auditors has been prepared with AI help
    And the Corporate secretary has engaged no auditor
    When it is asked whether an outside auditor is arranged
    Then no auditor stands as arranged

  Scenario: An audit is not supported by anyone as the auditor before an auditor is arranged
    Given no outside auditor has been arranged
    When Accounting & financial reporting is to support an audit of the financial statements
    Then nothing is named to it as the outside auditor
    And the matter comes to Governance, where the outside auditor is arranged

  Scenario: What the outside auditor reports reaches Governance for the board
    Given an outside auditor has been arranged
    And the outside auditor has reported its findings on Durion's books and controls
    When the auditor's report is recorded
    Then the auditor's findings are available to board reporting for the board
    And the findings are recorded as coming from the outside auditor

  Scenario: The board appoints the auditor chosen in Governance
    Given the Corporate secretary has selected an auditor outside Durion
    And the board has not appointed it
    When the engagement is to be handed to the auditor
    Then nothing is handed to the auditor
    And the selection is taken to the board through board reporting

  Scenario: The auditor's findings pass from Governance to Compliance
    Given the outside auditor's findings have been recorded in Governance
    When the findings are passed on for follow-up
    Then the findings reach Compliance from Governance
