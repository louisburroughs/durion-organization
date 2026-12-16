# id: bss:catalog/specification/access-review
# status: accepted
# version: 1.0.0
# steward: bss:role/access-administrator
# capability: bss:capability/access-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Identity & access management; Decisions from review,
#          4 December 2026, where granting, reviewing and revoking access sits; emergency access),
#          ontologies/business-support/domain-models/journey-map.md (Reviewing who holds access),
#          ontologies/management/domain-models/journey-map.md (Introducing, running and retiring an internal system, stage 5),
#          ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/emergency-access-not-held-in-identity-access-management
# Not covered, because undecided: how often a review is due; who confirms need for a system or inside a team
# without managers; what happens when need is neither confirmed nor denied; how the result reaches Workplace
# technology & support. See Open questions in capabilities/access-review.md.
Feature: Access review
  Each person and agent is checked, periodically, to still need the access they hold.

  Background:
    Given an access policy sets which access a role carries

  Scenario: A review of an internal system's access stands once the Access administrator has confirmed it
    Given an internal system is running and a review of who holds access to it has fallen due
    And the access each person and agent holds on the system has been compared with the access policy
    When the Access administrator has confirmed the review
    Then for each access held it is recorded whether it is still needed
    And access found to be no longer needed is passed on for removal in access revocation

  @proposed
  Scenario: A review that is not confirmed changes nothing
    Given the access held on a system has been compared with the access policy and removals have been proposed
    And the Access administrator has not confirmed the review
    When the review is asked about
    Then no access is passed on for removal from the unconfirmed review

  Scenario: The review itself removes no access
    Given the Access administrator has confirmed a review that found access no longer needed
    When the review ends
    Then the access is still held until access revocation removes it

  Scenario: Emergency access is not reviewed in an access review
    Given a system has emergency access held in Workplace technology & support
    When the system's access is reviewed
    Then the emergency access is not part of the review
    And the matter is pointed to Workplace technology & support
