# id: bss:catalog/specification/external-coach-engagement
# status: accepted
# version: 1.0.0
# steward: bss:role/self-management-coach
# capability: bss:capability/external-coach-engagement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for bss:journey/capacity-shortfall-response, stage 4.
# The buyer and budget, capacity as well as expertise, who starts the engagement, a provider that
# does not deliver, and what goes to and comes back from the provider follow the steward survey,
# Service Management 1 to 3. No scenario covers the confidentiality terms written into the
# provider's contract, whose agreement an outside coach needs, or when the engagement ends: all
# are open questions in the capability entry.
Feature: External coach engagement
  An outside coaching provider is brought in when a coaching need exceeds in-house coaching,
  and the provider's terms are translated at the edge.

  Scenario: A need that exceeds in-house coaching is scoped by a Durion role holder and handed to an outside coaching provider
    Given a coaching need cannot be met in house
    And an outside coaching provider is under contract
    When the Self-management coach scopes the need and hands it to the provider
    Then an outside coach works on the need
    And the provider's terms are translated at the edge and do not become Business Support's own terms

  Scenario: Engaging an outside coach signs no contract
    Given a coaching need cannot be met in house
    When the Self-management coach engages an outside coaching provider
    Then the contract with the provider is signed under delegated authority within the limits, or by the Management Team above them
    And the engagement itself signs nothing

  Scenario: An outside mediator is not arranged
    Given a team asks Business Support to bring in an outside mediator
    When the request reaches Team & individual coaching
    Then no outside mediator is arranged
    And the team is told it may buy one itself, like any outside service within its limits

  Scenario: Outside coaching may cover missing capacity, bought by Business Support from its own budget
    Given in-house coaching lacks the capacity, not the expertise, for a coaching need
    And Business Support has bought outside coaching from its own team budget, within its limits
    And the provider's contract has been routed through signature routing
    When the Self-management coach hands the need to the provider
    Then an outside coach works on the need

  Scenario: The Self-management coach starts the engagement and the work coordinator only coordinates
    Given the Business Support Team has chosen outside coaching as its remedy for a shortfall
    When the outside engagement is started
    Then the Self-management coach starts it
    And the Business Support work coordinator only coordinates

  Scenario: A provider that does not deliver returns the matter to the choice of remedy
    Given an outside coaching provider is under contract and the need has been handed over
    When the provider does not deliver the coaching
    Then the matter returns to the Business Support Team's choice of remedy
    And the need is not recorded as met

  Scenario: Only the coaching need the coached person has agreed goes to the outside coach
    Given a coaching need is to be handed to an outside coach
    When the Self-management coach prepares the hand-over
    Then only the coaching need the coached person has agreed is handed over
    And nothing else said in coaching is passed to the provider

  Scenario: Only process history comes back from the outside coach
    Given an outside coach has worked on a handed-over need
    When the provider reports back
    Then only process history is recorded: the sessions held, and whether the coaching finished or not
    And no coaching content is recorded

  @proposed
  Scenario: A person scopes the need and AI only helps with paperwork
    Given a coaching need cannot be met in house
    When the Self-management coach, with the help of AI, prepares the paperwork for the engagement
    Then the need is scoped and the provider's terms are translated by the Self-management coach
    And AI chooses no provider and agrees no terms
