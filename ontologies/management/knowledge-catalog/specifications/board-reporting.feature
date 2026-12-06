# id: mgmt:catalog/specification/board-reporting
# status: draft
# steward: TBD
# capability: mgmt:capability/board-reporting
# sources: ontologies/management/domain-models/domain-map.md (Governance; Team budget & profit-share allocation;
#          Decisions from review on the board and the outside auditor),
#          ontologies/management/domain-models/context-map.md (Enterprise risk to Governance; External parties),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and mode)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
# Not covered, because undecided: whether the capital allocation is approved by the board, by the
# Management Team's consensus or by the CEO (gap in mgmt:journey/portfolio-capital-allocation, stage 5);
# the full list of matters that need the board's approval; what follows when the board does not
# approve; a matter between meetings; whether the board pack passes the disclosure gate.
# See Open questions in capabilities/board-reporting.md.
Feature: Board reporting

  Scenario: The board receives its reporting
    Given a board meeting is due
    And the corporate performance measures, the risk appetite reporting and the audit and control findings have been supplied
    And the Corporate secretary has approved the board pack
    When the board pack is passed to the board
    Then the board has received the corporate performance measures
    And the board has received the risk appetite reporting
    And the board has received the audit and control findings

  Scenario: A board pack is not passed to the board until a role holder has approved it
    Given a board pack has been assembled from the measures and findings
    And the Corporate secretary has not approved it
    When the board pack is due to be passed to the board
    Then nothing is passed to the board as the board pack

  Scenario: The board's approval of a matter reserved to it is brought back
    Given a larger item of the corporation's own capital spending has been put to the board
    When the board approves the item
    Then the board's approval is brought back to Team budget & profit-share allocation
    And the approval is brought back as the board gave it

  Scenario: A matter the board has not approved is not brought back as approved
    Given the profit rules the Management Team is paid under have been put to the board
    And the board has not approved them
    When the outcome is asked for
    Then the rules are not brought back as approved by the board

  Scenario: The outside auditor's findings reach the board
    Given the outside auditor has reported findings from the audit of Durion's books and controls
    When the board's reporting is prepared
    Then the board receives the outside auditor's findings
