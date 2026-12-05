# id: bss:catalog/specification/responsibility-allocation
# status: draft
# steward: TBD
# capability: bss:capability/responsibility-allocation
# sources: ontologies/business-support/domain-models/domain-map.md (Responsibilities & TMLUs),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stages 3 to 5),
#          ontologies/business-support/knowledge-graph/graph.yaml (mode, mode reason and roles of the capability),
#          bss:catalog/contract/new-member-onboarding (guarantees 1 and 2)
# rules: none in a catalog; see capabilities/responsibility-allocation.md
# Not covered, because undecided: whether an allocation needs the team's consensus; what happens when the
# member and the rest of the team do not agree, or no member takes a responsibility; where the list of the
# team's responsibilities comes from; the return of responsibilities after a long absence.
Feature: Responsibility allocation

  Scenario: A new member's first responsibilities are allocated by agreement
    Given a new member of the Business Support Team has been passed on from onboarding for first responsibilities
    When the new member agrees with the rest of the team which of the team's responsibilities the member carries
    Then the allocation is held in the team's own records
    And the negotiation of the member's first TMLU can rely on it
    And the Business Support work coordinator can match the team's planned work to it

  Scenario: Nothing is allocated to a member who has not agreed to carry it
    Given a responsibility of the Business Support Team is proposed for a member
    And the member has not agreed to carry it
    When the allocation is to be recorded
    Then no allocation is recorded for that responsibility
    And the responsibility is shown as not allocated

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
