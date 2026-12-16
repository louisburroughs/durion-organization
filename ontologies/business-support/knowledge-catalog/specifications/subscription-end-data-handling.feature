# id: bss:catalog/specification/subscription-end-data-handling
# status: accepted
# version: 1.0.0
# steward: bss:role/records-manager
# capability: bss:capability/subscription-end-data-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Contract support; Records management &
#          retention; Decisions from review, who owns the end of a customer subscription, which subdomains
#          hold customer off-boarding, and how far legal holds and the retention schedule reach),
#          ontologies/business-support/domain-models/context-map.md (Product Teams, Data rules for customer
#          off-boarding),
#          ontologies/management/domain-models/journey-map.md (Deciding the succession, transfer or
#          retirement of a product, stage 3),
#          graph node bss:capability/subscription-end-data-handling (description, mode reason and
#          relates_to edges, candidate),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)
# rules: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
# Scope: the data rules for the customers of a product the Management Team has decided to retire
# (mgmt:journey/product-succession-or-retirement, stage 3) only.
# Not covered, because undecided: what the data rules contain; whether the check at stage 3 can send the
# decision back; what applies on a succession or a transfer; which prevails where a customer contract and
# a data rule differ; how the rules reach Product succession & continuity, and the context-map row to
# Contract support; what evidence is kept and by whom; what the law requires. See Open
# questions in capabilities/subscription-end-data-handling.md.
Feature: Subscription-end data handling
  The data rules say what customer data is returned to the customer, what is kept as a company record
  and what is deleted when a product is retired. They are supplied; the data is handled where it is held.

  @proposed
  Scenario: Data rules are supplied only once the Records manager has approved them
    Given the Management Team has decided to retire a product
    And data rules for that product's customer data have been drafted
    When the Records manager approves the data rules
    Then the data rules are available to the Product Team that carries out the off-boarding
    And no data rule was supplied before that approval

  @proposed
  Scenario: The data rules say what is returned, what is kept and what is deleted
    Given the kinds of customer data the product holds have been identified
    When the Records manager approves the data rules for the product
    Then each identified kind of customer data is to be returned to the customer, kept as a company record or deleted
    And no kind of customer data is left without a rule

  Scenario: The data is returned, kept or deleted where it is held
    Given approved data rules for a product to be retired
    When the Product Team off-boards the product's customers
    Then the Product Team returns, keeps or deletes the customer data under the data rules
    And no customer data is returned, kept or deleted in Records management & retention

  Scenario: Customer data under a legal hold is not to be deleted
    Given approved data rules say a kind of customer data is deleted
    And a legal hold covers customer data of that kind
    When the data rules are applied to that data
    Then the data is kept while the hold applies
    And the data rules lift no legal hold

  Scenario: Supplying the data rules approves nothing
    Given the Management Team has decided to retire a product
    When the data rules for the product are supplied
    Then the decision to retire the product remains the Management Team's
    And the retirement and the off-boarding of the product's customers are neither approved nor refused in Records management & retention

  Scenario: The data rules and the off-boarding process are drafted in parallel
    Given Contract support is developing the customer off-boarding process
    And the data rules for it are being drafted in Records management & retention
    When the process is drafted
    Then only its data steps wait for the approved data rules
    And the approved rules and the privacy check reach Automation & agent tooling inside the process Contract support supplies
