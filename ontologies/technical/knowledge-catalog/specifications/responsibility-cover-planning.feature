# id: tech:catalog/specification/responsibility-cover-planning
# status: draft
# steward: TBD
# capability: tech:capability/responsibility-cover-planning
# sources: ontologies/technical/domain-models/domain-map.md (Responsibilities & TMLUs; Decisions from review,
#          key-person dependency and long absence), ontologies/technical/domain-models/journey-map.md
#          (member-hiring stage 1; single-holder-cover-review; long-absence-cover),
#          ontologies/technical/knowledge-graph/graph.yaml (mode reason and relations of the capability),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026)
# rules: none in a catalog; the decisions are cited in capabilities/responsibility-cover-planning.md
# Not covered, because undecided: a member who does not agree to cover when nobody else can; what counts
# as a long absence; how notice of a leave reaches the team; where the view of tool and sandbox access
# comes from; what makes a cover gap one that needs a new member; the knowledge handover when a member leaves.
# See Open questions in capabilities/responsibility-cover-planning.md.
Feature: Responsibility cover planning

  Scenario: A single-holder dependency gets a second member able to cover it
    Given a responsibility of the Technical Team is held by a single member
    And another member is able to cover it and agrees to take the cover on
    When the TMLU steward approves the proposed cover arrangement
    Then the cover arrangement is recorded for that responsibility
    And the responsibility is no longer a single-holder dependency

  Scenario: No cover arrangement takes effect without the covering member's agreement
    Given a cover arrangement has been proposed for a single-holder dependency
    And the member who would cover has not agreed to take it on
    When the cover arrangement is put forward for approval
    Then no cover arrangement is recorded
    And the responsibility remains a single-holder dependency

  Scenario: A cover gap no present member can cover is passed on as one that needs a new member
    Given a single-holder dependency that no present member is able to cover
    When the TMLU steward approves recording it as a cover gap
    Then the cover gap is passed to the Membership coordinator as a cover gap that needs a new member
    And no vacancy is opened
    And the staffing need, the budget check and the decision to open a vacancy remain to be done

  Scenario: In a long absence the team covers the responsibilities and does not administer the leave
    Given a Technical Team member is, or is expected to be, on long absence
    When the absent member's responsibilities are reallocated and cover is planned
    Then each of the absent member's responsibilities has a cover arrangement or a recorded cover gap
    And the Work coordinator can adjust the team's planned work to the cover
    And the leave itself is administered in the Management Team, not by the Technical Team
