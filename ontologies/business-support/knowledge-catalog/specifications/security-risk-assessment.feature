# id: bss:catalog/specification/security-risk-assessment
# status: accepted
# version: 1.0.0
# steward: bss:role/security-risk-architect
# capability: bss:capability/security-risk-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review,
#          "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (section 4, Management Team, "security risk"),
#          ontologies/business-support/domain-models/journey-map.md (Assessing security risk),
#          ontologies/product-team/domain-models/journey-map.md (Contracting an outside service provider, stage 2),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11, 12)
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Not covered, because undecided: the rating scale; the risk appetite; whether a rating stops a purchase or a signature;
# whether every provider is assessed; how the result reaches a Product Team. See Open questions in
# capabilities/security-risk-assessment.md.
Feature: Security risk assessment
  Security risks to Durion's data, systems and products are identified and rated, and treatment is recommended.

  Scenario: An assessment is passed on once the Security risk architect has approved it
    Given security risks have been identified and rated for a matter and treatment has been proposed
    When the Security risk architect has reviewed and approved the ratings and the recommended treatment
    Then the approved assessment is passed to whoever owns the matter assessed
    And the rated security risk is passed to Enterprise risk

  @proposed
  Scenario: An assessment that is not approved is relied on by nobody
    Given security risks have been identified and rated for a matter
    And the Security risk architect has not approved the ratings or the recommended treatment
    When a team asks what the security risk of the matter is
    Then the team is given no rating and no recommended treatment from the unapproved assessment
    And nothing from it is passed to Enterprise risk

  Scenario: The security risk of an outside service provider is assessed for the team that will contract it
    Given a Product Team has decided to engage an outside service provider that needs a contract
    And the team has described the service and what of Durion's data, systems or product the provider would touch
    When the security risk the provider would bring has been assessed and the Security risk architect has approved the assessment
    Then the team has the rated risks and the recommended treatment before it negotiates terms
    And no provider has been chosen and no purchase or contract approved or refused by the assessment

  Scenario: A vendor's assessment comes before the team's choice and reaches contract drafting as recommended terms
    Given a team is choosing between vendors for a service
    When the security risk of a vendor is assessed
    Then the approved assessment reaches the team before it chooses
    And its results reach contract drafting as recommended terms
    And the team decides which recommended terms it adopts

  Scenario: A risk left untreated is accepted only by the owning team, within the appetite
    Given an approved assessment recommends treatment for a risk
    When the owning team chooses not to treat it
    Then the team accepts the risk in writing and for a limited time, and the acceptance is recorded in Security policy & risk
    And a risk above the risk appetite is accepted by nobody
