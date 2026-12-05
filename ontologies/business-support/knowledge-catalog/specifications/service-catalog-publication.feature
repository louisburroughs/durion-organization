# id: bss:catalog/specification/service-catalog-publication
# status: draft
# steward: TBD
# capability: bss:capability/service-catalog-publication
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Scope decisions, Funding),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2; section 2,
#          Service Management to Product Teams; section 4, Product Teams),
#          ontologies/business-support/domain-models/journey-map.md (Keeping people-practice materials current, stages 4 and 5),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and mode)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging
# Limited to the journey bss:journey/people-practice-materials-upkeep, stage 5.
# Not covered, because undecided: where publishing and versioning the materials themselves sits;
# whether a revision of the materials changes the listing when the service stays the same; how a team
# reaches the released materials from the listing; how teams are told of a change; a declined catalog change.
# See Open questions in capabilities/service-catalog-publication.md.
Feature: Service catalog publication

  Scenario: The listing of the people-practice service is brought up to date once the change is approved
    Given the People-practice trainer has approved a revised release of the people-practice materials
    And a catalog change has been drafted for the listing of the people-practice service
    When the Service catalog owner approves the catalog change
    Then the published service catalog shows the listing as changed
    And the listing says what the service is and how to request it
    And every team finds it in the one service catalog

  Scenario: A catalog change that is not approved is not published
    Given a catalog change has been drafted for the listing of the people-practice service
    And the Service catalog owner has not approved it
    When a team looks for the service in the service catalog
    Then the team finds the catalog as it was last published
    And the drafted catalog change is not shown to any team

  Scenario: The catalog lists the service and does not hold the materials
    Given a revised release of the people-practice materials is current
    When the listing of the people-practice service is brought up to date
    Then the service catalog lists the service
    And the people-practice materials are not held, published or versioned in the service catalog
    And each release of the materials is still approved by the People-practice trainer

  Scenario: Finding a listed service needs no approval and carries no charge
    Given the people-practice service is listed in the published service catalog
    When a team finds the service in the service catalog
    Then the team needs nobody's approval to use what the listing says
    And the listing states no charge to the team
