# id: pt:catalog/specification/support-launch-readiness-confirmation
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/support-launch-readiness-confirmation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 10; Go-to-Market 10),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-51: support's minimum list, draft;
#          pt3-046 code 71: the row Marketing → Customer support carries the request and the confirmation back)
# Not covered, because undecided: what "briefed" and "known issues listed" require beyond the minimum list.
# See Open questions in capabilities/support-launch-readiness-confirmation.md.
Feature: Support launch readiness confirmation

  Scenario: Support is confirmed ready when the checks of the minimum list hold
    Given a launch or major release is to reach customers
    And the team has agreed a support service design
    And the help content for the release is published
    And the limits for AI answering are set
    And support has been briefed on the release, the known issues are listed and an escalation route is named
    When the Support specialist confirms readiness
    Then support readiness is confirmed explicitly for the launch

  Scenario: Support is not confirmed while the support service design is not agreed
    Given a launch is to reach customers
    And the team has not agreed a support service design
    When support readiness is to be confirmed
    Then it is not confirmed
    And the reason is recorded as the support service design not agreed

  Scenario: Support is not confirmed while help content is not published
    Given a launch is to reach customers
    And the help content for the release is not published
    When support readiness is to be confirmed
    Then it is not confirmed

  Scenario: Support is not confirmed while the limits for AI are not set
    Given a launch is to reach customers
    And the limits for AI answering are not set
    When support readiness is to be confirmed
    Then it is not confirmed

  Scenario: Support is not confirmed until it is briefed, known issues are listed and an escalation route is named
    Given a launch is to reach customers
    And support has not been briefed on the release, or the known issues are not listed, or no escalation route is named
    When support readiness is to be confirmed
    Then it is not confirmed
    And the reason is recorded

  Scenario: Launch coordination reaches support readiness only through release education readiness
    Given Product launch coordination needs the readiness of support
    When it asks
    Then it asks through the journey Preparing customers and support for a release
    And it does not call this capability directly

  Scenario: The team decides whether to wait or go without a readiness
    Given support readiness is not confirmed
    When the launch is to go ahead
    Then the team decides by consensus whether to wait or go without it
    And this capability does not decide it
