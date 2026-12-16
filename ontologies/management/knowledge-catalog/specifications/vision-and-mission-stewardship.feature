# id: mgmt:catalog/specification/vision-and-mission-stewardship
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/vision-and-mission-stewardship
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (candidate capability and its edges; basis: proposal),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-strategy-cycle, stage 4),
#          ontologies/management/domain-models/domain-map.md (Strategy; Brand & corporate communications),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1 and 2)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name
# Decided 7 December 2026 (Strategy & Governance 2): the vision and mission fold into theme setting; these
# scenarios move to Strategic theme setting when the graph folds the capability.
# Not covered, because undecided: what follows when the themes and goals do not align; whether they bind a
# team; a change while themes, goals or communications rest on them.
# See Open questions in capabilities/vision-and-mission-stewardship.md.
Feature: Vision and mission stewardship

  Scenario: The vision and mission are reviewed when the strategy is renewed
    Given the corporate strategy is due for renewal
    When the vision and mission are reviewed
    Then the vision and mission are either kept as they are or put forward for revision
    And the current vision and mission are at hand for the drafting of the themes and goals

  Scenario: A draft is not the vision and mission
    Given a draft of the vision or the mission has been prepared
    And the Management Team has not decided it by consensus
    When the vision and mission are asked for
    Then the draft is not given as the vision and mission
    And nothing is passed on for communication on the draft

  Scenario: The themes and goals are checked against the vision and mission
    Given a vision and mission stand
    And themes and goals have been drafted
    When the draft is checked against the vision and mission
    Then where it aligns and where it does not is reported to the drafting of the themes and goals
    And the choice of themes and goals remains the Management Team's

  Scenario: The vision and mission are communicated by Brand & corporate communications
    Given a vision and mission stand
    When they are to be communicated inside or outside the company
    Then they pass to Brand & corporate communications for wording and communication
    And nothing is communicated outside the company by vision and mission stewardship itself

  Scenario: The vision and mission are decided with the themes and goals
    Given a revised vision and mission have been drafted
    When the Management Team decides the corporate themes and goals by consensus
    Then the vision and mission are decided in the same decision
    And they stand without the board's approval
