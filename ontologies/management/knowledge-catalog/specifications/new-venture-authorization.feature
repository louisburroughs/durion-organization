# id: mgmt:catalog/specification/new-venture-authorization
# status: draft
# steward: TBD
# capability: mgmt:capability/new-venture-authorization
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from
#          review, "How do the executives fit a Management Team that decides by consensus?"),
#          ontologies/management/domain-models/context-map.md (section 3, Product Teams and Product
#          portfolio management), ontologies/product-team/domain-models/domain-map.md (New product &
#          ontology proposals), mgmt:rag/organizational-operating-model ("Product evolution and succession"),
#          mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
# The scenarios rest on reading the venture decision as the Management Team's own consensus decision
# (entry, open question 1) and on the candidate journey's outcome ("authorized ... or declined with reasons").
# Not covered, because undecided: what a proposal is judged on; whether an approved investment case or a
# funding envelope is a condition; proposals from the Technical or Management Team; conditions, partial
# authorization or return for rework; a member's personal stake; a decline that is contested.
# See Open questions in capabilities/new-venture-authorization.md.
Feature: New venture authorization

  Scenario: A proposal is authorized as a venture
    Given a Product Team has submitted a proposal for a new product or ontology
    When the Management Team decides by consensus to authorize it
    Then the proposal is recorded as an authorized venture
    And the decision is returned to the proposing team

  Scenario: A proposal is declined with reasons
    Given a Product Team has submitted a proposal for a new product or ontology
    When the Management Team decides by consensus not to authorize it
    Then the proposal is recorded as declined, with the reasons
    And the decision and its reasons are returned to the proposing team
    And no venture is established from the proposal

  Scenario: A proposing team does not authorize its own venture
    Given a Product Team has prepared a proposal for a new product or ontology
    When the team agrees among its own members that the proposal should go ahead
    Then the proposal is not an authorized venture
    And it becomes one only by the Management Team's decision

  Scenario: An evaluation does not decide
    Given the proposal and its assumptions have been evaluated
    And the Management Team has not decided
    When the venture decision is asked for
    Then the proposal is neither authorized nor declined
    And nothing is returned to the proposing team as a decision

  Scenario: Without consensus the proposal stays undecided
    Given the Management Team has considered a proposal
    When its members do not reach consensus
    Then the proposal is neither authorized nor declined
    And no vote or tie-breaker settles it
