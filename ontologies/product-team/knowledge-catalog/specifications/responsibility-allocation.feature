# id: pt:catalog/specification/responsibility-allocation
# status: accepted
# version: 1.0.0
# steward: pt:role/tmlu-steward
# capability: pt:capability/responsibility-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md ("What the team decides, and what is reserved": "Allocate responsibilities";
#          Management domain, "Responsibilities & TMLUs"); ontologies/product-team/domain-models/context-map.md
#          (links "commitments & gaps" and "who does what")
# Not specified because undecided: how an allocation is agreed, what makes a gap a membership need, where the allocation is recorded.
Feature: Responsibility allocation
  Allocating the team's responsibilities among its members and surfacing gaps,
  overlaps and responsibilities held by one member only.

  Background:
    Given a Product Team that allocates its own responsibilities

  Scenario: Every responsibility is held by a member who agreed to take it
    Given the team's responsibilities have been set out
    When the members agree who takes each responsibility
    Then each responsibility is held by a member
    And who does what is available for planning the team's work

  Scenario: A gap in membership is brought to the team's decision
    Given a responsibility that no present member takes
    When the TMLU steward surfaces the gap
    Then the gap is brought to the team for a collective decision
    And the allocation does not settle how the gap is filled
    And a membership need stated from the gap is approved by the Membership coordinator, not by a consensus decision of its own

  Scenario: A responsibility held by one member only is surfaced
    Given a responsibility held by one member only
    When the responsibilities are reviewed
    Then the single-holder responsibility is surfaced for key dependency tracking

  Scenario: An overlap is surfaced to the team
    Given two members hold the same responsibility
    When the responsibilities are reviewed
    Then the overlap is surfaced to the team
