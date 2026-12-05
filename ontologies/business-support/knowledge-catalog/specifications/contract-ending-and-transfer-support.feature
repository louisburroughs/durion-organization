# id: bss:catalog/specification/contract-ending-and-transfer-support
# status: draft
# steward: TBD
# capability: bss:capability/contract-ending-and-transfer-support
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges and
#          bss:journey/contract-ending-on-product-retirement-or-sale), ontologies/business-support/domain-models/domain-map.md
#          (Scope decisions, Contract signature; Decisions from review, legal advice by a third-party expert
#          service), ontologies/management/domain-models/domain-map.md (Product portfolio management)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: use where no product is retired, sold or spun off; whether documents for a
# sale are prepared before the transaction is approved and signed; a contract that cannot be assigned; an
# abandoned sale; an incomplete list of affected contracts; the outside service cannot deliver.
# See Open questions in capabilities/contract-ending-and-transfer-support.md.
Feature: Contract ending and transfer support
  Notices, terminations and assignments of customer and vendor contracts are prepared when a product is
  retired, sold or spun off, for the Product Team or the Management Team to carry out.

  Scenario: Every affected contract has a prepared notice, termination or assignment
    Given the Management Team has decided to retire, sell or spin off a product
    And the customer and vendor contracts the decision affects have been listed
    And the third-party expert service has prepared a notice, termination or assignment for each of them
    When the Contract counsel has approved what was prepared
    Then every affected contract has a prepared notice, termination or assignment
    And each is ready for the Product Team or the Management Team to carry out

  Scenario: A prepared document is handed over only after the Contract counsel has approved it
    Given the third-party expert service has returned a prepared notice, termination or assignment
    And the Contract counsel has not approved it
    When the Product Team looks for the prepared document
    Then no prepared document has been handed over

  Scenario: Preparing a notice ends no contract
    Given a notice, a termination or an assignment has been prepared for an affected contract
    When nobody has carried it out
    Then no customer or vendor has been given notice
    And the contract has neither ended nor passed to anyone else

  Scenario: A prepared termination or assignment is not signed here
    Given a termination or an assignment has been prepared for an affected contract
    When it is ready to be signed
    Then it goes to the check against the delegated signature limits
    And the Contract counsel has not signed it

  Scenario: The product's intellectual property does not pass by an assignment of a contract
    Given a product is sold or spun off
    And its intellectual property is to pass
    When the assignments of its customer and vendor contracts are prepared
    Then the assignment of the intellectual property is prepared in Intellectual property support
    And it is approved by the Management Team before any intellectual property passes
