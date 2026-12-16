# id: bss:catalog/specification/service-catalog-publication
# status: accepted
# version: 1.0.0
# steward: bss:role/service-catalog-owner
# capability: bss:capability/service-catalog-publication
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Scope decisions, Funding),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2; section 2,
#          Service Management to Product Teams; section 4, Product Teams),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and mode)
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6;
#          People Enablement 5; Coaching & Advice 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-056),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-036, option A:
#          K-01 facilitation, then the Management Team's own route E-1; E-2 does not apply)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging
# Covers keeping a service's listing, with the decided cases: the people-practice service (People
# Enablement 5), the Coaching & Advice services (Coaching & Advice 4), the Technical Team's services
# (Shared Operations 10) and a change the agreement owner does not accept (Service Management 6).
# Not covered, because undecided: how teams are told of a change to the catalog; a declined catalog
# change beyond the draft not standing. The Technical party is settled: Packaging & dissemination,
# through tech:capability/technical-service-offering as the single contact point (bss2-056).
# See Open questions in capabilities/service-catalog-publication.md.
Feature: Service catalog publication

  Scenario: A listing is brought up to date once the change is approved
    Given a listed service has changed
    And a catalog change has been drafted for its listing
    When the Service catalog owner approves the catalog change
    Then the published service catalog shows the listing as changed
    And the listing says what the service is and how to request it
    And every team finds it in the one service catalog

  @proposed
  Scenario: A catalog change that is not approved is not published
    Given a catalog change has been drafted for a listing
    And the Service catalog owner has not approved it
    When a team looks for the service in the service catalog
    Then the team finds the catalog as it was last published
    And the drafted catalog change is not shown to any team

  Scenario: The catalog lists the service and does not hold the materials
    Given a new release of the people-practice materials has been published in People-practice training & materials
    And the people-practice service itself has not changed
    When a team looks for the people-practice service in the service catalog
    Then the listing of the people-practice service is as it was
    And the people-practice materials are not held, published or versioned in the service catalog

  Scenario: Finding a listed service needs no approval and carries no charge
    Given the people-practice service is listed in the published service catalog
    When a team finds the service in the service catalog
    Then the team needs nobody's approval to use what the listing says
    And the listing states no charge to the team

  Scenario: The Coaching & Advice services are listed with their request routes
    When a team looks in the service catalog for help from Coaching & Advice
    Then it finds consensus facilitation, conflict coaching, individual and team coaching, TMLU facilitation and kaizen and gemba walks listed
    And each listing says that a request goes through Service request intake

  Scenario: A Technical Team service is listed under its service agreement
    Given a Technical Team service is under a service agreement to which the Technical Team is a party
    When a team looks in the service catalog
    Then it finds the Technical Team service listed in the same catalog
    And a withdrawal of the service agreement withdraws the listing

  Scenario: A service change or withdrawal not accepted in the service agreements leaves the listing as it is
    Given the Business Support Team has decided by consensus to change or withdraw a listed service
    And the Management Team's agreement owner does not accept the change in the service agreements
    When a team looks for the service in the service catalog
    Then the team finds the listing as it was last published, under the agreement still in force
    And a Coaching & Advice member who has no part in the service helps the two sides reach agreement
    And a change that would move a responsibility assigned by a decision from review goes to the steward first
    And nothing is withdrawn before the steward decides

  Scenario: A service-agreement disagreement that facilitation does not settle takes the Management Team's own route
    Given the Management Team's agreement owner does not accept a change or withdrawal of a listed service
    And a Coaching & Advice member with no part in the service has helped the two sides and they still disagree
    When the disagreement goes on
    Then the matter takes the Management Team's own route: the CEO or the CTO, whose answer is direction, then the board of directors
    And the Management Team does not decide it as a decision that belongs to one team, because it is itself a party
    And the current agreement stays in force and the listing stays as last published until the matter ends
