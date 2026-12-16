# id: pt:catalog/specification/customer-dispute-referral
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/customer-dispute-referral
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, chargebacks; disputes),
#          mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims,
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/customer-dispute-claim)
# Not covered, because undecided: the criteria for when a disagreement is a dispute; a dispute over
# something not in the register; how the team's need for a legal hold reaches a requester; what the
# team is told of the outcome. See Open questions in capabilities/customer-dispute-referral.md.
Feature: Customer dispute referral

  Scenario: A dispute is referred to Disputes & claims with the contract and the facts
    Given the Account executive has judged that a disagreement with a customer over its contract has become a dispute or claim
    And the contract is in the customer contract register
    When the Account executive refers the dispute
    Then the dispute is passed to Disputes & claims
    And the register entry of the contract and the facts of the disagreement are supplied with it

  @proposed
  Scenario: Nothing is referred until a person makes the referral
    Given signals that a disagreement may have become a dispute have been flagged
    And the contract and the facts have been assembled into a prepared referral
    When the Account executive has not made the referral
    Then nothing is passed to Disputes & claims
    And the prepared referral is not treated as a referral

  Scenario: A card chargeback is not referred
    Given a customer has raised a card chargeback
    When a referral of it to Disputes & claims is asked for
    Then it is not referred
    And it stays with Revenue collection & billing operations until the billing provider hands it back to Durion

  Scenario: The referral decides nothing in the dispute
    Given a dispute has been referred to Disputes & claims
    When the defence, outside counsel or a settlement is to be decided
    Then the Product Team decides none of them
    And they remain with Disputes & claims

  Scenario: The relationship with the customer stays with the team
    Given a dispute has been referred to Disputes & claims
    When the dispute is being resolved
    Then the customer's account stays with the Product Team
    And the Customer success partner keeps the relationship
