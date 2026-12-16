# id: mgmt:catalog/specification/corporate-continuity-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/continuity-and-emergency-coordinator
# capability: mgmt:capability/corporate-continuity-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Decisions from
#          review, "Who owns business continuity?"), ontologies/management/domain-models/journey-map.md
#          (Exiting or replacing a critical vendor, stages 2 and 4; Keeping the corporate continuity plan ready,
#          stages 1 and 3), ontologies/management/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5 and 7, Shared
#          Operations 5), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
# rules: mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk,
#        pt:catalog/policy/team-manages-its-own-key-person-dependency
# The approval in these scenarios rests on the capability's candidate mode (AI-led and human-approved; the graph:
# "an accountable role must approve what the corporation commits to"). Who approves is a recorded gap.
# Not covered, because undecided: who approves the plan; what the plan must hold and how often it is reviewed;
# whether the plan is made known to the other teams; a vendor that fails before the plan addresses it.
# See Open questions in capabilities/corporate-continuity-planning.md.
Feature: Corporate continuity planning

  @proposed
  Scenario: An approved plan stands as the corporation's continuity plan
    Given inputs on the corporation's critical people, systems, suppliers and cash have been gathered
    When a continuity plan is drafted from them
    And the role holder accountable for the plan approves it
    Then the plan stands as the corporation's continuity plan in Enterprise risk

  @proposed
  Scenario: No draft stands as the plan before it is approved
    Given a continuity plan or a revision of it has been drafted
    And the role holder accountable for the plan has not approved it
    When the corporation's continuity plan is asked for
    Then the draft does not stand as the plan
    And the plan last approved, if any, still stands

  Scenario: The loss of a critical vendor is put to the plan without deciding the exit
    Given the supplier risk of a vendor the corporation or every product depends on has been assessed in Procurement
    When the loss of that vendor is checked against the corporation's continuity plan
    Then the vendor's loss is among the disruptions the plan is checked for
    And the plan does not decide whether the vendor is exited or replaced

  Scenario: A product's own backup and recovery requirements are not set in the corporate plan
    Given a product needs backup and recovery requirements
    When the corporation's continuity plan is prepared or revised
    Then the product's requirements are not set in the corporate plan
    And they follow the standards path, which Standards approves and the Product Team meets

  Scenario: The corporate plan does not take over a team's key-person dependency
    Given each team manages its own key-person dependency
    When the corporation's continuity plan is prepared or revised
    Then no company-wide view of key-person dependency is held in the plan
