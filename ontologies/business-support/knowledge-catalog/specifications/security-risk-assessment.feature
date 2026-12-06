# id: bss:catalog/specification/security-risk-assessment
# status: draft
# steward: TBD
# capability: bss:capability/security-risk-assessment
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review,
#          "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (section 4, Management Team, "security risk"),
#          ontologies/business-support/domain-models/journey-map.md (Assessing security risk),
#          ontologies/product-team/domain-models/journey-map.md (Contracting an outside service provider, stage 2),
#          ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: the rating scale; who accepts a risk left untreated; what a team must do with a
# recommended treatment; whether an assessment is required before a provider contract is signed; how the result
# reaches a Product Team. See Open questions in capabilities/security-risk-assessment.md.
Feature: Security risk assessment
  Security risks to Durion's data, systems and products are identified and rated, and treatment is recommended.

  Scenario: An assessment is passed on once the Security risk architect has approved it
    Given security risks have been identified and rated for a matter and treatment has been proposed
    When the Security risk architect has reviewed and approved the ratings and the recommended treatment
    Then the approved assessment is passed to whoever owns the matter assessed
    And the rated security risk is passed to Enterprise risk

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
