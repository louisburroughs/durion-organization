# id: mgmt:catalog/specification/complainant-protection-and-support
# status: accepted
# version: 1.0.0
# steward: mgmt:role/well-being-and-safety-coordinator
# capability: mgmt:capability/complainant-protection-and-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Organizational well-being; Decisions from review:
#          employee relations; complaints about Management Team members),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/management-member-complaint stage 2;
#          mgmt:journey/conduct-complaint stages 3 and 6),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
# rules: mgmt:catalog/policy/people-risk-reported-in-aggregate-only
# Not covered, because undecided: which protection and support measures exist; when protection ends; how a
# complainant reaches Organizational well-being from Governance; who protects when the protecting role is
# named in the complaint; a concern of adverse treatment; witnesses. See Open questions in
# capabilities/complainant-protection-and-support.md.
Feature: Complainant protection and support

  @proposed
  Scenario: A person takes up protection and support for the person who raised a complaint
    Given a complaint has been received
    And the person who raised it has been handed over for protection and support
    When protection and support are taken up
    Then a person, not an AI agent, takes them up
    And the record that they were taken up is kept in Organizational well-being

  Scenario: Protection starts once, at intake
    Given a former employee, an applicant or a contractor has raised a complaint
    When the complaint is received at intake
    Then protection is taken up from intake
    And it is not started again when an investigation opens

  Scenario: The person who raised a complaint about a Management Team member is protected in Organizational well-being
    Given a complaint about a Management Team member has been received in Governance
    When the person who raised it needs protection and support
    Then protection and support are taken up in Organizational well-being
    And the complaint itself is not investigated or decided in Organizational well-being

  Scenario: Protection and support continue after the outcome is reached
    Given protection and support have been taken up for the person who raised a complaint
    When Organizational well-being is told that an outcome has been reached
    Then protection and support are followed up after the outcome
    And the outcome is not decided or changed in Organizational well-being

  Scenario: Nothing about an individual complainant leaves Human Resources
    Given protection and support have been taken up for the person who raised a complaint
    When a team, another domain or Enterprise risk asks about the complainant's protection
    Then nothing about the individual is returned
    And Enterprise risk receives people-risk signals only in aggregate
