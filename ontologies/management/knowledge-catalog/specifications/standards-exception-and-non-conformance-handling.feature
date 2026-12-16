# id: mgmt:catalog/specification/standards-exception-and-non-conformance-handling
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/standards-exception-and-non-conformance-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Standards; Decisions from review, retirement and exceptions),
#          ontologies/management/domain-models/context-map.md (Product Teams to Standards, exception requests; Technical
#          Team to Standards, advice), ontologies/management/knowledge-graph/graph.yaml (description, relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-068),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-054)
# Not covered, because undecided: the maximum length of an exception and the review interval (policy content);
# requests from teams other than Product Teams.
# See Open questions in capabilities/standards-exception-and-non-conformance-handling.md.
Feature: Standards exception and non-conformance handling

  Scenario: A team's request for an exception is decided in Standards after the Technical Team's advice
    Given a Product Team has asked Standards for an exception to an approved standard
    And the Technical Team has given its advice on the request
    When the Standards steward decides the request
    Then the exception is granted or refused
    And the team is told the decision

  Scenario: No exception is decided before the Technical Team's advice
    Given a Product Team has asked Standards for an exception to an approved standard
    And the Technical Team has not yet given its advice
    When a decision on the request is sought
    Then the request is not decided

  Scenario: A team does not grant itself an exception
    Given a Product Team wants to depart from an approved standard
    When it has no decision from Standards granting an exception
    Then the approved standard still applies to the team's product

  Scenario: A reported shortfall is assessed with the Technical Team's advice before anything is decided
    Given a check, an audit, a review or a team reports that a product or service does not meet an approved standard
    When the shortfall is received in Standards
    Then it is assessed with the Technical Team's advice on its technical effect
    And nothing follows from it in Standards until that advice is in

  Scenario: A team that cannot meet a standard asks for an exception and the standard applies meanwhile
    Given a team cannot meet an approved standard
    When it asks Standards for an exception
    Then the risk is entered in the enterprise risk register
    And the standard applies until Standards grants an exception
    And nothing is imposed on the team as a gate

  Scenario: Checks are offered, not forced
    Given a check against an approved standard is available
    When a team chooses whether to run it in its pipeline
    Then the check is offered to the team
    And it is not forced into the team's pipeline

  Scenario: A shortfall against a security policy goes to Security policy & risk
    Given a team cannot meet a Business Support security policy that an approved standard carries
    When it asks for an exception
    Then the request is for Business Support's Security policy & risk
    And Standards does not decide it

  Scenario: The exceptions register is the record Standards keeps
    Given Standards has decided a team's request for an exception, granted or declined
    When the decision is recorded
    Then it is recorded in Standards with its reasons, as the exceptions register
    And Enterprise risk's register holds only the risk entry the exception creates

  Scenario: A granted exception records its conditions, an end date and a review at lapse
    Given Standards grants a team's request for an exception after the Technical Team's advice
    When the decision is recorded
    Then it records the exception's conditions, or "none beyond the stated scope"
    And it records an end date
    And it records a review at lapse
    And no exception is open-ended

  Scenario: At lapse an exception ends unless renewed
    Given a granted exception reaches its end date
    When the review at lapse is recorded
    Then the exception ends, unless it is renewed or the review turns it into a change to the standard
    And Enterprise risk's risk entry for the exception is closed or reassessed with it
    And the team is told the outcome

  Scenario: A legal obligation cannot be excepted
    Given a team cannot meet a legal obligation that an approved standard carries
    When it asks for an exception
    Then no exception is granted

  Scenario: A failed ontology check is a non-conformance only where a standard requires it
    Given a packaged ontology check has failed or a catalog entry is stale
    When it is reported to Standards as a shortfall
    Then it is handled as a non-conformance only if an approved standard requires the check
    And otherwise it is a finding the Product Team weighs

  Scenario: Certification findings go to Compliance
    Given a certification audit has findings
    When the findings are to be followed up
    Then they go to Compliance
    And they are not handled as a shortfall in Standards
