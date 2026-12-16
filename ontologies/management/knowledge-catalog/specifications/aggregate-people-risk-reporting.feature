# id: mgmt:catalog/specification/aggregate-people-risk-reporting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/well-being-and-safety-coordinator
# capability: mgmt:capability/aggregate-people-risk-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Organizational well-being; Enterprise risk),
#          ontologies/management/domain-models/context-map.md (Organizational well-being to Enterprise risk;
#          All domains to Risk & Compliance),
#          ontologies/management/domain-models/journey-map.md (Reporting aggregate people risk),
#          ontologies/management/knowledge-graph/graph.yaml (mode and roles; candidates),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-048)
# rules: mgmt:catalog/policy/people-risk-reported-in-aggregate-only
# Not covered, because undecided: levels of aggregation other than the minimum group size; which signals
# a report must contain and how often it is made; a signal that cannot wait for the cycle; whether
# anything comes back from Enterprise risk.
# See Open questions in capabilities/aggregate-people-risk-reporting.md.
Feature: Aggregate people-risk reporting

  Scenario: An approved aggregate people-risk report reaches Enterprise risk
    Given Enterprise risk's reporting cycle has opened
    And people-risk signals are available in aggregate
    When a people-risk report is compiled from them
    And the Well-being and safety coordinator approves the report
    Then Enterprise risk holds a current aggregate people-risk picture
    And the report holds nothing about one person

  @proposed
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

  # Third open register, P-15 (The Board, 10 December 2026)
  Scenario: A group of fewer than 5 people is not reported
    Given a people-risk report is being compiled
    And one group in it has fewer than 5 people
    When the Well-being and safety coordinator reviews the report
    Then that group is not reported as it stands
    And it is merged with another group or withheld
    And the reason is given to Enterprise risk

  # Fourth open register, mgmt4-048 (settled by consent, 11 December 2026)
  Scenario: The Management Team's people-risk figures are not reported alone while it has fewer than 5 members
    Given the Management Team has fewer than 5 members
    And a people-risk report is being compiled
    When the Management Team's absence, leave, engagement or intent-to-leave figures are taken in
    Then they are not reported for the Management Team alone
    And they are merged first into the corporate group with the Business Support and Technical Teams
    And then into a company-wide total if the corporate group is still under 5
    And they are withheld, with the reason given to Enterprise risk, if the total is still under 5

  Scenario: Role facts are reported at role level and never say why a holder is absent or may leave
    Given a role in the Management Team has only one holder
    When the people-risk report is compiled
    Then the fact that the role has one holder may be reported as role-level risk
    And nothing in the report says why a holder is absent or may leave
