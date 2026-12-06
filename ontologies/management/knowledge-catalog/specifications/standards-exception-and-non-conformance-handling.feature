# id: mgmt:catalog/specification/standards-exception-and-non-conformance-handling
# status: draft
# steward: TBD
# capability: mgmt:capability/standards-exception-and-non-conformance-handling
# sources: ontologies/management/domain-models/domain-map.md (Standards; Decisions from review, retirement and exceptions),
#          ontologies/management/domain-models/context-map.md (Product Teams to Standards, exception requests; Technical
#          Team to Standards, advice), ontologies/management/knowledge-graph/graph.yaml (description, relates_to edges)
# Not covered, because undecided: what follows an uncorrected shortfall; exceptions to a standard that embeds a
# security policy or a legal obligation; conditions, end dates and review of exceptions; requests from teams other
# than Product Teams; the hand-over of risk to Enterprise risk.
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
    Given a pipeline check, an audit, a review or a team reports that a product or service does not meet an approved standard
    When the shortfall is received in Standards
    Then it is assessed with the Technical Team's advice on its technical effect
    And nothing follows from it in Standards until that advice is in
