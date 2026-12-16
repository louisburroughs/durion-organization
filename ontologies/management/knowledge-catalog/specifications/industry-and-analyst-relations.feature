# id: mgmt:catalog/specification/industry-and-analyst-relations
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/industry-and-analyst-relations
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Strategy; Brand & corporate communications),
#          ontologies/management/domain-models/context-map.md (External parties: Industry analysts & associations; design rules),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-communication-release, stage 1),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company,
#        mgmt:catalog/policy/outside-communications-in-the-corporations-name
# Decided in Strategy & Governance 10 (decisions-steward-survey.md): a briefing a person gives needs nothing beyond the gate;
# financial analysts sit in Existing investor relations.
# Not covered, because undecided: who decides to join or leave a trade or industry group; correcting a briefing already given.
# See Open questions in capabilities/industry-and-analyst-relations.md.
Feature: Industry and analyst relations

  Scenario: A briefing that has passed the disclosure gate is given to analysts by a person
    Given something is to be said in Durion's name to industry analysts or an industry group
    And a briefing has been prepared for them
    And the briefing has passed the disclosure gate
    When a role holder gives the briefing
    Then the briefing is given in the corporation's name by a person
    And the briefing given is recorded

  Scenario: A briefing a person gives needs no approval beyond the disclosure gate
    Given a briefing has passed the disclosure gate
    When a role holder gives the briefing
    Then no further approval is needed

  Scenario: Financial analysts are handled in Existing investor relations
    Given a briefing is for financial analysts
    When it is brought to Industry and analyst relations
    Then it is passed to Existing investor relations

  Scenario: A briefing that has not passed the disclosure gate does not leave the company
    Given a briefing has been prepared for industry analysts or an industry group
    And the briefing has not passed the disclosure gate
    When the briefing is asked to be given
    Then nothing of it reaches the analysts or the industry group

  Scenario: Internal plans and the portfolio model are not exposed to analysts
    Given a prepared briefing would expose an internal plan or the portfolio model directly
    When the briefing is brought to be given
    Then it is held back
    And neither the internal plan nor the portfolio model reaches the analysts or the industry group

  Scenario: What analysts and associations tell Durion comes into Strategy as market intelligence
    Given an industry analyst or an association has given Durion its view of the market
    When it is taken in through the relationship
    Then it is recorded in Strategy as market intelligence, in Durion's own terms
    And it informs the strategy without setting it
