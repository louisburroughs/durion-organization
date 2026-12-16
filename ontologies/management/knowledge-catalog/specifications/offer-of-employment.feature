# id: mgmt:catalog/specification/offer-of-employment
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/offer-of-employment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Who makes the
#          offer to the person a team has selected: the team or the Management Team?" and "When is
#          employment eligibility verified ...?"),
#          ontologies/product-team/domain-models/domain-map.md (the matching row),
#          ontologies/management/domain-models/context-map.md (Recruiters & candidates and Talent acquisition)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions, mgmt:catalog/policy/published-roles-and-base-pay
# The capability is accepted (approval round 3). The scenarios marked "Order decided" rest on the place of the offer
# (after receipt, before the checks and the approval), decided in the open register (mgmt-094,
# 9 December 2026); the others rest on the recorded decisions.
# Not covered, because undecided: who may make an offer that binds the corporation; what the offer
# states beyond the published role, base pay and conditions; how long it stays open; a selected person
# who does not answer or asks for other terms (a decline is recorded at new-hire intake, C-06); a team that withdraws its selection.
# See Open questions in capabilities/offer-of-employment.md.
Feature: Offer of employment

  Scenario: The offer is made by the Management Team on the team's selection
    Given a Product Team has handed over the person it selected for a published role
    When the offer of employment is made
    Then the offer comes from the corporation as employer
    And the offer is made to the person the team selected
    And the team does not make the offer of employment itself

  Scenario: The offer carries the published role, base pay and conditions of employment
    Given a Product Team has handed over the person it selected for a published role
    When the offer of employment is made
    Then the offer carries that published role
    And the offer carries the published base pay rate for the role
    And the offer carries the published conditions of employment

  Scenario: The offer does not reopen the team's choice
    Given a Product Team has handed over the person it has selected
    When the offer of employment is made
    Then the choice of person remains the team's decision
    And no offer is made to another candidate in the selected person's place

  Scenario: No offer is made without a team's selection
    Given no team has handed over a selection for a person
    Then no offer of employment is made to that person

  Scenario: The acceptance of the offer is reported to intake
    Given an offer of employment has been made to the selected person
    When the person accepts the offer
    Then intake is told that the offer is accepted
    And employment eligibility may be verified from then on

  # Order decided (open register mgmt-094): the offer comes before the checks and the approval.
  Scenario: The offer is conditional on the published conditions of employment
    Given the selected person has accepted an offer of employment
    And a published condition of employment is not met
    When the hire is put forward for approval at intake
    Then the hire is declined on that condition
    And the offer does not lead to an employment agreement

  # Order decided (open register mgmt-094): the offer is not the employment agreement.
  Scenario: An accepted offer does not replace the approval or the agreement
    Given the selected person has accepted an offer of employment
    When the hire has not yet been approved at intake
    Then no employment agreement is prepared
