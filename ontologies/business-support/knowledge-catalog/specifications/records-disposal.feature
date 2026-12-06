# id: bss:catalog/specification/records-disposal
# status: draft
# steward: TBD
# capability: bss:capability/records-disposal
# sources: ontologies/business-support/domain-models/domain-map.md (Records management & retention; Decisions from review,
#          "How far do legal holds and the retention schedule reach?"),
#          ontologies/business-support/domain-models/journey-map.md (Keeping and disposing of records under the retention schedule),
#          ontologies/management/domain-models/journey-map.md (Introducing, running and retiring an internal system, stage 6),
#          ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: the disposal method; what evidence a holder returns and whether it is checked;
# what an exception is; who holds the records of an internal system being retired; where records that must
# still be kept go when their system is retired. See Open questions in capabilities/records-disposal.md.
Feature: Records disposal
  Records are disposed of at the end of their retention period in a controlled, evidenced way, by whoever
  holds them.

  Scenario: Records held in Records management & retention are disposed of once their period has passed
    Given the retention schedule publishes a period for a kind of record
    And Records management & retention holds records of that kind whose period has passed
    And no legal hold covers those records
    And the Records manager has approved the disposal method for that kind of record
    When the records fall due for disposal
    Then the records are disposed of by the approved method
    And evidence of the disposal is recorded

  Scenario: A legal hold suspends disposal
    Given records have passed their published retention period
    And a legal hold covers those records
    When the records fall due for disposal
    Then the records are not disposed of while the hold applies

  Scenario: Records are kept until their published period has passed
    Given the retention schedule publishes a period for a kind of record
    And the period has not passed for records of that kind
    When an internal system that holds those records is to be retired
    Then those records are not disposed of because the system is retired

  Scenario: Nothing is disposed of on an assumed period
    Given no retention period is published for a kind of record
    When records of that kind are put forward for disposal
    Then the records are not disposed of
    And the need for a period is raised with the Records manager

  Scenario: A record held elsewhere is disposed of by its holder
    Given records past their published period are held outside Records management & retention
    And no legal hold covers those records
    When the records fall due for disposal
    Then whoever holds the records carries out their disposal
    And Records management & retention disposes of nothing it does not hold
