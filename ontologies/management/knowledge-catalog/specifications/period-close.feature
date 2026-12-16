# id: mgmt:catalog/specification/period-close
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/period-close
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting),
#          ontologies/management/domain-models/context-map.md (Accounting & financial reporting to Capital planning),
#          ontologies/management/domain-models/journey-map.md (Closing the books for a period; Financial
#          wind-down of a retired, sold or transferred product),
#          ontologies/management/knowledge-catalog/glossary.md (Closed period, Actuals),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7, 9)
# Not covered, because undecided: what a period is and by when it is closed; what else must be complete
# before a close is proposed; how a team's accounts are closed for good when its product ends; reopening a
# closed period. See Open questions in capabilities/period-close.md.
Feature: Period close

  Scenario: A period is closed once a role holder has approved the close
    Given a financial period has ended
    And a close of the period has been proposed
    When the Financial controller approves the close
    Then the period's per-team and consolidated books are closed
    And the period's actuals are final for planning and reporting

  @proposed
  Scenario: A proposed close that is not approved leaves the period open
    Given a close of a period has been proposed
    And the Financial controller has not approved it
    When the period's actuals are asked for as final
    Then the period is not treated as closed
    And its actuals are not given as final

  @proposed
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

  Scenario: A period locks only with every fraud alert cleared or carried forward
    Given a close of a period has been proposed
    And a fraud alert for the period is neither cleared nor carried forward with a reason
    When the close is to be approved
    Then the period stays open
    And it locks only once the alert is cleared or carried forward with a reason

  Scenario: Profit participation of an ended product is settled to its end date
    Given a product has ended under a retirement, sale or spin-off decision
    When its team's last period is closed
    Then its profit participation is settled to the product's end date
    And late or unattributed money for it waits in a suspense account
