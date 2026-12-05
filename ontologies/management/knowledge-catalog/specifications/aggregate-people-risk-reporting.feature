# id: mgmt:catalog/specification/aggregate-people-risk-reporting
# status: draft
# steward: TBD
# capability: mgmt:capability/aggregate-people-risk-reporting
# sources: ontologies/management/domain-models/domain-map.md (Organizational well-being; Enterprise risk),
#          ontologies/management/domain-models/context-map.md (Organizational well-being to Enterprise risk;
#          All domains to Risk & Compliance),
#          ontologies/management/domain-models/journey-map.md (Reporting aggregate people risk),
#          ontologies/management/knowledge-graph/graph.yaml (mode and roles; candidates)
# rules: mgmt:catalog/policy/people-risk-reported-in-aggregate-only
# Not covered, because undecided: the level of aggregation that keeps a person unidentifiable in a small
# group; which signals a report must contain and how often it is made; a signal that cannot wait for the
# cycle; a team's own people-risk signal; whether anything comes back from Enterprise risk.
# See Open questions in capabilities/aggregate-people-risk-reporting.md.
Feature: Aggregate people-risk reporting

  Scenario: An approved aggregate people-risk report reaches Enterprise risk
    Given Enterprise risk's reporting cycle has opened
    And people-risk signals are available in aggregate
    When a people-risk report is compiled from them
    And the Well-being and safety coordinator approves the report
    Then Enterprise risk holds a current aggregate people-risk picture
    And the report holds nothing about one person

  Scenario: Nothing is reported until a person has approved the report
    Given a people-risk report has been compiled
    And the Well-being and safety coordinator has not approved it
    When Enterprise risk collects risk reports from domains and teams
    Then no people-risk report from this compilation has reached Enterprise risk

  Scenario: A report that holds a fact about one person does not leave Human Resources
    Given a people-risk report has been compiled
    And the report holds a fact about one person
    When the Well-being and safety coordinator reviews the report
    Then the report is not approved
    And nothing about that person reaches Enterprise risk

  Scenario: People risk is reported in Human Resources' own terms
    Given an approved people-risk report describes an attrition trend in Human Resources' own terms
    When the report is passed to Enterprise risk
    Then the report is passed as Human Resources gave it
    And Human Resources has not had to adopt the risk taxonomy

  Scenario: A fact about one person is not given to anyone outside Human Resources
    Given an approved people-risk report has reached Enterprise risk
    When the Enterprise risk officer asks for the facts about one person behind a trend
    Then nothing about that person is returned
