# id: bss:catalog/specification/external-coach-engagement
# status: draft
# steward: TBD
# capability: bss:capability/external-coach-engagement
# Roles named here are candidate roles from the graph; none is agreed. The capability is a proposal.
# Written for bss:journey/capacity-shortfall-response, stage 4.
# No scenario covers who buys the outside coaching and whose budget pays, what confidentiality
# terms bind the provider or what it may be told, whether a shortfall of capacity alone is a need
# that exceeds in-house coaching, whose agreement an outside coach needs, a provider that cannot
# deliver, or when the engagement ends: all are open questions in the capability entry.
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

  Scenario: A person scopes the need and AI only helps with paperwork
    Given a coaching need cannot be met in house
    When the Self-management coach, with the help of AI, prepares the paperwork for the engagement
    Then the need is scoped and the provider's terms are translated by the Self-management coach
    And AI chooses no provider and agrees no terms
