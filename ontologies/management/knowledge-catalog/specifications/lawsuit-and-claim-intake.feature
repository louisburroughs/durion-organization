# id: mgmt:catalog/specification/lawsuit-and-claim-intake
# status: draft
# steward: TBD
# capability: mgmt:capability/lawsuit-and-claim-intake
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; chargebacks; who may request a legal hold),
#          ontologies/management/domain-models/context-map.md (sections 1 and 3),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 2 and 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims,
#        bss:catalog/policy/who-may-request-a-legal-hold
# Not covered, because undecided: how served papers pass from Governance; a claim by an employee or former
# employee; when a vendor issue becomes a claim; what must be done by when after service; the release of the
# hold. See Open questions in capabilities/lawsuit-and-claim-intake.md.
Feature: Lawsuit and claim intake

  Scenario: A lawsuit or claim against the corporation is recorded once the role holder confirms it
    Given a lawsuit, claim or legal demand has been made against the corporation
    And it has reached Disputes & claims
    When the Disputes and claims coordinator confirms the prepared claim record
    Then the claim is recorded in Disputes & claims
    And Enterprise risk is told of the claim
    And the handling of the claim has started

  Scenario: Nothing is recorded or requested until the role holder has confirmed it
    Given a claim record or a legal hold request has been prepared
    And the Disputes and claims coordinator has not confirmed it
    When the claim is asked for as recorded or the hold as requested
    Then no claim is recorded
    And no legal hold request has gone to Records management & retention

  Scenario: A legal hold is requested directly from Records management & retention
    Given a claim is recorded in Disputes & claims
    When the Disputes and claims coordinator confirms the prepared legal hold request
    Then the legal hold request goes directly to Records management & retention
    And what the hold covers is set there, not in Disputes & claims

  Scenario: A claim is taken in whoever the other party is
    Given the corporation has a claim against another party, or another party has one against it
    When the claim reaches Disputes & claims
    Then it is taken in as a claim, whoever the other party is

  Scenario: A card chargeback is taken in only once the billing provider has handed it back
    Given a card chargeback is still handled as routine in Revenue collection & billing operations
    And the third-party billing provider has not handed it back to Durion
    When the chargeback is brought to Disputes & claims as a claim
    Then it is not taken in as a claim
    And it stays in Revenue collection & billing operations
