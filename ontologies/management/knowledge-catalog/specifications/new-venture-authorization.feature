# id: mgmt:catalog/specification/new-venture-authorization
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/new-venture-authorization
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from
#          review, "How do the executives fit a Management Team that decides by consensus?"),
#          ontologies/management/domain-models/context-map.md (section 3, Product Teams and Product
#          portfolio management), ontologies/product-team/domain-models/domain-map.md (New product &
#          ontology proposals), mgmt:rag/organizational-operating-model ("Product evolution and succession"),
#          mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
# Decided in Strategy & Governance 1 and 12 (decisions-steward-survey.md): the venture decision is the Management Team's
# consensus; an approved case is required; the authorization lapses without a funding envelope; a proposal from any
# team carries all three parts.
# Not covered, because undecided: what a proposal is judged on; conditions, partial
# authorization or return for rework; a decline that is contested.
# See Open questions in capabilities/new-venture-authorization.md.
Feature: New venture authorization

  Scenario: A proposal is authorized as a venture
    Given a Product Team has submitted a proposal for a new product or ontology
    When the Management Team decides by consensus to authorize it
    Then the proposal is recorded as an authorized venture
    And the decision is returned to the proposing team

  Scenario: A venture is authorized only on an approved investment case
    Given a proposal for a new product or ontology is before the Management Team
    When the proposal has no approved investment case
    Then it is not authorized

  Scenario: A funding envelope requires the authorization, and the authorization lapses without one
    Given a proposal has been authorized as a venture
    When no funding envelope follows
    Then the authorization lapses
    And no funding envelope is set for a proposal that is not authorized

  Scenario: A proposal from any team carries all three parts
    Given a team proposes a new product, including a proposed ontology
    When the proposal is submitted
    Then it carries all three parts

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
    And no vote settles it
    And the matter follows the Management Team's own-deadlock route: Business Support's coaching, then the CEO or the CTO, whose answer binds on strategy and product direction or on technical matters (The Board, round 5c, 15 December 2026)
