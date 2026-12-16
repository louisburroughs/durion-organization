# id: pt:catalog/specification/customer-contract-register
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/customer-contract-register
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Sales & customer contracts; Decisions from review:
#          what the team owes a customer after signature; the record of promised service levels; reach of legal
#          holds and the retention schedule), ontologies/product-team/domain-models/context-map.md (service levels
#          promised to each customer), ontologies/product-team/knowledge-graph/graph.yaml (mode reason),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 16; Customer Experience 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9; Legal 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-057),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-034, bss2-027)
# rules: pt:catalog/policy/team-keeps-its-customer-contract-register,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Not covered, because undecided: what an entry or a service level holds; a self-service customer's accepted
# terms; signed partner contracts; the retention period of a contract record; whether a signed customer
# contract is also kept in the corporation's records. See Open questions in capabilities/customer-contract-register.md.
Feature: Customer contract register

  Scenario: A signed customer contract is entered once the Account executive has confirmed the entry
    Given a customer contract has been signed under the right authority
    And its obligations and promised service levels have been extracted into a proposed entry
    When the Account executive confirms the proposed entry
    Then the contract is in the register
    And the entry states what the contract obliges the team to do
    And the entry states the service levels promised to the customer

  @proposed
  Scenario: A proposed entry that is not confirmed is not the register's entry
    Given a proposed entry has been extracted from a signed customer contract
    When the Account executive has not confirmed it
    Then the register does not show it as the contract's entry
    And nobody reads promised service levels from it

  Scenario: A contract that is not signed is not entered
    Given a customer contract was returned unsigned with reasons
    When an entry in the register is asked for
    Then no entry is made
    And the team is held to nothing by it

  Scenario: The promised service levels are read from the register in SRE, Pricing & subscriptions and Customer support
    Given a confirmed entry states the service levels promised to a customer
    When the Site reliability engineer, the Pricing steward or the Support specialist needs the promised service levels
    Then they are read from the register

  Scenario: A customer non-renewal is recorded and goes to off-boarding
    Given a customer contract is not to be renewed
    And the team has reached consensus not to renew it, or Renewal management has returned a renewal not agreed or not signed
    When the non-renewal is recorded in the register
    Then the contract is recorded as ending
    And the non-renewal goes to off-boarding
    And a written notice is drafted and signed only where the contract requires one

  Scenario: A legal hold suspends the disposal of a contract record
    Given a legal hold covers contract records the team holds
    When disposal of one of those records is asked for
    Then the record is kept

  Scenario: Chargeback evidence is supplied from the register
    Given a customer has raised a card chargeback through the billing provider
    And evidence has been asked for from Revenue collection & billing operations
    When the evidence is supplied
    Then it is drawn from the confirmed register entry only
    And nothing is referred to Disputes & claims
