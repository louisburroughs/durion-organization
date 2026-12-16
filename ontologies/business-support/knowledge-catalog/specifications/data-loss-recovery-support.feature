# id: bss:catalog/specification/data-loss-recovery-support
# status: accepted
# version: 1.0.0
# steward: bss:role/data-steward
# capability: bss:capability/data-loss-recovery-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Data governance & stewardship; Decisions
#          from review, who owns customer data lost or corrupted inside a product without a security breach,
#          and which Business Support subdomain helps), ontologies/business-support/domain-models/context-map.md
#          and ontologies/product-team/domain-models/context-map.md (row "Help when customer data is lost or
#          corrupted without a security breach"), graph node bss:capability/data-loss-recovery-support
#          (description, mode, mode reason, relates_to edges, candidate),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 8),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 4)
# Scope: the capability as the sources settle it, for a non-breach loss of customer data inside a product.
# It leaves stage 4 of bss:journey/vendor-dependency-preparation, the journey this was first written for
# (Procurement Advisory 8).
# Not covered, because undecided: how the account of actions taken reaches Enterprise risk. No scenario
# states a law. See Open questions in capabilities/data-loss-recovery-support.md.
Feature: Data loss recovery support

  Scenario: A Product Team is helped to establish what was lost, whose it is and the state to restore
    Given a Product Team finds customer data lost or corrupted inside its product without a security breach
    When the team asks Data governance & stewardship for help
    Then the Data steward works with the team to establish what was lost, who owns it and the state to restore it to

  Scenario: The Product Team owns the loss and restores the data
    Given what was lost and the state to restore have been established
    When the data is to be restored
    Then the Product Team restores it and owns the incident in its product
    And nothing is restored in Data governance & stewardship

  Scenario: Privacy & data protection joins when personal data is involved
    Given the customer data lost or corrupted includes personal data
    When the loss is being worked on
    Then the Privacy officer joins the work
    And checks whether the loss triggers a notification duty

  Scenario: A security cause moves the case to security incident response
    Given a security incident is found to lie behind the loss
    When the cause is confirmed
    Then the case moves to Security operations & incident response

  Scenario: The account of actions taken is the Product Team's report
    Given the loss has been handled
    When the account of actions taken is prepared with the Data steward's help
    Then it is the Product Team's report of the actions taken
    And it goes to the Management Team's Enterprise risk

  # Management steward survey, Risk & Compliance 4.
  Scenario: The duty-to-notify check comes before customers are told
    Given the customer data lost includes personal data
    And the Product Team intends to tell its affected customers
    When the Privacy officer has not yet checked whether the loss triggers a notification duty
    Then the customers are not yet told
    And they are told once the check has run
