# id: mgmt:catalog/specification/vision-and-mission-stewardship
# status: draft
# steward: TBD
# capability: mgmt:capability/vision-and-mission-stewardship
# sources: ontologies/management/knowledge-graph/graph.yaml (candidate capability and its edges; basis: proposal),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-strategy-cycle, stage 4),
#          ontologies/management/domain-models/domain-map.md (Strategy; Brand & corporate communications)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name
# Not covered, because undecided: who decides the vision and mission; whether the board approves or only
# oversees them; what follows when the themes and goals do not align; whether they bind a team; a change
# while themes, goals or communications rest on them.
# Every scenario rests on a candidate capability that no domain map names; the second also on its
# candidate mode (AI-assisted).
# See Open questions in capabilities/vision-and-mission-stewardship.md.
Feature: Vision and mission stewardship

  Scenario: The vision and mission are reviewed when the strategy is renewed
    Given the corporate strategy is due for renewal
    When the vision and mission are reviewed
    Then the vision and mission are either kept as they are or put forward for revision
    And the current vision and mission are at hand for the drafting of the themes and goals

  Scenario: A draft is not the vision and mission
    Given a draft of the vision or the mission has been prepared
    And the people accountable for it have not decided it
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
