# id: tech:catalog/specification/sandbox-upkeep
# status: accepted
# version: 1.0.0
# steward: tech:role/sandbox-steward
# capability: tech:capability/sandbox-upkeep
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Tools-development sandboxes; scope decision
#          "Production operations"; Decisions from review, "Lab environments" and "How far do legal holds
#          and the retention schedule reach?"), ontologies/technical/domain-models/journey-map.md (Retiring
#          agent tooling or a generator, stage 5; Providing a tools-development sandbox, stages 5 and 6),
#          graph mode reason of tech:capability/sandbox-upkeep (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-71, P-76; The Board,
#          10 December 2026; P-71 needs evidence),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-23, P-24, tech4-067;
#          The Board, 11 December 2026; the 10% is a Proposal figure; P-24 needs evidence for any period),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-19: the team sets
#          the line's amount by consensus at its first operating budget; P-20: nothing of P-24's added kinds
#          is disposed of until the research on spending records returns; The Board, 11 December 2026)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: the amount of the sandbox line (set at the team's first operating
# budget); one period for each record kind P-24 adds (The Board sets them once tech5-077 returns); how the notice that a sandbox is no longer needed
# arrives; whether retirement waits for migration help to end.
# See Open questions in capabilities/sandbox-upkeep.md.
Feature: Sandbox upkeep

  Scenario: A sandbox in use is kept usable and current, and the Sandbox steward reviews it afterwards
    Given a tools-development sandbox is in use for the Technical Team's tools development
    When the sandbox is kept up
    Then the sandbox stays usable and current
    And the Sandbox steward can review afterwards what was done to it

  Scenario: The sandboxes kept for retired agent tooling are retired
    Given the Technical Team has agreed to retire a piece of agent tooling or a generator
    And the tooling has been withdrawn from the register
    And a tools-development sandbox is no longer needed for it
    When the sandbox is retired
    Then the sandbox is retired
    And the Sandbox steward can review afterwards what was retired

  Scenario: Retiring a sandbox changes nothing outside the Technical Team's own sandboxes
    Given a tools-development sandbox kept for agent tooling is to be retired
    When the sandbox is retired
    Then nothing in production is changed or retired
    And no Product Team's product-development sandbox or product is changed

  Scenario: A record under a legal hold is not disposed of when its sandbox is retired
    Given a tools-development sandbox to be retired holds a record
    And a legal hold covers that record
    When the sandbox is retired
    Then the record is not disposed of while the hold applies

  Scenario: A record is kept until the published retention period for its kind has passed
    Given a tools-development sandbox to be retired holds a record
    And the retention schedule publishes a period for that kind of record
    And the period has not yet passed
    When the sandbox is retired
    Then the record is not disposed of before the period has passed

  Scenario: Records still to be kept move to the record store in Tools-development sandboxes when their sandbox is retired
    Given a tools-development sandbox to be retired holds records still to be kept
    When the sandbox is retired
    Then the records are moved to the record store in Tools-development sandboxes, under the retention schedule of Records management & retention
    And the records are held in a read-only store
    And the sandbox is reported as retired only once the records have moved

  Scenario: Unattended upkeep stays inside the limits The Board set
    Given a sandbox line is agreed in the Technical Team's operating budget
    And the month's cap for unattended upkeep is 10% of that line
    When upkeep with no person present applies a security patch or minor update, rebuilds a sandbox from its recorded definition, or retires a sandbox idle for 30 days with nothing linked to it
    Then the action is done within the cap
    And a person reviews it afterwards

  Scenario: Unattended upkeep stops when the month's cap is used
    Given unattended upkeep has already spent 10% of the month's sandbox line
    When upkeep that costs money is to run with no person present in the same month
    Then nothing that costs money is done unattended
    And the upkeep waits for a person

  Scenario: Anything else is not done with no person present
    Given a sandbox needs a major version change, a new outside service or a data import, or is to be retired while still in use
    When upkeep is to do it with no person present
    Then nothing is done unattended
    And a person does it or decides not to

  Scenario: Nothing that costs money is done unattended while no sandbox line is agreed
    Given no sandbox line is agreed in the Technical Team's operating budget
    When upkeep that costs money is to update or retire a sandbox with no person present
    Then nothing that costs money is updated or retired with no person present

  Scenario: Records of a retired sandbox are kept read-only for the set periods
    Given a retired sandbox's write-ups and agent logs have moved to the record store in Tools-development sandboxes
    Then only the Sandbox steward and the role that made a record can read it, and every read is logged
    And nobody can change the records
    And write-ups are kept while their item is in the register plus one year, and agent logs for 90 days
    And a record under a legal hold is kept while the hold applies, whatever its period

  Scenario: The other records of a retired sandbox move to the record store
    Given a tools-development sandbox to be retired holds its recorded definition and change history, upkeep and isolation records with the person's later review, access and read logs, and spending records
    When the sandbox is retired
    Then those records move to the record store in Tools-development sandboxes
    And none of them is disposed of while no period is set for its kind

  Scenario: Synthetic test data and build outputs are deleted when a sandbox is retired
    Given a tools-development sandbox to be retired holds synthetic test data and build outputs
    And no legal hold covers them
    When the sandbox is retired
    Then the synthetic test data and build outputs are deleted
    And they are not moved to the record store
