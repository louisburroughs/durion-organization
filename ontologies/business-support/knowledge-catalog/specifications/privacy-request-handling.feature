# id: bss:catalog/specification/privacy-request-handling
# status: accepted
# version: 1.0.0
# steward: bss:role/privacy-officer
# capability: bss:capability/privacy-request-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Privacy & data protection; Decisions
#          from review, how far legal holds and the retention schedule reach),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, who leads when a
#          government agency opens an inquiry or audit), ontologies/business-support/domain-models/
#          journey-map.md (Notifying a personal data breach, stage 6; Answering an individual's request
#          about their personal data, stages 4 to 6 and outcome), graph node
#          bss:capability/privacy-request-handling (description, mode, mode reason, edges, candidate)
# rules: mgmt:catalog/policy/compliance-leads-every-government-inquiry,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Scope: supplying facts and records for an authority's inquiry after a breach
# (bss:journey/personal-data-breach-notification, stage 6), and, as far as the sources reach, a person's request.
# Not covered, because undecided: requests about data
# held for a business customer; which law applies; how facts reach Compliance and actions reach holders in
# other teams. No scenario states a law. See Open questions in capabilities/privacy-request-handling.md.
Feature: Privacy request handling

  Scenario: An authority's inquiry is led from Compliance and Privacy & data protection supplies the facts
    Given a data protection authority's inquiry is led from Compliance
    When Compliance asks for the facts and records about the privacy matter
    Then they are supplied to Compliance from Privacy & data protection
    And Compliance remains the single point of contact with the authority
    And no answer goes to the authority from Privacy & data protection

  @proposed
  Scenario: Nothing about a person is released until the Privacy officer approves it
    Given the facts and records for an inquiry, or a response to a person, have been found and drafted with AI
    When they would release personal data
    Then nothing is released until the Privacy officer has approved it

  Scenario: Retained records are retrieved by the Records manager
    Given an inquiry or a person's request needs records kept under the retention schedule
    When the records are to be retrieved
    Then the Records manager retrieves them

  Scenario: A person's request is answered and what was done is recorded
    Given a person has asked about their personal data
    And the data has been found
    When the Privacy officer has approved the response and any correction or deletion
    Then whoever holds the data carries out the correction or deletion
    And the person is answered
    And what was done is recorded

  Scenario: Data under a legal hold is not deleted
    Given a person asks for their personal data to be deleted
    And a legal hold covers the records that hold it
    When the request is checked against legal holds
    Then the records are not deleted while the hold applies
