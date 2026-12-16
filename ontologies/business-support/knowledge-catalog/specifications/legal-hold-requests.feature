# id: bss:catalog/specification/legal-hold-requests
# status: accepted
# version: 1.0.0
# steward: bss:role/legal-hold-requester
# capability: bss:capability/legal-hold-requests
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Decisions from review, who may
#          request a legal hold, how far legal holds reach, legal advice from a third-party expert
#          service),
#          ontologies/business-support/domain-models/context-map.md (Regulatory & compliance advisory
#          to Records management & retention, Legal hold requests),
#          graph node bss:capability/legal-hold-requests (description, mode reason and relates_to
#          edges); bss:journey/legal-hold, stage 1,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (R-01, C-06)
# rules: bss:catalog/policy/who-may-request-a-legal-hold,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        bss:catalog/policy/legal-advice-from-third-party-expert-service
# Not covered, because undecided: what a request must contain; how the requester learns where records
# are held; what counts as urgent; what the law requires to be preserved. See Open questions in
# capabilities/legal-hold-requests.md.
Feature: Legal hold requests

  Scenario: What a hold must cover is the outside service's judgement, approved before the request goes
    Given a matter the Legal domain advises on makes records likely to be needed as evidence
    And the third-party expert service has said which records, systems and people a hold must cover
    When the Legal hold requester approves the request
    Then the legal hold request goes to Records management & retention
    And no request goes before that approval

  Scenario: The Legal domain requests its own hold directly
    Given the Legal domain needs records preserved for a matter
    When the Legal hold requester's approved request reaches Records management & retention
    Then it is received as a legal hold request
    And no agreement from Disputes & claims or Compliance was needed to make it

  Scenario: Disputes & claims and Compliance request their own holds, not through Legal
    Given Disputes & claims or Compliance needs records preserved
    When it asks the Legal domain to request the hold for it
    Then no legal hold request is made by the Legal domain on its behalf
    And it requests the hold directly from Records management & retention

  Scenario: A legal hold request preserves nothing itself
    Given the Legal domain's legal hold request has been received
    When the request is handled
    Then whether and what is placed is decided in Records management & retention
    And disposal is suspended by whoever holds the records the hold covers
    And no record is preserved, kept or disposed of in Regulatory & compliance advisory

  Scenario: The Legal domain asks for its hold to be lifted when the matter ends
    Given a legal hold the Legal domain requested is in place
    And the matter it serves has ended
    When the Legal hold requester approves the request to lift it
    Then the request to lift the hold goes to Records management & retention
    And the hold stays in place until the Records manager approves the release

  Scenario: The Legal domain asks to lift only the holds it placed
    Given a legal hold placed at the request of Disputes & claims or Compliance is in place
    When the Legal domain is asked to request that the hold be lifted
    Then no request to lift it is made by the Legal domain
    And only the requester that placed the hold may ask for it to be lifted

  Scenario: An urgent hold is requested before the outside service's view and confirmed after
    Given records the Legal domain needs preserved are at risk before the third-party expert service can give its view
    When the Legal hold requester approves an urgent request
    Then the legal hold request goes to Records management & retention without the service's view
    And the hold is confirmed, or its cover corrected, once the service has given its view

  # The Board, fourth open register, R-01 (mgmt4-073) and C-06, 11 December 2026; draft.
  Scenario: A hold on finance records carries the Compliance officer's judgement
    Given a matter the Legal domain advises on needs finance records preserved
    When the Legal domain prepares its legal hold request
    Then it first asks the Compliance officer whether Accounting may be implicated
    And the Compliance officer's judgement is recorded in the hold request
    And the Legal domain does not judge it itself

  Scenario: A hold request on finance records without the Compliance officer's judgement does not go
    Given a legal hold request on finance records with no Compliance officer's judgement recorded in it
    When the Legal hold requester would approve it
    Then nothing reaches Records management & retention
    And the Legal domain asks the Compliance officer first
