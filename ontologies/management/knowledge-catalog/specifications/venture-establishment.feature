# id: mgmt:catalog/specification/venture-establishment
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/venture-establishment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Capital planning;
#          Human Resources; Decisions from review, who forms the first members or rebuilds a team),
#          ontologies/management/domain-models/context-map.md (Product portfolio management to Talent acquisition;
#          section 2, Strategy & Governance to Human Resources),
#          ontologies/management/domain-models/journey-map.md (Authorizing and establishing a new venture),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and its edges),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-08)
# rules: mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio, pt:catalog/policy/team-selects-its-own-members
# Decided in Strategy & Governance 12 (decisions-steward-survey.md): selection in the team's place by named hand-over
# until the team can reach consensus; the proposing team's members join by transfer.
# Not covered, because undecided: what a mandate holds; how many members
# are "first members"; the context-map row that carries a person chosen; whether a venture can be stood up before its envelope is set (an authorization lapses without one, Strategy & Governance 12); what happens when no suitable
# person is available or a person chosen declines; whether the published conditions of employment apply to a
# first member. See Open questions in capabilities/venture-establishment.md.
# The second scenario follows the graph edge "taken over once the first members are formed" (candidate).
Feature: Venture establishment

  Scenario: An authorized venture is stood up as a product with its mandate and funding envelope
    Given a new venture has been authorized in Product portfolio management
    And the venture's funding envelope has been set in Product portfolio management, within the portfolio envelope set in Capital planning
    When the venture is established
    Then the venture stands as a product of the portfolio
    And the venture has its mandate and its funding envelope

  Scenario: The first members are formed, and the team then selects and hires for itself
    Given an established venture whose Product Team has no members
    When the Portfolio steward forms the first members of the team
    Then the Product Team has its first members
    And a first member who is not yet an employee of Durion is taken on in Talent acquisition
    And the team's further selection and hiring is the team's own

  Scenario: Members are selected in the forming team's place by a named hand-over until the team can reach consensus
    Given an established venture whose Product Team cannot yet reach consensus
    When a first member is chosen in Product portfolio management
    Then the chosen person is handed over by name to Talent acquisition
    And the proposing team's members join by transfer

  Scenario: Team capacity needs name roles, skills and timing, never a person
    Given an established venture needs capacity
    When its team capacity needs are passed to Talent acquisition
    Then they state roles, skills and timing
    And they name no person

  Scenario: The venture is followed until its team runs itself
    Given an established venture whose Product Team has its first members
    When the team runs itself
    Then the establishment of the venture ends
    And no member is formed for the team in Product portfolio management

  Scenario: A proposal that has not been authorized is not established
    Given a proposal for a new product that has not been authorized as a venture
    When its establishment is asked for
    Then no venture is stood up
    And no first member is formed
