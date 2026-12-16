# id: pt:catalog/specification/product-retirement-execution
# status: accepted
# version: 1.0.0
# steward: pt:role/retirement-coordinator
# capability: pt:capability/product-retirement-execution
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance,
#        mgmt:catalog/invariant/only-management-ends-employment,
#        pt:catalog/policy/team-keeps-its-customer-contract-register,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review: "Who carries out a product
#          retirement (customer notice, data return or deletion, ending contracts, switching off)?"; "How far do legal
#          holds and the retention schedule reach?"; "What the team decides, and what is reserved");
#          ontologies/product-team/domain-models/journey-map.md ("Retiring a product");
#          ontologies/business-support/domain-models/journey-map.md ("Ending and transfer of contracts on product
#          retirement, sale or spin-off", stage 6);
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability and its mode);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10, 12 and 13;
#          Customer Experience 9);
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
# The step "an accountable person gives the notice" rests on the graph's candidate mode and its reason.
# Settled without a new scenario: the steps are planned and recorded here and carried out in Customer success &
#          accounts, DevOps and Pricing & subscriptions (Business Support Legal 12; open register 2, confirmation 16).
# Added in the fourth open register (pt4-032, pt4-059): completion confirmed by Product portfolio management
#          (pt3-038 B, R-43); a deletion recorded on the closure's disposal confirmation; guarantee 6.
# Not specified because undecided: what a customer notice holds and how it is given (60 days' notice and pro rata refunds within 30 days are minimums: third open register P-35, P-36; K-19); a customer who disputes the
#          ending; what happens to the team afterwards; a retirement decision changed after execution has begun.
Feature: Product retirement execution
  Carrying out a retirement the Management Team has decided: giving customers notice, returning or deleting their
  data, ending contracts and switching the product off.

  @proposed
  Scenario: A retirement the Management Team has decided is carried out
    Given the Management Team has decided to retire the product
    And the customer contracts to be ended are listed in the customer contract register
    When the Retirement coordinator carries out the retirement
    Then an accountable person gives the product's customers notice
    And each customer's data is returned or deleted under the approved data rules from Records management & retention
    And the product's customer contracts are ended on their prepared, approved and signed notices
    And the switch-off is ordered after the harvest, and Production infrastructure operation switches the product off

  Scenario: The retirement plan is held here and Work planning only schedules it
    Given the Management Team has decided to retire the product
    When the Retirement coordinator sets out the retirement plan
    Then the retirement plan is held in Product retirement execution
    And Work planning schedules the plan's steps and holds no plan of its own

  Scenario: A contract is not ended without its signed notice
    Given the Management Team has decided to retire the product
    And the notice ending a customer contract has not been prepared, approved and signed
    When the contract is to be ended
    Then the contract is not ended
    And the other steps of the retirement go ahead without waiting

  Scenario: Data waits for approved data rules and nothing else waits for them
    Given the Management Team has decided to retire the product
    And the data rules for the product's customer data are not yet approved
    When the retirement is carried out
    Then no customer data is returned or deleted
    And customers are still given notice and the other steps go ahead

  Scenario: The harvest comes before records are disposed of and the product is switched off
    Given the Management Team has decided to retire the product
    And the harvest of the product's innovations and reusable knowledge has not been done
    When the product's records are to be disposed of or the product switched off
    Then no disposal and no switch-off is ordered
    And they are ordered once the harvest has been handed over

  Scenario: One off-boarding case is opened per customer
    Given the Management Team has decided to retire the product
    And the product has several customers
    When the retirement is carried out
    Then one off-boarding case is opened in Customer success & accounts for each customer
    And each customer's environment closure is called for and approved for that customer

  Scenario: Vendors are ended and their final invoices and cards handed to Payables
    Given the Management Team has decided to retire the product
    And the team has vendors that serve only the product
    When the product's vendors are ended
    Then each vendor is ended in Product retirement execution
    And its final invoice is handed to Payables
    And the company card that pays it is handed to Company card administration with the vendors it pays

  Scenario: Nothing is carried out without the Management Team's decision
    Given the Management Team has not decided to retire the product
    When a retirement of the product is asked for
    Then no customer is given notice, no data is deleted, no contract is ended and the product stays on
    And the retirement remains a decision of the Management Team

  Scenario: Customer data under a legal hold is not deleted
    Given the Management Team has decided to retire the product
    And a legal hold covers some of a customer's data
    When the customer's data is to be deleted
    Then the data the legal hold covers is kept
    And the retirement is not recorded as complete on the ground that the data was deleted

  Scenario: Completion is recorded only after Product portfolio management confirms it
    Given the Management Team has decided to retire the product
    And the last step of the retirement plan has been recorded
    When the Retirement coordinator reports that the team's steps are done
    Then the report is sent to Product portfolio management as retirement-steps-done
    And the team does not also agree completion by consensus
    And the retirement is recorded as complete only after the Portfolio steward has confirmed it

  Scenario: A deletion is recorded on the closure's disposal confirmation
    Given the Management Team has decided to retire the product
    And a customer's data is to be deleted under the approved data rules
    When the deletion is to be recorded as a retirement step
    Then it is recorded only on Customer environment closure's confirmation that deletion from production is done, with the backup expiry date
    And Product retirement execution states no disposal method of its own

  Scenario: The retirement decides no sale, spin-off or transfer
    Given the Management Team has decided to retire the product
    When Product retirement execution is asked to decide a sale, a spin-off or a transfer of the product
    Then nothing is decided and the product is handed to nobody
    And the matter is taken to Product portfolio management

  Scenario: The retirement signs nothing above the delegated limit and ends nobody's employment
    Given the Management Team has decided to retire the product
    And a termination needs a signature above the delegated limit
    When the retirement is carried out
    Then the termination is signed by the Management Team, not by the retirement
    And the retirement has ended nobody's employment
