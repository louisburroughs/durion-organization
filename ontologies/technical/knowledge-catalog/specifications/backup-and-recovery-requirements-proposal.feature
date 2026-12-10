# id: tech:catalog/specification/backup-and-recovery-requirements-proposal
# status: draft
# steward: TBD
# capability: tech:capability/backup-and-recovery-requirements-proposal
# sources: ontologies/technical/domain-models/domain-map.md (Decisions from review, "Who sets the backup and recovery
#          requirements every product must meet?", "Who approves technical standards?"),
#          ontologies/management/domain-models/domain-map.md ("Who owns business continuity?"),
#          ontologies/technical/domain-models/context-map.md (row "AI agent and backup-and-recovery requirements
#          proposed for approval"), ontologies/technical/knowledge-graph/graph.yaml (description, mode reason),
#          mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-042)
# Not covered, because undecided: what a testable form requires; how the
# corporate continuity plan reaches the draft; what the requirements hold. See Open questions in
# capabilities/backup-and-recovery-requirements-proposal.md. Not covered, because it sits elsewhere: hearing
# the teams the requirements would bind, in Standards proposal drafting (Q-004, 10 December 2026; tech2-034).
Feature: Backup and recovery requirements proposal

  Scenario: Approved backup and recovery requirements are submitted to Standards
    Given backup and recovery requirements for every product have been drafted with AI help
    When the Standards proposer approves them as the Technical Team's proposal
    Then the proposed backup and recovery requirements are submitted to Standards by Technical standards
    And the Standards steward has them for a decision in Standards' one approval capability

  Scenario: Backup and recovery requirements reach Standards only through Technical standards
    Given Reliability & observability practices has drafted backup and recovery requirements
    And Records management & retention and Security policy & risk have reviewed the draft
    When they are to reach Standards
    Then they are submitted by Technical standards, which only submits them
    And they are not submitted to Standards by any other route

  Scenario: Requirements the Standards proposer has not approved are not submitted
    Given backup and recovery requirements have been drafted with AI help
    When the Standards proposer has not approved them
    Then nothing is submitted to Standards

  Scenario: Declined requirements are not submitted
    Given drafted backup and recovery requirements are awaiting the Standards proposer
    When the Standards proposer declines them
    Then nothing is submitted to Standards
    And the approved backup and recovery requirements in force are unchanged

  Scenario: Proposed requirements bind no team and run no product's backups
    Given proposed backup and recovery requirements have been submitted to Standards
    When Standards has not approved them
    Then they bind no team and stay advice
    And each Product Team still runs its own product's backups and recovery

  Scenario: The proposal does not set the corporate continuity plan
    Given backup and recovery requirements for products are being proposed
    When they are submitted to Standards
    Then nothing in the corporate continuity plan is set or changed
