# id: bss:catalog/specification/trade-compliance-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/regulatory-advisor
# capability: bss:capability/trade-compliance-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Regulatory & compliance advisory; Decisions
#          from review, who owns trade compliance; legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (design principles; section 1, "regulatory
#          terms"), ontologies/business-support/domain-models/journey-map.md,
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service
# No scenario states a law: the RAG holds no source on sanctions or export controls (US, Canada or elsewhere).
# Not covered, because undecided: the outside service cannot deliver; the Regulatory advisor does not accept the
# advice; what follows when the advice says a deal cannot go ahead; a question that names a person; advice and
# screening that differ. See Open questions in capabilities/trade-compliance-advice.md.
Feature: Trade compliance advice
  The Management Team's compliance owner and Product Teams are advised on the sanctions and export-control constraints that apply.

  Scenario: A team is advised which sanctions and export-control constraints apply
    Given a Product Team or the Management Team's Compliance has asked which trade constraints apply to a product, a customer or a deal
    And the third-party expert service has given its advice
    When the Regulatory advisor has approved the advice
    Then the one who asked is told which sanctions and export-control constraints apply, and why
    And each constraint names the jurisdiction it comes from

  Scenario: Advice reaches the one who asked only after the Regulatory advisor has approved it
    Given the third-party expert service has given its advice
    And the Regulatory advisor has not approved it
    When the one who asked looks for the advice
    Then no advice has been passed on

  @proposed
  Scenario: The Product Team classifies its own product
    Given a member of a Product Team has asked how to classify its product
    When the Regulatory advisor has approved the advice
    Then the Product Team has advice on how to classify the product, naming the product and the programme version it was given against
    And the classification is the Product Team's own, and Compliance records it as given

  Scenario: Trade advice on a contract is given only where Contract support sees a trade question
    Given a contract is being prepared for signature
    When Contract support sees no trade question in it
    Then no trade advice is asked for that contract
    And sanctions screening, where the contract needs it, follows Compliance's programme

  Scenario: The programme and the screening stay with Compliance
    Given a Product Team has asked what the constraints mean for a customer or a deal
    When the Regulatory advisor has approved the advice
    Then the advice neither screens the customer nor decides the result of a screening
    And the trade-compliance programme and the screening stay with the Management Team's Compliance

  Scenario: The trade-compliance terms a contract must carry reach Contract support
    Given the approved advice names trade-compliance terms a contract must carry
    When the contract is to be drafted
    Then Contract support knows which trade-compliance terms the contract must carry
