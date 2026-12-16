# id: mgmt:catalog/specification/progress-tracking
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-work-coordinator
# capability: mgmt:capability/progress-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Team Management: "Project management");
#          ontologies/management/domain-models/journey-map.md ("Resolving a deadlock in the Management Team", stage 6
#          and outcome; "Planning and tracking the Management Team's own work", stages 4 and 5);
#          ontologies/management/knowledge-graph/graph.yaml (the capability, its mode and mode reason)
# Not specified because undecided: where status is gathered from; what counts as slipping and whether tracking
#          passes it on; who may see a member's progress; whether the CEO or the CTO who decided a deadlock is told
#          the outcome was carried out. See Open questions in capabilities/progress-tracking.md.
Feature: Progress tracking
  Tracking progress of the Management Team's own work against its plan.

  Background:
    Given the Management Team has a current, approved work plan

  @proposed
  Scenario: Progress of the work that carries an outcome out is visible without action per item
    Given the plan holds the work that carries out the recorded outcome of a deadlock
    When the status of that work is gathered
    Then the progress of the work against the plan is recorded
    And the members and the Management Team work coordinator can see whether the outcome has been carried out
    And no one has had to act on each work item for it

  @proposed
  Scenario: The tracked result is reviewed after it is recorded
    Given the progress of the team's work has been recorded
    When the members review the result
    Then the recorded progress was visible before the review
    And the review does not hold the progress back

  Scenario: Tracking replans nothing
    Given the progress shows that planned work has slipped
    When the team's work is to be replanned
    Then tracking changes neither the plan nor any decision of the team
    And replanning is done in Team work planning
