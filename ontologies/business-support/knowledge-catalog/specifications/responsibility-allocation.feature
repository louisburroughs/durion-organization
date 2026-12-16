# id: bss:catalog/specification/responsibility-allocation
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-tmlu-record-keeper
# capability: bss:capability/responsibility-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Responsibilities & TMLUs),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stages 4 to 6, stages 3 to 5 before open register 2, bss2-001),
#          ontologies/business-support/knowledge-graph/graph.yaml (mode, mode reason and roles of the capability),
#          bss:catalog/contract/new-member-onboarding (guarantees 1 and 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5, Coaching & Advice 5)
# rules: bss:catalog/policy/access-follows-access-policy; see capabilities/responsibility-allocation.md
# Decided 7 December 2026 (steward survey, Team Management 5): a new or transferred member's first responsibilities
# are allocated by the team's consensus, before the first TMLU is negotiated.
# Decided 7 December 2026 (steward survey, Coaching & Advice 5): in every journey, a rebuilt team included, the
# team's needs are identified before responsibilities are allocated.
# Settled, no scenario yet (steward survey, Team Management 4 and 9; open register 2, CONFIRMATIONS point 16): every
# allocation needs the team's consensus; a responsibility no present member takes goes to the team's consensus
# between a staffing need and outside help, after its own budget check (contract guarantees 8 and 9).
# Decided 11 December 2026 (The Board, open register 4, R-06 A; FINAL-SET.md pt4-039): the Business Support TMLU
# record keeper asks for break-glass access; the team's consensus authorises (contract guarantee 10).
# Not covered, because undecided: what happens when the member and the rest of the team do not agree on first
# responsibilities; where the list of the team's responsibilities comes from; the return of responsibilities after a
# long absence.
Feature: Responsibility allocation

  @proposed
  Scenario: A new member's first responsibilities are allocated by the team's consensus
    Given a new member of the Business Support Team has been passed on from onboarding for first responsibilities
    When the new member agrees to carry them and the team agrees the allocation by consensus
    Then the allocation is held in the team's own records
    And the negotiation of the member's first TMLU can rely on it
    And the Business Support work coordinator can match the team's planned work to it

  # Steward survey, Team Management 5 (7 December 2026).
  Scenario: First responsibilities come before the first TMLU, for a transferred member too
    Given a member has arrived in the Business Support Team by transfer from the Technical Team
    When the member's first TMLU is to be negotiated
    Then the member's first responsibilities are first allocated by the team's consensus
    And the first TMLU is negotiated only after that allocation

  # Steward survey, Coaching & Advice 5 (7 December 2026).
  Scenario: The team's needs are identified before responsibilities are allocated
    Given the Business Support Team has asked TMLU facilitation to support identifying its needs
    When responsibilities are to be allocated, for a new, transferred or rebuilt team's members
    Then the team's needs are identified first
    And the allocation follows them

  Scenario: First responsibilities are not allocated without the team's consensus
    Given a new member has agreed to carry some of the team's responsibilities
    And the Business Support Team has not agreed the allocation by consensus
    When the allocation is to be recorded
    Then no allocation of first responsibilities is recorded
    And the negotiation of the first TMLU does not start

  @proposed
  Scenario: Nothing is allocated to a member who has not agreed to carry it
    Given a responsibility of the Business Support Team is proposed for a member
    And the member has not agreed to carry it
    When the allocation is to be recorded
    Then no allocation is recorded for that responsibility
    And the responsibility is shown as not allocated

  @proposed
  Scenario: No AI agent decides an allocation
    Given the current spread of the team's responsibilities and its gaps have been shown
    When an AI agent is to decide or record which member carries a responsibility
    Then nothing is decided or recorded
    And the members agree the allocation themselves

  Scenario: An allocation negotiates no TMLU and grants no access
    Given a member has agreed to carry a responsibility
    When the allocation is recorded
    Then no TMLU commitment is negotiated or recorded by the allocation
    And no access to a company system is granted by the allocation

  # The Board, R-06, option A (fourth open register, 11 December 2026); R-32; C-17; pt4-039; mgmt4-018.
  Scenario: Break-glass access is asked for by the record keeper and authorised by the team
    Given a member who holds a critical account registered for emergency access is absent or has left
    And the team's cover plan needs the account
    When the holder of the Business Support TMLU record keeper's role asks Workplace technology & support to use emergency access
    Then the use waits until the team's consensus is recorded by the Business Support consensus steward
    And the record keeper does not authorise their own request
    And the request carries no credentials and reallocates no responsibility
