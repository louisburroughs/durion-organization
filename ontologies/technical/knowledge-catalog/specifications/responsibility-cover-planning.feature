# id: tech:catalog/specification/responsibility-cover-planning
# status: accepted
# version: 1.0.0
# steward: tech:role/tmlu-steward
# capability: tech:capability/responsibility-cover-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Responsibilities & TMLUs; Decisions from review,
#          key-person dependency and long absence), ontologies/technical/domain-models/journey-map.md
#          (member-hiring stage 1; single-holder-cover-review; long-absence-cover),
#          ontologies/technical/knowledge-graph/graph.yaml (mode reason and relations of the capability),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 7),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-024); BOARD-ANSWERS.md (R-32)
# rules: none in a catalog; the decisions are cited in capabilities/responsibility-cover-planning.md
# Not covered, because undecided: whether an unsettled refusal to cover is by itself a cover gap; what counts
# as a long absence; how notice of a leave reaches the team; where the view of tool and sandbox access
# comes from; what makes a cover gap one that needs a new member; the knowledge handover when a member leaves.
# See Open questions in capabilities/responsibility-cover-planning.md.
Feature: Responsibility cover planning
  Arranging a second member able to cover each responsibility, knowledge or access held by a single member, and reallocating responsibilities and planning cover during a long absence.

  Scenario: A single-holder dependency gets a second member able to cover it
    Given a responsibility of the Technical Team is held by a single member
    And another member is able to cover it
    When that member agrees to take the cover on
    Then the cover arrangement is recorded for that responsibility
    And no role holder's approval is needed besides the members' agreement
    And the responsibility is no longer a single-holder dependency

  Scenario: A disagreement over a proposed cover arrangement goes to the team
    Given a cover arrangement has been proposed for a single-holder dependency
    When a member it concerns disagrees with it
    Then no cover arrangement is recorded
    And the disagreement is referred to the team

  Scenario: No cover arrangement takes effect without the covering member's agreement
    Given a cover arrangement has been proposed for a single-holder dependency
    And the member who would cover has not agreed to take it on
    When the cover arrangement is put forward for approval
    Then no cover arrangement is recorded
    And the responsibility remains a single-holder dependency

  Scenario: A cover gap no present member can cover is passed on as one that needs a new member
    Given a single-holder dependency that no present member is able to cover
    When it is recorded as a cover gap
    Then the cover gap is recorded once and, in the same act, passed to Membership & hiring as a cover gap that needs a new member
    And nobody confirms the cover gap first and no separate approval is needed before it reaches Membership & hiring
    And no vacancy is opened
    And the staffing need, the budget check and the decision to open a vacancy remain to be done

  Scenario: In a long absence the team covers the responsibilities and does not administer the leave
    Given a Technical Team member is, or is expected to be, on long absence
    When the absent member's responsibilities are reallocated and cover is planned
    Then each of the absent member's responsibilities has a cover arrangement or a recorded cover gap
    And the Work coordinator can adjust the team's planned work to the cover
    And the leave itself is administered in the Management Team, not by the Technical Team

  # Fourth open register, tech4-024 (11 December 2026); R-32; Technical context map, row of mgmt3-041.
  Scenario: Emergency access to a critical account is asked for, authorised by the team's consensus
    Given a member who holds a critical account is absent or has left
    And the cover plan needs the account
    When the team's responsibilities role asks Workplace technology & support to use emergency access
    Then the request goes only once the team's consensus, recorded by its Consensus facilitator, authorises it
    And the role that asks does not authorise its own request
    And the request carries no credentials and no reason for the absence
    And the record of the use comes back to the team
