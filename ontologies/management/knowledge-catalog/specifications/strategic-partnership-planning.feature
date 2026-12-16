# id: mgmt:catalog/specification/strategic-partnership-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/strategic-partnership-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Strategy; Decisions from review on running a strategic
#          partner and licensing IP, and on trade compliance), ontologies/management/domain-models/context-map.md
#          (strategic partners; disclosure gate), mgmt:journey/strategic-partnership-planning,
#          mgmt:catalog/policy/strategic-partnerships-planned-up-to-agreement,
#          mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company,
#          mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
# Decided in Strategy & Governance 1 and 2 and Talent Development 11 (decisions-steward-survey.md files): the Management
# Team decides by consensus; a partner reaches Strategy through the domain that owns the relationship; nothing is
# shared with a research partner before Management agreement and a research agreement.
# Not covered, because undecided: what follows a
# block in screening; a partner who withdraws.
# See Open questions in capabilities/strategic-partnership-planning.md.
Feature: Strategic partnership planning

  Scenario: A partner that fits the corporate goals is taken forward to screening and negotiation
    Given the corporate themes and goals are set
    And a potential strategic partner has been identified
    And the partner's fit with the corporate goals has been assessed
    And the decision has been taken to pursue the partnership
    When the partnership plan is taken forward
    Then the partner goes on to screening
    And then to negotiation of terms
    And the partnership is not yet agreed

  Scenario: A partner reaches Strategy only through the domain that owns the relationship
    Given an investor or a key account suggests a potential partner
    When the partner is brought to Strategy
    Then an investor's suggestion comes through Existing investor relations
    And a key account's suggestion comes through its Product Team

  Scenario: Nothing is shared with a research partner before agreement
    Given a research partnership is proposed
    When no research agreement is in place or the Management Team has not agreed
    Then nothing is shared with the research partner

  Scenario: An assessment or a draft plan is not an agreed partnership
    Given a profile of a potential partner, an assessment of its fit or a draft partnership plan has been prepared
    When the state of the partnership is asked for
    Then it is not given as an agreed partnership
    And the partnership counts as agreed only once it is signed for the corporation

  Scenario: A possible screening match on the partner is decided in Compliance
    Given screening has found a possible match on the potential partner
    When partnership planning goes on
    Then the decision on the match is left to the Trade compliance officer
    And no decision on the match is recorded in partnership planning

  Scenario: What is given to a potential partner passes the disclosure gate
    Given information about Durion is to be given to a potential partner
    When it has not passed the disclosure gate
    Then it does not leave the company
    And internal plans and the portfolio model are never given to the partner directly

  Scenario: Running a partnership once agreed is not taken on
    Given a partnership has been agreed and signed for the corporation
    When running the partnership, or licensing Durion's intellectual property to the partner, is put to partnership planning
    Then it is not taken on, because it is out of scope for now
