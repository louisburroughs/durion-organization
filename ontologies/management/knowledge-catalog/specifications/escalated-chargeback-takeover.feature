# id: mgmt:catalog/specification/escalated-chargeback-takeover
# status: accepted
# version: 1.0.0
# steward: mgmt:role/disputes-and-claims-coordinator
# capability: mgmt:capability/escalated-chargeback-takeover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Where do card chargebacks end
#          and disputes begin ...?", "When does a card chargeback become a legal claim?"),
#          ontologies/management/domain-models/context-map.md (Revenue collection & billing operations to Disputes &
#          claims), ontologies/management/domain-models/journey-map.md (Handling a chargeback handed back as a legal
#          claim, stages 2 and 4), ontologies/product-team/domain-models/journey-map.md (Referring a customer contract
#          dispute, stage 2), ontologies/management/knowledge-graph/graph.yaml (description, mode reason, relates_to)
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-18)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Recording on the hand-back alone, and the lead's power only to send the file back for correction, rest on
# the steward survey decision (Product Team, Go-to-Market 17); the graph's candidate mode still names an approval.
# Not covered, because undecided: who corrects a file sent back; what the hand-over must hold; links with no
# context-map row (account history, the books).
# See Open questions in capabilities/escalated-chargeback-takeover.md.
Feature: Escalated chargeback takeover

  Scenario: A chargeback the billing provider hands back is recorded as a claim on the hand-back alone
    Given the third-party billing provider has handed a chargeback back to Durion
    And it has been handed from Revenue collection & billing operations to Disputes & claims with the evidence gathered
    When the hand-back arrives
    Then the chargeback is recorded as a claim through Lawsuit and claim intake with its evidence and history
    And no role holder's acceptance is needed
    And it is handled from then on as a claim

  Scenario: A chargeback the billing provider has not handed back is not taken over
    Given a card chargeback is being handled through the billing provider
    And the billing provider has not handed it back to Durion
    When it is brought to Disputes & claims to be taken over
    Then it is not taken over as a claim
    And it stays with Revenue collection & billing operations as routine

  Scenario: The lead may only send the file back for correction
    Given a handed-back chargeback has been recorded as a claim
    And its claim file needs correcting
    When the Disputes and claims lead reviews the file
    Then the lead may send the file back for correction, with the reason
    And the claim stays recorded
    And the lead cannot refuse the takeover

  Scenario: The books change at the claim's outcome
    Given a handed-back chargeback has been recorded as a claim
    When the chargeback is taken over
    Then nothing is entered in the books
    And the reversed revenue and the costs of the claim reach Accounting & financial reporting at the claim's outcome

  Scenario: A card chargeback reaches Disputes & claims only by takeover, not by a team's dispute referral
    Given a Product Team is recognising whether a customer disagreement is a dispute to refer
    When the disagreement is a card chargeback
    Then it is separated from the team's dispute referral
    And it reaches Disputes & claims only if the billing provider hands it back and it is taken over

  Scenario: Business Support advises on the taken-over claim and does not run it
    Given a chargeback has been taken over as a legal claim
    When advice is needed on whether and how the payment dispute stands as a legal claim
    Then Business Support's Regulatory & compliance advisory gives the advice and supports the case
    And the claim is still handled in Disputes & claims
