# id: mgmt:catalog/specification/trade-compliance-programme
# status: accepted
# version: 1.0.0
# steward: mgmt:role/trade-compliance-officer
# capability: mgmt:capability/trade-compliance-programme
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Compliance; Decisions from review, who owns
#          trade compliance), ontologies/management/domain-models/context-map.md (Product Teams and
#          Compliance; External legal counsel and Compliance), ontologies/product-team/domain-models/journey-map.md
#          (Classifying the product under the trade-compliance programme), ontologies/business-support/
#          domain-models/journey-map.md (Advice on sanctions and export-control constraints),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and provider),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)
# rules: mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
# Not covered, because undecided: which restrictions, parties and transactions the programme covers; what the classification guidance
# contains; whether a programme change obliges teams to reclassify; what happens when counsel does not deliver.
# States no law: the RAG holds no source on sanctions or export controls.
# See Open questions in capabilities/trade-compliance-programme.md.
Feature: Trade-compliance programme

  Scenario: Product Teams have what they need to classify their own product
    Given the Trade compliance officer has decided a version of the trade-compliance programme
    When the version is published
    Then every Product Team can read the programme and its classification guidance
    And the programme says which parties and transactions are screened and against which restrictions

  @proposed
  Scenario: How sanctions and export rules apply to the corporation comes from outside counsel
    Given the Trade compliance officer needs to know how a sanctions or export rule applies to the corporation
    When the question is handed to outside counsel
    And counsel's identification comes back
    Then the identification is recorded in Compliance
    And the programme states only how the rules apply as counsel has identified it

  @proposed
  Scenario: The Trade compliance officer decides every version of the programme
    Given a version of the programme has been drafted with the help of AI
    When the Trade compliance officer has not decided it
    Then the version is not published
    And no Product Team reads it as the programme

  Scenario: Compliance does not classify a team's product
    Given a Product Team asks Compliance to classify its product under the programme
    When the request reaches the Trade compliance officer
    Then nothing is classified in Compliance
    And the team has the classification guidance and may ask the Regulatory advisor of the Business Support Team for advice
    And the classification stays the team's own

  Scenario: A team's classification is held in Compliance for screening
    Given the Product engineer of a Product Team has classified the team's product under the published programme
    When the team hands the classification over to Compliance
    Then the classification is held in Compliance for that product
    And sanctions and export screening can use it

  Scenario: A classification is recorded as given
    Given a team member has handed back the team's classification of its product
    And the hand-back names the product and the programme version it was made under
    When the Trade compliance officer records the classification
    Then it is recorded as given, without review
    And the record names the product and the programme version
