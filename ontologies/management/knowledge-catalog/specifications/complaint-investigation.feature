# id: mgmt:catalog/specification/complaint-investigation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employee-relations-investigator
# capability: mgmt:capability/complaint-investigation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Employment & separation; Governance; Decisions
#          from review: employee relations; investigating a complaint about a Management Team member; nobody
#          investigates a complaint about themselves; who decides the outcome; the code of conduct),
#          ontologies/management/domain-models/context-map.md (Governance to Employment & separation),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/management-member-complaint stages
#          3 to 5; mgmt:journey/conduct-complaint stage 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 11),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-049; R-02)
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
# "C-level executive" means one of the C-level executives (to start, the CEO and the CTO) (mgmt4-049).
# Not covered, because undecided: how findings reach the
# C-level executives; how employment rules reach the investigation from Compliance; a payroll administrator's
# own work in question; what the people concerned are told; what an investigation must contain and how long
# it takes. See Open questions in capabilities/complaint-investigation.md.
Feature: Complaint investigation

  Scenario: The Management Team is told only that cover is needed
    Given a complaint about a Management Team member is being investigated in Employment & separation
    When the Management Team is to reallocate responsibilities or plan work
    Then it is told only that the member's responsibilities need cover for a time
    And it is told nothing of the complaint

  Scenario: A complaint about a Management Team member below C-level is investigated in Employment & separation
    Given a complaint about a Management Team member below C-level has been received in Governance
    And it has been passed on from Governance for investigation
    When the complaint is investigated
    Then it is investigated in Employment & separation
    And the investigation findings, including whether the complaint is upheld, are recorded there
    And the findings are for the C-level executives to decide the outcome
    And the investigation does not decide the outcome

  Scenario: A complaint about a C-level executive is not investigated in Employment & separation
    Given a complaint about a C-level executive
    When an investigation is asked for
    Then it is not investigated in Employment & separation
    And it is investigated by an external investigator managed by the board

  Scenario: Nobody investigates a complaint about themselves
    Given a complaint has been passed on for investigation
    And the person who would investigate it is the person the complaint is about
    When the investigation is to start
    Then that person does not investigate it

  # Fourth open register, R-02 (The Board, 11 December 2026)
  Scenario: An outside investigator investigates when every holder of the investigator role is named
    Given a complaint has been passed on for investigation
    And every holder of the Employee relations investigator role is named in it
    When the investigation is to start
    Then no holder of the role investigates it
    And an outside employee relations investigator engaged through Procurement investigates it
    And the outside investigator reports only to the deciding role
    And the CEO and the CTO decide the outcome jointly, or the board where either of them is named

  Scenario: Conduct is measured against the code of conduct Governance sets
    Given a conduct complaint is being investigated
    When conduct is measured
    Then it is measured against the code of conduct in force that Governance sets
    And no other text is used as if it were the code

  @proposed
  Scenario: A person makes the findings, with AI help only in organising evidence and drafting the record
    Given a complaint is being investigated
    When the findings are recorded
    Then a person has made and confirmed the findings
    And an AI agent has at most organised evidence and drafted the record in a session that person drives
    And nothing about the individuals concerned leaves Human Resources except for the decision on the outcome
