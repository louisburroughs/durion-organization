# id: mgmt:catalog/specification/renewal-and-licence-tracking
# status: draft
# steward: TBD
# capability: mgmt:capability/renewal-and-licence-tracking
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement),
#          ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support),
#          ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 4; Renewing or
#          ending a subscription or licence, stage 3),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's mode and relates_to edges)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Scope: the licence side for a new employee (journey mgmt:journey/workplace-joiner-equipping, stage 4).
# Not covered, because undecided or outside this journey: notice of a coming renewal and how far ahead it
# is given; whether the set-up of software waits for a licence; whether a use is reported directly or read
# from the asset register; release of a leaver's licences.
# See Open questions in capabilities/renewal-and-licence-tracking.md.
Feature: Renewal and licence tracking

  Scenario: The tracking tells whether a licence is available for a new employee's company software
    Given company software that needs a licence is to be set up for a new employee
    When the Workplace technology administrator asks whether a licence is available
    Then the tracking tells whether the corporation holds a licence that is not in use

  Scenario: A licence taken into use is counted as in use
    Given the corporation holds a licence that is not in use
    When the use of that licence for a new employee is reported from Workplace technology & support
    Then the tracking shows the licence as in use

  Scenario: A need for a licence the corporation does not hold is shown for purchase
    Given no licence is available for company software a new employee is to have
    When the need is reported from Workplace technology & support
    Then the tracking shows the need to the Corporate buyer
    And the licence is bought through Procurement, not in Workplace technology & support

  Scenario: The tracking places no order and decides no renewal
    Given a need for a licence is shown, or a renewal is coming
    When the tracking is brought up to date
    Then no order is placed by the tracking
    And no subscription, licence or vendor contract is renewed, renegotiated or ended by the tracking
