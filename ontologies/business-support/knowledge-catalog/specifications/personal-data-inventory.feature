# id: bss:catalog/specification/personal-data-inventory
# status: accepted
# version: 1.0.0
# steward: bss:role/privacy-officer
# capability: bss:capability/personal-data-inventory
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Privacy & data protection),
#          ontologies/business-support/domain-models/context-map.md (data inventory; breach notification
#          triggers), ontologies/business-support/domain-models/journey-map.md (Notifying a personal data
#          breach, trigger and stage 1), graph node bss:capability/personal-data-inventory (description,
#          mode, mode reason, relates_to edges, candidate), bss:catalog/capability/data-catalog-maintenance
# rules: bss:catalog/policy/privacy-requirements-published-once-for-every-team
# Scope: scoping the personal data a security incident involves (bss:journey/personal-data-breach-notification,
# stage 1), and keeping the inventory that scoping starts from.
# Not covered, because undecided: which US states and Canadian provinces can be recorded; whether "whose data
# it is" means kinds of people or the business customer; how a Product Team's declaration or a corporate
# process's data reaches the inventory; how often it is reviewed and what follows an entry found wrong.
# No scenario states a law. See Open questions in capabilities/personal-data-inventory.md.
Feature: Personal data inventory

  Scenario: The inventory is kept from the data catalog
    Given a catalog entry kept in Data governance & stewardship is marked as holding personal data
    When the personal data inventory is kept current
    Then the inventory records, for the product or corporate process, the kinds of personal data it holds
    And whose data it is
    And the jurisdictions it falls under

  @proposed
  Scenario: Entries stand without waiting and the Privacy officer reviews them afterwards
    Given an inventory entry has been recorded from catalog and product metadata
    When nobody has yet reviewed it
    Then the entry stands
    And the Privacy officer reviews the inventory periodically and confirms its jurisdiction entries

  Scenario: The personal data involved in a security incident is scoped from the inventory
    Given a security incident is found to involve, or possibly involve, personal data
    When the personal data involved is scoped
    Then the inventory gives the kinds of personal data the incident touches, whose they are and the jurisdictions they fall under
    And the assessment of notification duties starts from those facts

  Scenario: The inventory decides nothing
    Given the inventory has given the personal data an incident involves
    When notification duties are to be decided
    Then the decision is made in Breach notification by the Privacy officer
    And the inventory sets no privacy requirement and makes no notification decision
