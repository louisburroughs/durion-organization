# id: pt:catalog/specification/customer-data-loss-handling
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/customer-data-loss-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/management/domain-models/journey-map.md; pt:catalog/policy/team-handles-customer-data-loss-without-a-breach; pt:catalog/contract/backup-and-restore-operation; bss:catalog/contract/data-loss-recovery-support; mgmt:catalog/contract/enterprise-risk-register; ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 4); ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-047)
# Roles are from the graphs (accepted, approval round 4a). No time limits or report contents are stated because none is recorded.
# Not specified because undecided: what the report contains (when it is sent is settled: Risk & Compliance 4);
#          whether and how affected customers must be told; who approves a restore when SRE leads recovery.
# Settled: a security cause found during handling moves the case to Incident response with Security operations;
#          a first report already sent stands (third open register pt3-047; contract guarantee 7; last scenario).
Feature: Customer data loss handling
  Handling customer data that is lost or corrupted inside the product without a
  security breach: establishing what was affected, recovering it, and reporting
  the actions taken to the Management Team's Enterprise risk.

  # pt:catalog/policy/team-handles-customer-data-loss-without-a-breach, points 1 and 2; graph mode reason.
  Scenario: What was affected is established by the team with Business Support's help
    Given customer data inside the product has been found lost or corrupted
    And no security breach is involved
    When the team establishes what was affected
    Then Data governance & stewardship in Business Support has been asked to help
    And the Site reliability engineer is accountable for the findings

  # Same policy, point 2.
  Scenario: Privacy & data protection joins when personal data is involved
    Given customer data lost or corrupted without a security breach includes personal data
    When the team handles the loss
    Then Privacy & data protection in Business Support has been asked to join

  # Graph edge to DevOps ("restoration of the data from backup"); pt:catalog/contract/backup-and-restore-operation, guarantees 2 and 3;
  # bss:catalog/contract/data-loss-recovery-support, guarantee 2.
  Scenario: The team recovers the data from backup and Business Support restores nothing
    Given what was affected has been established
    When the data is to be recovered
    Then it is restored from backup in Backup and restore operation once the restore is approved
    And the data is recovered as far as the backups allow
    And Business Support restores nothing itself

  # Same policy, point 3; mgmt:catalog/contract/enterprise-risk-register, guarantees 2, 6 and 7; graph mode reason.
  Scenario: The actions taken are reported to Enterprise risk in the team's own terms
    Given the team has acted on a loss of customer data without a security breach
    When the Site reliability engineer has accepted the report of the actions taken
    Then the report goes to Enterprise risk in the Management Team
    And the team does not have to put it in the enterprise risk taxonomy
    And recording it in Enterprise risk does not approve or decide anything the team did

  # Graph mode reason: "a person is accountable for the findings and the report to Enterprise risk."
  @proposed
  Scenario: A report drafted by AI is not sent until a person has accepted it
    Given an AI agent has drafted the findings or the report of the actions taken
    When the Site reliability engineer has not accepted them
    Then no findings are recorded as established
    And no report goes to Enterprise risk

  # Third open register pt3-047 (data-loss-security-cause-handling); contract guarantee 7.
  Scenario: A security cause found during handling moves the case to Incident response
    Given customer data loss is being handled as a loss without a breach
    And a first report of the actions taken has already gone to Enterprise risk
    When a security cause is found
    Then the case moves to Incident response, handled with Security operations
    And Customer data loss handling takes no further step on it
    And the first report already sent stands
