# id: mgmt:catalog/specification/backup-and-recovery-requirements-approval
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/backup-and-recovery-requirements-approval
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Standards row; Decisions from review, business continuity),
#          ontologies/management/domain-models/journey-map.md (Approving a technical standard: trigger and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, candidate mode and roles),
#          mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk,
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1, Shared Operations 2),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
# Decided (Shared Operations 1): this capability is a review step; the decision is taken in Technical standards
# approval, by Management Team consensus with the CTO's agreement, and recorded with its reasons.
# Decided (Shared Operations 2): the check against security policies and obligations comes before the decision;
# there is no consultation of Standards' own.
# Decided (fourth open register, mgmt4-056, row 1): approved requirements reach Enterprise risk on a separate
# row from Standards, for the corporate continuity plan.
# Not covered, because undecided: where approved requirements land in a Product Team.
# See Open questions in capabilities/backup-and-recovery-requirements-approval.md.
Feature: Backup and recovery requirements approval

  Scenario: Proposed backup and recovery requirements are assessed and passed to the decision
    Given the Technical Team has proposed product backup and recovery requirements through Technical standards
    When AI has drafted an assessment of the proposal
    And the assessment records the check against Business Support's security policies and Compliance's obligations
    Then the assessment passes to Technical standards approval for the decision
    And Standards runs no consultation of its own

  Scenario: Approved backup and recovery requirements pass to publication
    Given proposed backup and recovery requirements have been assessed
    When the Management Team approves them by consensus with the CTO's agreement in Technical standards approval
    Then they are approved backup and recovery requirements
    And they pass to Standards publication and versioning, to bind every Product Team

  Scenario: An assessment drafted by AI approves nothing
    Given AI has drafted an assessment of proposed backup and recovery requirements
    When the Management Team has not decided in Technical standards approval
    Then the requirements are neither approved nor returned
    And no Product Team is bound by them

  Scenario: Approving product requirements leaves the corporate continuity plan to Enterprise risk
    Given backup and recovery requirements for products have been approved
    When the corporation's own continuity plan is prepared or revised
    Then the plan is kept in Enterprise risk
    And approving the product requirements has not set or changed the plan

  Scenario: Approved requirements reach Enterprise risk for the corporate continuity plan
    Given backup and recovery requirements have been approved and published
    When Enterprise risk checks the corporate continuity plan against them
    Then the approved requirements reach Enterprise risk from Standards on their own row
    And they are not carried on the row for the risk of an accepted exception or an open shortfall
