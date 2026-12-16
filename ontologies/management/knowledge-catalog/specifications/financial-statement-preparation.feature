# id: mgmt:catalog/specification/financial-statement-preparation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/financial-statement-preparation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Decisions
#          from review, independent audit), ontologies/management/domain-models/context-map.md
#          (Accounting & financial reporting to Existing investor relations and to Tax & statutory
#          filings; External auditors), ontologies/management/knowledge-graph/graph.yaml (candidate mode)
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 12)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated, mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: which standards and which statements; when statements are due; audited
# statements for a raise; a finding that calls for a change; an approved statement found to be wrong. See
# Open questions in capabilities/financial-statement-preparation.md.
Feature: Financial statement preparation

  Scenario: Board-approved statements reach Tax & statutory filings
    Given the board has approved the financial statements for a period
    When a statutory financial filing that needs final figures falls due
    Then the board-approved statements are passed to Tax & statutory filings

  Scenario: The company's financial statements are produced from the closed books
    Given the books of a period are closed
    When the financial statements for that period are drafted from the books
    And the Financial controller approves them
    Then they stand as the company's financial statements for the period
    And they are available to Existing investor relations
    And the financial records are available to Tax & statutory filings

  @proposed
  Scenario: A drafted statement does not stand until the accountable role holder approves it
    Given financial statements have been drafted from the closed books
    And the Financial controller has not approved them
    When the company's financial statements are asked for
    Then the draft is not given as the company's financial statements

  Scenario: No statement is drafted from books that are not closed
    Given the books of a period are not closed
    When the financial statements for that period are asked for
    Then no statement is drafted as the company's financial statements for the period

  Scenario: The audit of the statements is supported and its findings go to the board
    Given an outside auditor has been arranged in Governance
    And the company's financial statements for a period are approved
    When the Outside auditor asks for the statements and the records behind them
    Then the Financial controller answers the auditor from the books
    And the auditor's findings are reported to the board

  Scenario: Statements supplied for due diligence leave nothing by themselves
    Given a prospective investor's due diligence request asks for the company's financial statements
    When the approved statements are supplied to New investor relations
    Then nothing is released to the prospective investor by that step
    And the statements are released only as an answer approved in due diligence support
