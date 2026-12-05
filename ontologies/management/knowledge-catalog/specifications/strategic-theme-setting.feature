# id: mgmt:catalog/specification/strategic-theme-setting
# status: draft
# steward: TBD
# capability: mgmt:capability/strategic-theme-setting
# sources: ontologies/management/domain-models/domain-map.md (Strategy; Governance; Consensus decisions & escalation),
#          ontologies/management/domain-models/context-map.md (Governance to Strategy; Strategy to Product
#          portfolio management; Strategy to Capital planning; Product Teams and Strategy)
# Not covered, because undecided: whether the board approves the themes and goals or only oversees them;
# whether the decision belongs to the CEO or the CTO instead of the team's consensus; what happens when the
# Management Team does not reach consensus on them; a theme changed or withdrawn while plans rest on it;
# whether a theme binds a Product Team.
# The second scenario rests on the capability's candidate mode (AI-assisted).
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

  Scenario: The themes and goals are set within the authority Governance grants
    Given Governance has granted the decision rights within which strategy is set
    When the Management Team agrees the corporate themes and goals
    Then the themes and goals rest on those decision rights

  Scenario: The themes and goals are informed by investors, partners, key accounts and the market
    Given investor feedback, strategic partners' joint plans, key accounts' input and market intelligence are at hand
    When themes and goals are drafted
    Then the draft is informed by that evidence
    And the choice of themes and goals remains the Management Team's
