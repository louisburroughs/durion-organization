# id: bss:catalog/specification/contract-drafting
# status: accepted
# version: 1.0.0
# steward: bss:role/contract-counsel
# capability: bss:capability/contract-drafting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Contract support; Scope decisions, Contract
#          signature; Decisions from review, legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (sections 1, 3 and 4),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 19),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-14, R-10, C-02),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 8),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-043),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-119)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Financing documents are not drafted in Contract support (ontologies/management/domain-models/reviews/open-register/FINAL-SET.md, bss-119); no scenario is needed.
# Not covered, because undecided: the transaction contracts of a product's sale or spin-off (whether this
# capability covers them); the outside service cannot deliver; the Contract counsel does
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
    And Procurement holds and files the one contract, and the relationship with the vendor stays with Procurement

  Scenario: Until Procurement publishes its rule for shared vendors, the requesting team files the contract
    Given no rule for what counts as a vendor every product depends on has been published by Procurement
    And a team has asked for a contract with a vendor
    When the Contract counsel has approved the draft
    Then the draft contract is handed to the team that asked
    And that team files the signed contract

  Scenario: The final draft follows negotiation
    Given a first draft has been handed to the team before negotiation
    And the team has agreed terms with the counterparty
    When the team brings the agreed terms back for drafting
    Then a final draft on the agreed terms is drafted and approved by the Contract counsel
    And the final draft goes on to the check in Signature routing, against the delegated signature limit for a purchase only

  Scenario: Purchase requirements reach drafting only with the team's request
    Given a team asks for a vendor contract and brings its purchase requirements with the request
    When the contract is drafted
    Then the draft rests on the requirements as the team brought them
    And the requirements are not defined again at drafting or taken from Sourcing & purchasing advice directly

  Scenario: A contract is drafted where no standard template fits
    Given no approved standard template fits the contract asked for
    When a team asks for the contract
    Then drafting goes ahead without a template

  Scenario: A draft carries the security and privacy terms the team adopted
    Given the security and privacy checks have given recommended terms for the contract
    And the team has adopted some of them and brings them with its request
    When the contract is drafted
    Then the draft carries the terms the team adopted
    And drafting does not choose which recommended terms the team adopts

  Scenario: Drafting waits for the party's screening result
    Given a team has asked for a contract
    And Compliance's screening result for the counterparty is not on record
    When the contract would be drafted
    Then nothing is drafted
    And drafting goes ahead once the screening result is on record

  # The Board, fourth open register, P-14 (bss4-068) and R-10, 11 December 2026; draft.
  Scenario: A research agreement settles the eight points
    Given Technology research & experiments has asked for a research agreement
    And the Technology researcher has given the research question, the partner and what would be shared
    When the agreement is drafted
    Then it settles in writing the parties and the research scope
    And that each side keeps the background IP it brings
    And who owns the results each side creates, and any licence to the other side
    And that Durion's share is recorded by Intellectual property support and any assignment goes to the Management Team for approval
    And that no customer or personal data is shared unless the privacy check is on record
    And whether results may be published, and how long Durion has to review them first
    And confidentiality
    And the term, the ending, and the return or deletion of shared data
    And the governing law, with the US state named as an open question where it is not known
