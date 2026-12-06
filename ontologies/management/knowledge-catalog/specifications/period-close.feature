# id: mgmt:catalog/specification/period-close
# status: draft
# steward: TBD
# capability: mgmt:capability/period-close
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting),
#          ontologies/management/domain-models/context-map.md (Accounting & financial reporting to Capital planning),
#          ontologies/management/domain-models/journey-map.md (Closing the books for a period; Financial
#          wind-down of a retired, sold or transferred product),
#          ontologies/management/knowledge-catalog/glossary.md (Closed period, Actuals),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: what a period is and by when it is closed; what must be complete before
# a close is proposed; how a team's accounts are closed when its product ends and how profit participation
# is settled for a product that ends mid-period; reopening a closed period. See Open questions in
# capabilities/period-close.md.
Feature: Period close

  Scenario: A period is closed once a role holder has approved the close
    Given a financial period has ended
    And a close of the period has been proposed
    When the Financial controller approves the close
    Then the period's per-team and consolidated books are closed
    And the period's actuals are final for planning and reporting

  Scenario: A proposed close that is not approved leaves the period open
    Given a close of a period has been proposed
    And the Financial controller has not approved it
    When the period's actuals are asked for as final
    Then the period is not treated as closed
    And its actuals are not given as final

  Scenario: A declined close does not stand
    Given a close of a period has been proposed
    When the Financial controller declines it
    Then the period stays open
    And the close can be proposed again

  Scenario: The actuals of a closed period are not changed
    Given a period is closed
    When an item that belongs to that period arrives
    Then the closed period's actuals are unchanged

  Scenario: Closing the books decides nothing for a team
    Given a team has spending in a period
    When the period is closed
    Then no spending of the team has been approved or refused by the close
    And the team's budget is unchanged
