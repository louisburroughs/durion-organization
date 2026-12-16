# id: tech:catalog/specification/responsibility-allocation
# status: accepted
# version: 1.0.0
# steward: tech:role/tmlu-steward
# capability: tech:capability/responsibility-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs),
#          ontologies/technical/knowledge-graph/graph.yaml (mode reason, relation to Project management and
#          role edges of the capability), ontologies/technical/domain-models/journey-map.md
#          (new-hire-onboarding-and-assessment stage 7; first-tmlu-agreement stages 1 and 2),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1; Talent Development 7,
#          9 and other 12), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5)
# rules: none in the Technical Team's catalog; consensus follows mgmt:catalog/capability/common-consensus-decision-making
# Not specified because undecided: which capability sets the responsibilities out; where the allocation is recorded.
# See Open questions in capabilities/responsibility-allocation.md.
Feature: Responsibility allocation
  Allocating the Technical Team's responsibilities among its members.

  Background:
    Given the Technical Team's responsibilities have been set out

  Scenario: A new member's first responsibilities are allocated by agreement
    Given a person has joined the Technical Team as a member
    When the member and the affected colleagues agree which responsibilities the member takes
    Then each of those responsibilities is held by the member
    And the allocated commitments are available to the Work coordinator for planning the team's work

  Scenario: An agreed allocation needs no whole-team consensus
    Given a responsibility has been proposed for a member
    When the member and the affected colleagues agree to the allocation
    Then the responsibility is held by the member
    And no consensus decision of the whole team is needed

  Scenario: No responsibility is allocated to a member who has not agreed to take it
    Given a responsibility has been proposed for a member
    And the member has not agreed to take it
    When the allocation is recorded
    Then that responsibility is not held by the member
    And the responsibilities already allocated stand

  Scenario: A disagreement over who takes a responsibility goes to the team's consensus decision
    Given the members do not agree who takes a responsibility
    When the allocation is taken up
    Then the matter is brought to the team's consensus decision, facilitated by the Consensus facilitator
    And the responsibility is not allocated until the team has decided

  Scenario: What an AI agent shows is not an allocation
    Given an AI agent has shown the members' load, skills and the gaps in the allocation
    When no member has agreed to take a responsibility
    Then nothing is allocated on what the AI agent has shown

  Scenario: The team's needs are identified before responsibilities are allocated
    Given the team identifies its needs with Business Support's TMLU facilitation
    When responsibilities are to be allocated
    Then the needs are identified first
    And the allocation follows them

  Scenario: Allocation comes before the TMLU is negotiated
    Given a new member's first responsibilities have been agreed
    When the member's first commitments are taken up
    Then they are negotiated with the member and the affected colleagues in TMLU negotiation
    And the development plan is weighed there, not in the allocation

  Scenario: Nothing is allocated to a placed person the team has not admitted
    Given the role holder has decided a person's placement in the Technical Team
    And the Technical Team has not admitted the person by consensus
    When a responsibility is to be allocated to the person
    Then nothing is allocated to the person
