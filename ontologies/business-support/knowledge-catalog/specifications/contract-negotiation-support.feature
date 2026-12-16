# id: bss:catalog/specification/contract-negotiation-support
# status: accepted
# version: 1.0.0
# steward: bss:role/contract-counsel
# capability: bss:capability/contract-negotiation-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (stance; Contract support; Scope decisions,
#          Contract signature; Decisions from review, legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (design principles),
#          ontologies/business-support/knowledge-graph/graph.yaml (leadership of the relationship),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 5)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Not covered, because undecided: the negotiation of a product's sale or spin-off (whether this capability covers
# it); what ends the support; the outside service cannot deliver in time; dealing with the counterparty directly;
# a team that acts against a position. See Open questions in capabilities/contract-negotiation-support.md.
Feature: Contract negotiation support
  A team is supported through the negotiation of contract terms with a customer, partner or vendor.

  Scenario: A team negotiating a contract is given a position on the terms in question
    Given a team negotiating a contract has said which terms are in question
    And the third-party expert service has given its position on those terms
    When the Contract counsel has worked through the position with the team
    Then the team knows the position on each term in question and why

  Scenario: The team leads the relationship and decides the terms
    Given a team has been given a position on a term the counterparty proposes
    When the team decides whether to accept the term
    Then the decision is the team's
    And the Contract counsel has neither accepted nor refused the term for the team
    And the relationship with the counterparty stays with the team

  Scenario: A term that meets a legal constraint comes with a way forward
    Given the position on a term is that it runs against a legal constraint
    When the position is given to the team
    Then the team is told why the constraint applies
    And the team is offered an alternative it could put to the counterparty

  Scenario: Agreed terms bind nobody until the contract is signed
    Given a team and its counterparty have agreed the terms of a contract
    When anyone relies on the agreed terms as a signed contract
    Then nobody is bound by them
    And the contract is signed only under delegated authority within the limits or by the Management Team above them

  Scenario: Negotiation starts from a first draft and agreed terms go back for the final draft
    Given a first draft has been handed to the team that asked
    When the team and its counterparty have agreed the terms
    Then the team brings the agreed terms back to contract drafting for the final draft
    And no final contract goes to signature routing from negotiation alone
