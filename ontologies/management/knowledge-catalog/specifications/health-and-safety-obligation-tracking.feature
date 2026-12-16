# id: mgmt:catalog/specification/health-and-safety-obligation-tracking
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/health-and-safety-obligation-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Compliance row; Organizational well-being row; Decisions
#          from review, who owns workplace health and safety),
#          ontologies/management/domain-models/context-map.md (Compliance to Organizational well-being, "Health and
#          safety obligations; reporting back"; Risk & Compliance to all domains),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/regulatory-filing, stage 2),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: which states' rules apply; who signs; workers' compensation.
# See Open questions in capabilities/health-and-safety-obligation-tracking.md.
Feature: Health and safety obligation tracking

  Scenario: Health and safety obligations are tracked as Compliance has published them
    Given the health and safety obligations are published in the obligations register
    When they are tracked for the corporation
    Then they are tracked in Compliance as published, with no version of their own
    And they are made known to Organizational well-being, where health and safety is run day to day

  Scenario: The health and safety content of a routine filing comes only from what Organizational well-being has recorded
    Given a routine compliance filing that falls due needs health and safety content
    And Organizational well-being has reported back the incident facts it recorded
    When the health and safety content is gathered
    Then the content is prepared from what was reported back
    And it is supplied for the filing in Compliance
    And nothing Organizational well-being has not recorded is stated

  Scenario: Nothing is reported to an authority until a role holder has approved it
    Given a health and safety report to an authority has been prepared with AI help from the recorded facts
    When the Compliance officer approves the whole filing it goes in, once, in Regulatory filings and inspections
    Then the report is made to the authority from Regulatory filings and inspections
    And the approval is recorded with the tracking of the obligation
    And a prepared report that has not been approved is made to no authority

  Scenario: A health and safety report goes through Regulatory filings and inspections
    Given a health and safety report falls due under a published obligation
    When the report is prepared here
    Then it is supplied to Regulatory filings and inspections as a filing
    And nothing is reported to the authority from here
    And no separate approval of the report is given here

  Scenario: Incident facts that reach Compliance identify no person
    Given Organizational well-being has recorded an incident that names a person
    When its incident facts are reported back to Compliance
    Then they identify no person
    And the named record that law requires stays inside Human Resources, where it is kept and inspected

  Scenario: The day-to-day running of health and safety stays in Organizational well-being
    Given an employee's report of a hazard, an injury or an illness is recorded in Organizational well-being
    When its incident facts are reported back to Compliance
    Then the obligation and the reporting it requires are tracked in Compliance
    And the follow-up of the report and the support for the person stay in Organizational well-being
