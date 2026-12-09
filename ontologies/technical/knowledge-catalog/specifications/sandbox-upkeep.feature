# id: tech:catalog/specification/sandbox-upkeep
# status: draft
# steward: TBD
# capability: tech:capability/sandbox-upkeep
# sources: ontologies/technical/domain-models/domain-map.md (Tools-development sandboxes; scope decision
#          "Production operations"; Decisions from review, "Lab environments" and "How far do legal holds
#          and the retention schedule reach?"), ontologies/technical/domain-models/journey-map.md (Retiring
#          agent tooling or a generator, stage 5; Providing a tools-development sandbox, stages 5 and 6),
#          graph mode reason of tech:capability/sandbox-upkeep (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047)
# Not covered, because undecided: what happens when no retention period is published for what a sandbox holds;
# the limits of unattended upkeep themselves (who sets them is decided); how the notice that a sandbox is
# no longer needed arrives; which contents of a sandbox are records; whether retirement waits for
# migration help to end.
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
    And the records are held as a restricted store where personal data is in them
    And the sandbox is reported as retired only once the records have moved

  Scenario: Unattended upkeep stays inside the limits the Technical Team agreed
    Given Tools-development sandboxes has proposed limits for unattended upkeep
    And the Technical Team has not reached consensus on them
    When upkeep is to update or retire a sandbox with no person present
    Then nothing is updated or retired with no person present
    And once the team has agreed the limits, unattended upkeep stays inside them and a person reviews it afterwards
