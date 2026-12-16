# id: bss:catalog/specification/contract-ending-and-transfer-support
# status: accepted
# version: 1.0.0
# steward: bss:role/contract-counsel
# capability: bss:capability/contract-ending-and-transfer-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges and
#          bss:journey/contract-ending-on-product-retirement-or-sale), ontologies/business-support/domain-models/domain-map.md
#          (Scope decisions, Contract signature; Decisions from review, legal advice by a third-party expert
#          service), ontologies/management/domain-models/domain-map.md (Product portfolio management),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-037),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 12),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 12),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-045)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# Not covered, because undecided: whether documents for a sale are prepared before the transaction is approved
# and signed; a contract that cannot be assigned; an abandoned sale; an incomplete list of affected contracts;
# the outside service cannot deliver.
# See Open questions in capabilities/contract-ending-and-transfer-support.md.
Feature: Contract ending and transfer support
  Notices, terminations and assignments of customer and vendor contracts are prepared for any contract ending a
  team or the Management Team asks support for, for the Product Team or the Management Team to carry out.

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
    And the contract is not ending because of a product's sale
    When it is ready to be signed
    Then it goes to Signature routing and is routed as the contract it ends or transfers was routed
    And the Contract counsel has not signed it

  Scenario: A sale's terminations and assignments go straight to Management Team signature
    Given a termination or an assignment has been prepared for a product's sale
    When it is ready to be signed
    Then it goes straight to the Management Team for signature
    And it is not checked against the delegated signature limits

  Scenario: A single team vendor's exit is supported
    Given a Product Team has decided to end a contract with one of its own vendors
    And no product is retired, sold or spun off
    When the team asks for support with the ending
    Then a notice or termination is prepared for the team to carry out
    And what the vendor contract obliges on the return of Durion's data is passed to Product Team DevOps, to the capability that recovers the data

  Scenario: A customer non-renewal needs a prepared notice only where the contract requires one
    Given a Product Team has decided by consensus not to renew a customer contract
    When the contract does not require a written notice of non-renewal
    Then no notice is prepared here
    And the non-renewal is recorded in Sales & customer contracts' register and goes to off-boarding

  Scenario: A retirement ends a contract only on a prepared, approved and signed notice
    Given a notice has been prepared for an affected contract in a product's retirement
    And the Contract counsel has approved it
    When it has not yet been signed
    Then it has not been handed to Product retirement execution to end the contract
    And nothing prepared here ends the contract

  Scenario: The product's intellectual property does not pass by an assignment of a contract
    Given a product is sold or spun off
    And its intellectual property is to pass
    When the assignments of its customer and vendor contracts are prepared
    Then the assignment of the intellectual property is prepared in Intellectual property support
    And it is approved by the Management Team before any intellectual property passes
