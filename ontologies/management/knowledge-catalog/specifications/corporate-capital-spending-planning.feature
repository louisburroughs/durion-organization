# id: mgmt:catalog/specification/corporate-capital-spending-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-budget-steward
# capability: mgmt:capability/corporate-capital-spending-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Team budget & profit-share allocation; Capital planning;
#          Decisions from review: "Who plans the corporation's own capital spending?" and "Where does approval of the
#          corporation's own capital spending sit?"),
#          ontologies/management/domain-models/context-map.md (Board of directors & advisors and Team budget & profit-share allocation),
#          ontologies/management/domain-models/journey-map.md (corporate-purchase stage 1; mgmt-corporate-capital-spending stages 1 to 5),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39, mgmt3-079: the line),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-044)
# rules: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending,
#        mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: what makes an item capital rather than operating spending; an item that does not fit the budget or the cash
# forecast; what the team may do when the board does not approve. See Open questions in
# capabilities/corporate-capital-spending-planning.md.
# The last scenario rests on the capability's candidate mode (AI-assisted), which is not agreed.
Feature: Corporate capital spending planning
  Planning the corporation's own capital spending within the Management Team's own budget, deciding routine spending
  inside the team and taking larger items to the board, apart from the portfolio capital allocated in Capital planning.

  Scenario: A capital item for the corporation itself is planned in the Management Team's own budget
    Given the corporation needs a capital item for itself
    When the Management Team budget steward plans the item
    Then the item is planned in the Management Team's own budget
    And it is not allocated in Capital planning and no funding envelope is set for it

  Scenario: A routine item is decided inside the team
    Given a planned capital item is a routine item
    When the Management Team decides to spend on it
    Then the item is decided inside the team
    And what the plan provides for is passed on to be bought for the corporation in Procurement

  Scenario: A larger item goes to the board for approval
    Given a planned capital item is a larger item
    When the Management Team has agreed to put it forward
    Then the item is taken to the board for approval
    And the item is not approved, and nothing is passed on to be bought, until the board has approved it

  Scenario: An item in the approved budget, within 5% and 12 months, is routine
    Given a planned capital item is in the board-approved annual budget
    And it is not a single commitment above 5% of the annual operating budget
    And it does not commit the corporation for longer than 12 months
    When the Management Team considers the item
    Then the item is a routine item, decided inside the team

  Scenario Outline: An item outside the approved budget, above 5% or longer than 12 months goes to the board
    Given a planned capital item <condition>
    When the Management Team considers the item
    Then the item is a larger item
    And it is not decided inside the team

    Examples:
      | condition                                                          |
      | is not in the board-approved annual budget                         |
      | is a single commitment above 5% of the annual operating budget     |
      | commits the corporation for longer than 12 months                  |

  Scenario: A recorded capital decision reaches Procurement
    Given the Management Team has decided a routine capital item, or the board has approved a larger one
    When what the plan provides for is passed on to Procurement
    Then the recorded capital decision goes with it
    And Corporate purchasing does not buy until it has the recorded decision

  Scenario: Portfolio capital and corporate retained funds are not planned here
    Given a request concerns capital for the product portfolio or corporate retained funds
    When it is put forward as the corporation's own capital spending
    Then it is not planned in the Management Team's own budget
    And it is taken to Capital planning

  @proposed
  Scenario: An AI agent prepares the case and does not decide
    Given an AI agent has prepared the case and compared the options for a capital item
    When the case is put to the team
    Then the case decides nothing
    And the members judge the priorities and whether the item is taken to the board
