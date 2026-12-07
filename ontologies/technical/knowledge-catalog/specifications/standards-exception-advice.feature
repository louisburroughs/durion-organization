# id: tech:catalog/specification/standards-exception-advice
# status: draft
# steward: TBD
# capability: tech:capability/standards-exception-advice
# sources: ontologies/technical/domain-models/domain-map.md (Technical standards; purpose; Decisions from review,
#          "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an
#          exception to one?"), ontologies/technical/domain-models/context-map.md (Management Team, advice on a
#          team's request for an exception), ontologies/management/domain-models/domain-map.md (Standards),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, roles),
#          mgmt:catalog/contract/standards-exception-and-non-conformance-handling,
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
# rules: none in a catalog (see "Rules it depends on" in the entry)
# Not covered, because undecided: advice to a team before it asks Standards; advice on a shortfall not brought
# as a request; requests from teams other than Product Teams; whether the
# requesting team receives the advice; what the advice holds and by when; how the advice is kept for later
# revision; what an exception means for a mandatory change or an ending AI model.
# See Open questions in capabilities/standards-exception-advice.md.
Feature: Standards exception advice

  Scenario: Standards has the Technical Team's advice on the technical effect of a requested exception
    Given a Product Team has asked Standards for an exception to an approved standard
    And the request is in Standards
    When the Standards proposer gives the Technical Team's advice on the technical effect of the requested exception
    Then the Standards steward has the advice
    And the request can be decided in Standards

  Scenario: The advice decides nothing and binds no team
    Given the Standards proposer has given advice on a requested exception
    When Standards has not yet decided the request
    Then the exception is neither granted nor refused by the advice
    And the approved standard still applies to the team's product
    And nothing in the team's product is changed by the advice

  Scenario: An analysis prepared with AI help is not advice until the Standards proposer gives it
    Given an analysis of the effect of a requested exception has been prepared with AI help
    When the Standards proposer has not given advice on the request
    Then Standards has no advice from the Technical Team on the request
    And the request is not decided

  Scenario: No advice is given on a standard that is not approved
    Given a request names a standard that is not an approved, published standard
    When advice on the request is sought
    Then no exception advice is given
    And the unapproved standard does not bind the team

  Scenario: No advice is given on an exception to a security policy or a legal obligation
    Given a team asks for an exception to a Business Support security policy or to a legal obligation
    When advice on the request is sought from Technical standards
    Then no exception advice is given
    And an exception to a security policy is asked of Business Support's Security policy & risk
    And a legal obligation is not excepted
