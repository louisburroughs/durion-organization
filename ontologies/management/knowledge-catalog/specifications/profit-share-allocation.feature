# id: mgmt:catalog/specification/profit-share-allocation
# status: draft
# steward: TBD
# capability: mgmt:capability/profit-share-allocation
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Team budget & profit-share
#          allocation; Payroll & benefits; Decisions from review, "Is the Management Team included in
#          corporate profit sharing?", "What may the Management Team's profit share be used for?"),
#          ontologies/management/knowledge-graph/graph.yaml (mode and mode reason, candidates)
# rules: mgmt:catalog/policy/profit-sharing-follows-team-membership, mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
# Not covered, because undecided: how the share is set; how the allocation is put to the board and how the
# approved allocation reaches payroll; a member's personal stake; what the team may do after the board
# declines; the path for uses other than payments to members. See Open questions in
# capabilities/profit-share-allocation.md.
Feature: Profit-share allocation

  Background:
    Given the Management Team's share of corporate profits for the period has been calculated

  Scenario: The team allocates its share and the board approves
    Given the Management Team has reached consensus on how its share is allocated
    When the board approves the allocation
    Then the share is allocated as the team decided

  Scenario: An allocation the board has not approved does not stand
    Given the Management Team has reached consensus on how its share is allocated
    When the board has not approved the allocation
    Then the allocation does not stand
    And nothing is paid out or applied from it

  Scenario: The share may be allocated to uses other than payments to members
    Given the Management Team has reached consensus to allocate part of its share to a use other than payments to members
    When the board approves the allocation
    Then that part is allocated to the use the team decided

  Scenario: Bonuses the team allocates to its members are paid through payroll
    Given the board has approved an allocation that gives bonuses to members of the Management Team
    When the allocation is carried out
    Then the bonuses are passed to Payroll & benefits to be paid
    And each member's base pay stays the published rate for the role

  Scenario: No AI agent decides the allocation
    Given options for the allocation have been modelled with the help of AI
    When the options are put to the team
    Then the allocation is decided by the members themselves
