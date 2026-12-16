# id: pt:catalog/specification/backup-and-restore-operation
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/backup-and-restore-operation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-047); ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-062); ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Roles are from the Product Team and Business Support graphs (accepted, approval round 4a). No schedules, periods or recovery times are stated because none is recorded.
# That backups run on schedule and a role approves each restore rests on the graph's candidate mode (deterministic, with AI-led and human-approved as secondary) and its reason.
# Not specified because undecided: what the approved backup and recovery requirements say; how long backups are kept;
#          who approves a restore in an incident; what happens when the provider holding the backups is unavailable.
# How deletion reaches backups is P-53's method (draft; partly supported by pt:rag/research-note-retention-and-disposal-of-product-and-customer-records, finding 2; needs evidence on backups expiring normally and on proof of disposal), stated here by pt4-059 option A (fourth open register).
Feature: Backup and restore operation
  Backing up the product's production data and configuration and restoring
  them when needed, to the approved backup and recovery requirements.

  # Graph mode reason; Decisions from review, "Who owns the product's AI agent in production?" (the team meets the approved requirements).
  Scenario: Backups of production run on schedule to the approved requirements
    Given the product's production is running
    And the approved backup and recovery requirements apply to the product
    When a scheduled backup is due
    Then the product's production data and configuration are backed up
    And the backup is recorded

  # Graph mode reason: "a restore overwrites production data, so a role approves each one."
  @proposed
  Scenario: A restore takes effect only once the Delivery engineer has approved it
    Given a restore of the product's production data from a backup has been drafted
    And the Delivery engineer has not approved it
    Then production data is not overwritten
    When the Delivery engineer approves the restore
    Then the data is restored from the backup

  # Decisions from review on customer data lost or corrupted without a security breach.
  Scenario: Customer data lost without a breach is restored with Business Support's help
    Given customer data in the product has been found lost or corrupted
    And no security breach is involved
    When the Delivery engineer approves a restore from backup
    Then the data is restored as far as the backups allow
    And Data governance & stewardship in Business Support has been asked to help
    And Privacy & data protection has been asked to join when personal data is involved

  # Decisions from review, "How far do legal holds and the retention schedule reach?"; bss policy, points 1 and 2.
  Scenario: A backup under a legal hold is kept
    Given a backup holds customer data
    And a legal hold set by Records management & retention covers that data
    When the backup would otherwise be disposed of
    Then the backup is kept
    And it is disposed of only when the hold is lifted and the retention schedule allows

  # FINAL-SET.md (bss-039): product records held in production, including backups, are disposed of here.
  Scenario: Product records held in production are disposed of here to the schedule after a fresh hold check
    Given records the product holds in production have reached the end of the period the retention schedule publishes for their kind
    And a check for legal holds made at the time of disposal shows no hold covers them
    When their disposal is carried out
    Then the records are disposed of in Backup and restore operation

  Scenario: A hold found by the fresh check keeps the records
    Given records the product holds in production have reached the end of their period
    And the check for legal holds made at the time of disposal shows a hold covers them
    When their disposal is considered
    Then the records are kept while the hold applies

  Scenario: Nothing is disposed of on an assumed period
    Given the retention schedule publishes no period for a kind of record the product holds
    When disposal of those records is considered
    Then nothing is disposed of

  # FINAL-SET.md (bss-039): a closed customer's data stays in Customer environment closure.
  Scenario: A closed customer's data is not disposed of here
    Given a customer's environment has been closed
    When the customer's data is to be disposed of
    Then it is disposed of in Customer environment closure

  # P-53 (draft; partly supported by pt:rag/research-note-retention-and-disposal-of-product-and-customer-records, finding 2; needs evidence on backups expiring normally and on proof of disposal); fourth open register pt4-059 option A, with bss-data-management-security's condition.
  Scenario: Disposal follows P-53's method and leaves a content-free record
    Given product records are to be disposed of, past their published period
    And the legal-hold check against Records management & retention's holds, made at the time of disposal, shows no hold covers them
    When their disposal is carried out
    Then the records are deleted from production
    And the backups holding them expire on their normal schedule, with key destruction where it is allowed
    And any vendor holding them deletes them and confirms in writing
    And a disposal record is kept naming the class of record, the store, the date, the method, the legal-hold check and the role
    And the disposal record holds no record content

  # Fifth open register, pt5-062 option A: a restore does not bring disposed records back.
  Scenario: A restore does not bring back records disposed of after the backup was taken
    Given records were disposed of after a backup was taken, and a disposal record was kept for each
    And the Delivery engineer has approved a restore from that backup
    When the restore is carried out
    Then the records named in the disposal records made since that backup are disposed of again, by the same method
    And only then is the restore recorded as having taken effect

  # Open register 2, pt2-047 (Board answer 7): agent logs are disposed of in Production AI agent oversight.
  Scenario: Agent-log entries are disposed of in AI agent oversight, not here
    Given entries of the product's AI agent action trail have reached the end of their retention period
    When their disposal is considered
    Then they are disposed of in Production AI agent oversight, not in Backup and restore operation
    And Backup and restore operation disposes of trail entries only as part of a backup it disposes of
