# id: mgmt:catalog/specification/sanctions-and-export-screening
# status: accepted
# version: 1.0.0
# steward: mgmt:role/trade-compliance-officer
# capability: mgmt:capability/sanctions-and-export-screening
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Compliance; Decisions from review, who owns
#          trade compliance), ontologies/management/domain-models/context-map.md (Product Teams and
#          Compliance), ontologies/management/domain-models/journey-map.md (Screening a party against
#          sanctions and export restrictions), ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-023),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-055, P-11)
# rules: mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
# Not covered, because undecided: which restrictions and lists are screened against; what "blocked" obliges
# for a vendor; what may be disclosed to a blocked party beyond the one fixed message (needs evidence, E-07); what must follow a true match; rescreening
# when a list changes and a live subscription on a match; how a self-service sign-up reaches screening.
# States no law: the RAG holds no source on sanctions or export controls.
# See Open questions in capabilities/sanctions-and-export-screening.md.
Feature: Sanctions and export screening

  Scenario: A prospective customer a Product Team refers is screened and cleared
    Given the Account executive of a Product Team has referred a prospective customer for trade screening
    When the party is screened against the sanctions and export restrictions the programme covers
    And the screening finds no match
    Then the party is recorded as cleared
    And the Product Team has the screening result to act on

  Scenario: What follows a match is decided by a person in Compliance
    Given a referred party has been screened
    And the screening finds a match
    When the Trade compliance officer decides what follows the match
    Then the party is recorded as cleared or as blocked
    And the decision is recorded
    And the one who referred the party has the result to act on

  Scenario: A match is never decided by the screening alone
    Given a referred party has been screened
    And the screening finds a match
    When no decision on the match has been made
    Then the party is neither cleared nor blocked
    And the one who referred the party is told that a match awaits a decision

  Scenario: The screening result is decided only in Compliance
    Given a match awaits a decision
    And the Regulatory advisor of the Business Support Team has given advice on the match
    When the Trade compliance officer decides what follows the match
    Then the advice informs the decision and does not replace it
    And no Product Team and no adviser has decided the screening result

  Scenario: A vendor proposed for the corporation is screened
    Given the Corporate buyer has proposed a vendor for the corporation
    When the vendor is screened against the sanctions and export restrictions the programme covers
    Then the vendor is recorded as cleared or a match awaits a decision
    And the Corporate buyer has the screening result to act on

  Scenario: A team's vendor is screened at selection on request
    Given a Product Team is selecting a vendor of its own
    When the team requests screening of the vendor from Compliance
    Then the vendor is screened before it is chosen
    And the team has the screening result to act on

  Scenario: A contract is not drafted before the party's screening result
    Given a contract with a party is to be drafted
    And the party has no screening result, or a match awaits a decision
    When contract drafting is to start
    Then it waits for the party's screening result
    And the wait rests on a legal obligation, not on a routine approval

  Scenario: A pending match lets negotiation go on and signing waits for the result
    Given a prospective customer referred by a Product Team has a match that awaits a decision
    When the team goes on negotiating terms
    Then negotiation may go on
    And no contract is signed and no subscription is activated before the party is cleared
    And a self-service sign-up is not billed before a clear result

  Scenario: A blocked result closes the opportunity
    Given the Trade compliance officer has decided that a prospective customer is blocked
    When the result reaches Sales & customer contracts
    Then the result binds
    And the opportunity is closed

  Scenario: A blocked prospect is given one fixed message
    Given a prospective customer has been blocked on screening
    When the prospect asks why the sale cannot go ahead
    Then only the one fixed message that Durion cannot go ahead with the sale is given from Sales & customer contracts
    And no reason, screening detail or result is given
    And any further question is referred to Compliance and not answered in Sales & customer contracts
