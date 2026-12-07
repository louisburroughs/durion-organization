# id: bss:catalog/specification/contract-drafting
# status: draft
# steward: TBD
# capability: bss:capability/contract-drafting
# sources: ontologies/business-support/domain-models/domain-map.md (Contract support; Scope decisions, Contract
#          signature; Decisions from review, legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (sections 1, 3 and 4),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 19)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: the transaction contracts of a product's sale or spin-off and financing
# documents (whether this capability covers them); the outside service cannot deliver; the Contract counsel does
# not accept the draft; a withdrawn request; a draft that holds personal data. See Open questions in
# capabilities/contract-drafting.md.
Feature: Contract drafting
  Customer, partner and vendor contracts are drafted for a team's deals and purchases.

  Scenario: A team receives a draft contract for its deal
    Given a team has asked for a contract for a deal, partnership or purchase and has given the deal facts
    And the third-party expert service has drafted the contract
    When the Contract counsel has approved the draft
    Then the draft contract is handed to the team that asked
    And the commercial terms in the draft are those the team gave

  Scenario: A draft reaches the team only after the Contract counsel has approved it
    Given the third-party expert service has returned a drafted contract
    And the Contract counsel has not approved it
    When the team looks for the draft contract
    Then no draft contract has been handed to the team

  Scenario: A draft binds nobody
    Given a draft contract has been handed to the team that asked
    When anyone relies on the draft as a signed contract
    Then nobody is bound by it
    And the contract is signed only under delegated authority within the limits or by the Management Team above them

  Scenario: A draft carries the regulatory terms and makes the IP clauses known
    Given Regulatory & compliance advisory has supplied the regulatory terms the contract must carry
    When the Contract counsel has approved the draft
    Then the draft carries those regulatory terms
    And the clauses that decide who owns intellectual property are made known to Intellectual property support

  Scenario: The contract with a vendor every product depends on is drafted for Procurement
    Given the Management Team's Procurement has asked for a contract with a vendor every product depends on
    When the Contract counsel has approved the draft
    Then the draft contract is handed to Procurement
    And the contract and the relationship with the vendor stay with Procurement
