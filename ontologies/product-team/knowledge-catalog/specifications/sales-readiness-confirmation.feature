# id: pt:catalog/specification/sales-readiness-confirmation
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/sales-readiness-confirmation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5 and 10),
#          pt:catalog/contract/product-launch-coordination, pt:catalog/contract/billing-service-configuration,
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-51, pt3-056),
#          ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 18)
# Not covered, because undecided: how a launch that does not sell is recognised (a Proposal only, pt2-030 part 3).
#          See Open questions in capabilities/sales-readiness-confirmation.md.
# Settled: the sales minimum list (P-51, pt3-056); the Account executive confirms (open register CONFIRMATIONS, point 18).
Feature: Sales readiness confirmation
  Confirming explicitly that sales is ready to sell a release, as one area of a launch's readiness.

  Scenario: Sales readiness is confirmed once the billing hand-over is accepted
    Given a launch that sells has been taken in
    And the team has agreed the plans and prices for the release
    And the hand-over of the agreed prices and plans has been accepted in Revenue collection & billing operations
    When the Account executive confirms that sales is ready
    Then sales readiness is recorded as confirmed
    And it is passed to Product launch coordination

  Scenario: Sales readiness is not confirmed before the billing hand-over is accepted
    Given a launch that sells has been taken in
    And the hand-over of the agreed prices and plans has not been accepted in Revenue collection & billing operations
    When sales readiness is to be confirmed
    Then it is not confirmed
    And the launch's readiness is not recorded as confirmed in every area

  Scenario: The acceptance of the hand-over is read from Agreed price and plan handover
    Given a launch that sells has been taken in
    And the acceptance of the hand-over has come back from Revenue collection & billing operations to Agreed price and plan handover
    When the Account executive checks the conditions for sales readiness
    Then the acceptance is read from Agreed price and plan handover
    And a hand-over returned with reasons is not taken as accepted
    And the acceptance is not a re-check of the price

  Scenario: Nobody else confirms sales readiness
    Given a launch has been taken in
    When sales readiness would be recorded in Marketing, or by an AI agent, on sales' behalf
    Then it is not recorded
    And only the Account executive's explicit confirmation stands

  Scenario: Sales is not ready and the team decides
    Given sales has recorded that it is not ready for a launch
    When the team decides by consensus whether to wait or to go without sales
    Then the launch waits, unless the team has decided to go without it

  Scenario: Sales readiness is confirmed only when the sales minimum list is met
    Given a launch that sells has been taken in
    And the sales minimum list is: the billing hand-over is accepted, standard terms are available, the sales roles are briefed, and for new markets abroad the trade-screening route is in place
    When an item on the list, or an item the team added for this launch, is not met
    Then sales readiness is not confirmed
    And nothing on the list makes another area a gate on the launch
