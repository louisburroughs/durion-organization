# id: mgmt:catalog/specification/backup-and-recovery-requirements-approval
# status: draft
# steward: TBD
# capability: mgmt:capability/backup-and-recovery-requirements-approval
# sources: ontologies/management/domain-models/domain-map.md (Standards row; Decisions from review, business continuity),
#          ontologies/management/domain-models/journey-map.md (Approving a technical standard: trigger and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, candidate mode and roles),
#          mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
# Not covered, because undecided: how a proposal is reviewed and who is consulted; whether the security and
# obligations check is a step of approval; whether approval is a consensus or a CEO/CTO decision; whether the
# decision is taken here or in Technical standards approval; what follows a return; where approved requirements
# land in a Product Team; how they reach Enterprise risk.
# See Open questions in capabilities/backup-and-recovery-requirements-approval.md.
Feature: Backup and recovery requirements approval

  Scenario: Proposed backup and recovery requirements are approved and pass to publication
    Given the Technical Team has proposed product backup and recovery requirements through Technical standards
    And AI has drafted an assessment of the proposal
    When the Standards steward approves the requirements
    Then they are approved backup and recovery requirements
    And they pass to Standards publication and versioning, to bind every Product Team

  Scenario: A proposal that is not approved is returned with reasons
    Given the Technical Team has proposed product backup and recovery requirements through Technical standards
    When the Standards steward does not approve them
    Then the proposal is returned to the Technical Team with reasons
    And nothing passes to publication

  Scenario: An assessment drafted by AI approves nothing
    Given AI has drafted an assessment of proposed backup and recovery requirements
    When the Standards steward has not decided
    Then the requirements are neither approved nor returned
    And no Product Team is bound by them

  Scenario: Approving product requirements leaves the corporate continuity plan to Enterprise risk
    Given backup and recovery requirements for products have been approved
    When the corporation's own continuity plan is prepared or revised
    Then the plan is kept in Enterprise risk
    And approving the product requirements has not set or changed the plan
