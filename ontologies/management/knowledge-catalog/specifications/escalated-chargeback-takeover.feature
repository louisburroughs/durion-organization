# id: mgmt:catalog/specification/escalated-chargeback-takeover
# status: draft
# steward: TBD
# capability: mgmt:capability/escalated-chargeback-takeover
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Where do card chargebacks end
#          and disputes begin ...?", "When does a card chargeback become a legal claim?"),
#          ontologies/management/domain-models/context-map.md (Revenue collection & billing operations to Disputes &
#          claims), ontologies/management/domain-models/journey-map.md (Handling a chargeback handed back as a legal
#          claim, stages 2 and 4), ontologies/product-team/domain-models/journey-map.md (Referring a customer contract
#          dispute, stage 2), ontologies/management/knowledge-graph/graph.yaml (description, mode reason, relates_to)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# The acceptance in these scenarios rests on the capability's candidate mode (AI-led and human-approved; the graph:
# "a role holder accepts each takeover as a legal claim").
# Not covered, because undecided: whether the claim is recorded through Lawsuit and claim intake; what not accepting a
# takeover means; what the hand-over must hold; links with no context-map row (account history, the books).
# See Open questions in capabilities/escalated-chargeback-takeover.md.
Feature: Escalated chargeback takeover

  Scenario: A chargeback the billing provider hands back is taken over as a legal claim
    Given the third-party billing provider has handed a chargeback back to Durion
    And Revenue collection & billing operations has handed it to Disputes & claims with the evidence gathered
    When the evidence and history are assembled into a claim file
    And the Disputes and claims coordinator accepts the takeover
    Then the chargeback stands as a legal claim in Disputes & claims with its evidence and history
    And it is handled from then on as a claim

  Scenario: A chargeback the billing provider has not handed back is not taken over
    Given a card chargeback is being handled through the billing provider
    And the billing provider has not handed it back to Durion
    When it is brought to Disputes & claims to be taken over
    Then it is not taken over as a claim
    And it stays with Revenue collection & billing operations as routine

  Scenario: Nothing stands as a claim before the coordinator accepts the takeover
    Given a claim file has been assembled for a handed-back chargeback
    And the Disputes and claims coordinator has not accepted the takeover
    When the claim is asked for
    Then the chargeback does not stand as a claim in Disputes & claims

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
