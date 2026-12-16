# id: mgmt:catalog/specification/strategic-theme-setting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/strategic-theme-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Strategy; Governance; Consensus decisions & escalation),
#          ontologies/management/domain-models/context-map.md (Governance to Strategy; Strategy to Product
#          portfolio management; Strategy to Capital planning; Product Teams and Strategy),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1 and 2)
# Not covered, because undecided: what happens when the Management Team does not reach consensus on them;
# a theme changed or withdrawn while plans rest on it; whether a theme binds a Product Team.
# See Open questions in capabilities/strategic-theme-setting.md.
Feature: Strategic theme setting

  Scenario: The corporate themes and goals are set and reach the portfolio, capital and the Product Teams
    Given the Management Team has agreed the corporate themes and goals by consensus
    When the themes and goals are set
    Then the strategic themes and goals have passed to Product portfolio management
    And the strategic priorities have passed to Capital planning
    And the strategic themes have gone out to the Product Teams

  Scenario: A draft is not the corporate themes and goals
    Given analysis, options or a draft of themes and goals has been prepared
    And the Management Team has not agreed them
    When the themes and goals are asked for
    Then the draft is not given as the corporate themes and goals
    And nothing is passed to Product portfolio management, Capital planning or the Product Teams on the draft

  Scenario: The themes and goals are set within the authority granted in Governance
    Given the decision rights within which strategy is set have been granted in Governance
    When the Management Team agrees the corporate themes and goals
    Then the themes and goals rest on those decision rights

  Scenario: The themes and goals are informed by investors, partners, key accounts and the market
    Given investor feedback, strategic partners' joint plans, key accounts' input and market intelligence are at hand
    When themes and goals are drafted
    Then the draft is informed by that evidence
    And the choice of themes and goals remains the Management Team's

  Scenario: Inputs reach theme setting only through the owning domain
    Given an investor has expectations of Durion's strategy
    And a key account has said something that bears on strategy
    When the input is taken into theme setting
    Then the investor's expectations come through Existing investor relations
    And the key account's input comes through its Product Team
    And the investor's expectations bind the strategy only through an agreement, a board seat or a vote

  Scenario: The board oversees the themes and goals and does not approve them
    Given the Management Team has agreed the corporate themes and goals by consensus
    When the themes and goals are set
    Then they are set without the board's approval
    And the board receives them for oversight
