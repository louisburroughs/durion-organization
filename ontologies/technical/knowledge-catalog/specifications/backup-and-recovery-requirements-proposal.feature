# id: tech:catalog/specification/backup-and-recovery-requirements-proposal
# status: accepted
# version: 1.0.0
# steward: tech:role/standards-proposer
# capability: tech:capability/backup-and-recovery-requirements-proposal
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Decisions from review, "Who sets the backup and recovery
#          requirements every product must meet?", "Who approves technical standards?"),
#          ontologies/management/domain-models/domain-map.md ("Who owns business continuity?"),
#          ontologies/technical/domain-models/context-map.md (row "AI agent and backup-and-recovery requirements
#          proposed for approval"), ontologies/technical/knowledge-graph/graph.yaml (description, mode reason),
#          mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-042),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-030)
# rules: mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk, bss:catalog/policy/security-policies-published-once-for-every-team
# Not covered, because undecided: what a testable form requires; how the
# corporate continuity plan reaches the draft; what the requirements hold. See Open questions in
# capabilities/backup-and-recovery-requirements-proposal.md. Not covered, because it sits elsewhere: hearing
# the teams the requirements would bind, in Standards proposal drafting (Q-004, 10 December 2026; tech2-034).
Feature: Backup and recovery requirements proposal

  Scenario: Approved backup and recovery requirements are submitted to Standards
    Given backup and recovery requirements for every product have been drafted with AI help
    When the Standards proposer approves them as the Technical Team's proposal
    Then the proposed backup and recovery requirements are submitted to Standards from Technical standards
    And the Standards steward has them for a decision in Standards' one approval capability

  Scenario: Backup and recovery requirements reach Standards only through Technical standards
    Given backup and recovery requirements have been drafted in Reliability & observability practices
    And the draft has been reviewed in Records management & retention and Security policy & risk
    When they are to reach Standards
    Then they are submitted from Technical standards, where they are only submitted
    And they are not submitted to Standards by any other route

  @proposed
  Scenario: Requirements the Standards proposer has not approved are not submitted
    Given backup and recovery requirements have been drafted with AI help
    When the Standards proposer has not approved them
    Then nothing is submitted to Standards

  @proposed
  Scenario: Declined requirements are not submitted
    Given drafted backup and recovery requirements are awaiting the Standards proposer
    When the Standards proposer declines them
    Then nothing is submitted to Standards
    And the approved backup and recovery requirements in force are unchanged

  Scenario: Proposed requirements bind no team and run no product's backups
    Given proposed backup and recovery requirements have been submitted to Standards
    When they have not been approved in Standards
    Then they bind no team and stay advice
    And each Product Team still runs its own product's backups and recovery

  Scenario: The proposal does not set the corporate continuity plan
    Given backup and recovery requirements for products are being proposed
    When they are submitted to Standards
    Then nothing in the corporate continuity plan is set or changed
