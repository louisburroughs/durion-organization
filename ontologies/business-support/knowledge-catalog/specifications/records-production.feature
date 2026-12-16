# id: bss:catalog/specification/records-production
# status: accepted
# version: 1.0.0
# steward: bss:role/records-manager
# capability: bss:capability/records-production
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Records management & retention;
#          Decisions from review, how far legal holds and the retention schedule reach),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, who leads when a
#          government agency opens an inquiry or audit),
#          ontologies/business-support/domain-models/context-map.md (access to restricted records),
#          ontologies/management/domain-models/journey-map.md (Responding to a government inquiry or
#          audit, stage 3),
#          graph node bss:capability/records-production (description, mode reason and relates_to
#          edges, candidate), graph node bss:journey/records-production (outcome, candidate)
# rules: bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Scope: company records asked for by Compliance for a government inquiry or audit
# (mgmt:journey/government-inquiry-response, stage 3) only.
# Not covered, because undecided: how the production request and the records pass between Compliance
# and Records management & retention; which records come through this capability and which the
# subject's owner supplies directly; how records held by other holders are collected; whether a review
# for personal data or legal advice must come before a hand-over; what happens when the Records
# manager and Compliance disagree; what the law requires to be produced. See Open questions in
# capabilities/records-production.md.
Feature: Records production

  @proposed
  Scenario: Records are handed over only once the Records manager has approved the hand-over
    Given Compliance has asked for company records that a government inquiry or audit calls for
    And the records found have been assembled into a proposed hand-over
    When the Records manager approves the hand-over
    Then the records are handed over
    And nothing is handed over before that approval

  Scenario: Records for a government inquiry go to Compliance and never to the agency
    Given Compliance leads a government inquiry or audit as the single point of contact
    When a hand-over for that inquiry is approved
    Then the records are handed to Compliance
    And nothing is handed to the government agency from Records management & retention

  Scenario: A record is kept of exactly what was handed over
    Given a hand-over has been approved
    When the records are handed to Compliance
    Then a record of exactly what was handed over is kept in Records management & retention
    And the hand-over lifts no legal hold
    And the hand-over disposes of no record

  Scenario: A record in a restricted repository is reached only with access granted in Identity & access management
    Given a record the inquiry calls for is held in a restricted repository
    When the record is to be found and assembled for a hand-over
    Then it is reached only with access granted in Identity & access management under the access policy
    And no access is granted in Records management & retention
