# id: mgmt:catalog/specification/governance-report-handling
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employee-relations-investigator
# capability: mgmt:capability/governance-report-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Employment & separation; Governance; Decisions
#          from review: who handles a complaint about a Management Team member; who decides the outcome;
#          nobody investigates a complaint about themselves),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/governance-report-handling),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
# rules: mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance,
#        mgmt:catalog/policy/people-risk-reported-in-aggregate-only
# Not covered, because undecided: by which route a report about a C-level executive reaches the board; how
# findings reach the C-level executives; who decides a report about Governance as a function; a report about
# the code of conduct itself. See Open questions in capabilities/governance-report-handling.md.
Feature: Governance report handling

  Scenario: A report about Governance is received in Human Resources, not in Governance
    Given someone reports a concern about Governance
    When the report is received
    Then it is received in Employment & separation
    And it is not received, investigated or decided in Governance

  Scenario: A complaint about a member of Governance is received here as a report about Governance
    Given someone raises a complaint about a member of Governance
    When it is received
    Then it is received in Employment & separation as a report about Governance
    And the person reporting is handed over for protection in Organizational well-being at intake

  Scenario: The outcome is decided by someone other than the investigator
    Given a report about Governance not concerning a C-level executive has been investigated
    When the outcome is decided
    Then the person who decides it is not the person who investigated it

  Scenario: A report about a C-level executive is left to the board
    Given a report about Governance concerns a C-level executive
    When the route of the report is settled
    Then it is not investigated in Employment & separation
    And it is for the external investigator the board manages, and for the board to decide

  Scenario: A report not about a C-level executive is investigated by someone who is not its subject
    Given a report about Governance does not concern a C-level executive
    And the person who would investigate it is not the person it concerns
    When the report is passed on for investigation
    Then it is investigated in Employment & separation
    And the person reporting is handed over for protection and support in Organizational well-being

  Scenario: The findings go to whoever decides, and decide nothing themselves
    Given the investigation findings on a report about a Management Team member below C-level are recorded
    When the findings are passed on
    Then they are for the C-level executives to decide the outcome
    And nothing about the individuals concerned leaves Human Resources except for that decision

  @proposed
  Scenario: A person handles the report, with AI help only for the record
    Given a report about Governance is being handled
    When it is received, routed or passed on
    Then a person has done so
    And an AI agent has at most helped prepare the record in a session that person drives
