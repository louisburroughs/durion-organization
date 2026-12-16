# id: mgmt:catalog/specification/renewal-and-licence-tracking
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-buyer
# capability: mgmt:capability/renewal-and-licence-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement),
#          ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support),
#          ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 4; Renewing or
#          ending a subscription or licence, stage 3),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's mode and relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13 and 14),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Scope: the licence side for a new employee (journey mgmt:journey/workplace-joiner-equipping, stage 4), and
# the hold on a leaver's licence (Shared Operations 14).
# Not covered, because undecided or outside this journey: notice of a coming renewal and how far ahead it
# is given; whether a use is reported directly or read from the asset register.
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

  Scenario: A missing licence holds the set-up until it is bought
    Given no licence is available for company software in a new employee's standard bundle
    When the need is shown for purchase
    Then a corporate purchase is started for the licence
    And the new employee's set-up waits for it

  Scenario: A leaver's licence is not released before the legal hold check clears
    Given a person who held a licence is leaving
    And the legal hold check has not cleared
    When the licence is to be shown as released
    Then the licence stays shown as in use

  Scenario: A licence release checks holds again when it takes effect
    Given a person who held a licence has left and the legal hold check has cleared
    When the release of the licence takes effect
    Then holds are checked again
    And a hold found then stops the release
