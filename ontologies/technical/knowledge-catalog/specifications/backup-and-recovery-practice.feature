# id: tech:catalog/specification/backup-and-recovery-practice
# status: accepted
# version: 1.0.0
# steward: tech:role/reliability-practice-engineer
# capability: tech:capability/backup-and-recovery-practice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD &
#          reliability" and "Production operations"; Decisions from review "Who sets the backup and recovery
#          requirements every product must meet?" and "How far do legal holds and the retention schedule reach?"),
#          ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"),
#          ontologies/product-team/domain-models/journey-map.md (Assuring backup and recovery, stages 2 to 4),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason; candidate roles),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: whether a practice may be offered before any requirements are approved; the
# Standards steward's part at stage 4; whether a recovery must be demonstrated before acceptance; rehearsals
# against production. See Open questions in capabilities/backup-and-recovery-practice.md. The routes in are settled
# (third open register, tech3-010; fourth open register, tech4-058) and change no scenario's outcome.
Feature: Backup and recovery practice

  @proposed
  Scenario: A backup and recovery practice is offered only once the Reliability practice engineer has accepted it
    Given Standards has approved backup and recovery requirements
    And a practice and tooling for meeting them have been drafted with the help of AI
    When the Reliability practice engineer accepts the practice
    Then the practice and its tooling are offered to every Product Team as a way to meet the approved requirements
    And they reach the team's SRE on the row "reliability and observability practices & tooling"
    And DevOps reads them through SRE and the row "pipeline tooling, CI checks"
    And the approved requirements themselves reach the team by the standards path, not on that row

  # Open register tech-042: this capability drafts; the requirements-proposal capability only submits; Standards approves.
  Scenario: The backup and recovery requirements are drafted here, reviewed by Business Support and approved in Standards
    Given backup and recovery requirements are to be proposed
    When the Reliability practice engineer drafts them in Reliability & observability practices
    Then the draft goes to Technical standards, where Backup and recovery requirements proposal only submits it
    And Records management & retention and Security policy & risk review the draft before it goes to Standards
    And this capability approves no requirement

  @proposed
  Scenario: A drafted practice that is not accepted, or is declined, is offered to no team
    Given a backup and recovery practice has been drafted
    When the Reliability practice engineer has not accepted it, or declines it
    Then the practice is offered to no Product Team
    And the practices already offered are unchanged

  Scenario: A Product Team backs up, restores and rehearses its own product
    Given a backup and recovery practice and its tooling are offered
    When a Product Team takes them up
    Then the team's Delivery engineer runs the product's backups and restores and its Site reliability engineer rehearses its recovery
    And the Technical Team backs up, restores and rehearses no product and demonstrates recovery only in its own tools-development sandboxes

  Scenario: An offered practice binds no team and adds nothing to the approved requirements
    Given a backup and recovery practice is offered
    When a Product Team meets the approved backup and recovery requirements without it
    Then the team is not required to use the practice
    And only the requirements approved in the Management Team's Standards subdomain bind the team

  Scenario: A practice leaves retention and legal holds to Records management & retention
    Given a backup and recovery practice is offered
    When a Product Team keeps or disposes of its backups
    Then how long backups are kept and which a legal hold covers follow the rules Records management & retention sets
    And the practice sets no retention period and overrides no legal hold
