# id: mgmt:catalog/specification/enterprise-risk-register
# status: draft
# steward: TBD
# capability: mgmt:capability/enterprise-risk-register
# sources: ontologies/management/domain-models/domain-map.md (Enterprise risk; Organizational well-being;
#          Decisions from review on the customer data loss report and AI agents' risk),
#          ontologies/management/domain-models/context-map.md (All domains to Risk & Compliance),
#          ontologies/management/knowledge-graph/graph.yaml
# rules: none in the catalog; the context-map pattern and the decisions above
# Not covered, because undecided: the enterprise risk taxonomy itself; what the review afterwards tests and
# what happens to an entry found wrong; a report over a link no context map records; risk signals passed out
# to the portfolio review.
# See Open questions in capabilities/enterprise-risk-register.md.
Feature: Enterprise risk register

  Scenario: A risk reported in a domain's own terms is recorded in the enterprise risk taxonomy
    Given a domain or team reports a risk in its own terms
    When the report is taken into the enterprise risk register
    Then the risk is recorded in the enterprise risk taxonomy
    And the report is kept as the domain or team gave it
    And the domain or team has not had to adopt the risk taxonomy

  Scenario: What was recorded is reviewed afterwards by the Enterprise risk officer
    Given a reported risk has been recorded in the register
    When the Enterprise risk officer reviews the register
    Then the entry is shown as reviewed

  Scenario: People risk is recorded in aggregate only
    Given people risk is reported to Enterprise risk
    When the report holds a fact about one person
    Then nothing about that person is recorded in the register

  Scenario: A Product Team's report of its own AI agents' risk is recorded as its other product risk is
    Given a Product Team reports the risk from its own AI agents
    When the report is taken into the enterprise risk register
    Then the risk is recorded in the enterprise risk taxonomy
    And the risk stays the Product Team's to report

  Scenario: A Product Team's report after customer data loss without a security breach is recorded
    Given a Product Team has lost or corrupted customer data without a security breach
    And the team reports the actions it has taken
    When the report is taken into the enterprise risk register
    Then the event and the actions taken are in the register
