# id: mgmt:catalog/specification/corrective-outcome-decisions
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/corrective-outcome-decisions
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Employment & separation; Governance; Decisions
#          from review: employee relations; the outcome of a complaint about a Management Team member),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/payroll-run stage 2;
#          mgmt:journey/wage-complaint stages 4 and 5; mgmt:journey/conduct-complaint stage 5;
#          mgmt:journey/termination stage 1),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-21),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-049; R-02)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# "C-level executive" means one of the C-level executives (to start, the CEO and the CTO) (mgmt4-049).
# Not covered, because undecided: which outcomes exist and on what grounds; what a correction of pay holds
# and by when it is paid; what the people concerned and the team are told; a challenge to an outcome; how a
# board decision about a C-level executive is applied.
# See Open questions in capabilities/corrective-outcome-decisions.md.
Feature: Corrective outcome decisions

  # Fourth open register, R-02 (The Board, 11 December 2026)
  Scenario: The CEO and the CTO decide when every holder of the deciding role is named in the complaint
    Given a complaint has been investigated and its findings are recorded
    And every holder of the Employment and separation officer role is named in the complaint
    When the outcome is to be decided
    Then no holder of that role decides it
    And the CEO and the CTO decide the outcome jointly
    And the board decides it where either the CEO or the CTO is named

  @proposed
  Scenario: The outcome of an investigated complaint is decided by a person and recorded
    Given a complaint has been investigated and its findings are recorded
    When the outcome is decided
    Then the outcome is decided by a person and not by an AI agent
    And the outcome is recorded in Employment & separation
    And protection and support for the person who raised the complaint continue in Organizational well-being

  Scenario: The investigator does not decide the outcome
    Given a complaint has been investigated and its findings are recorded
    When the outcome is decided
    Then the person who decides it is not the person who investigated the complaint

  Scenario: An upheld wage complaint leads to a correction of pay in a pay run
    Given an employee's wage complaint has been investigated against time and pay records
    And the complaint is upheld
    When the outcome is applied
    Then the correction of pay is passed to Payroll & benefits
    And the correction is collected for a pay run
    And the outcome decision itself calculates no pay and pays nothing

  Scenario: An outcome short of termination never ends employment
    Given a complaint has been investigated and its findings are recorded
    When the findings may warrant ending the person's employment
    Then the case is referred for a termination decision
    And no employment is ended by a corrective outcome

  Scenario: The outcome of a complaint about a Management Team member below C-level is decided by the C-level executives
    Given a complaint about a Management Team member below C-level has been investigated
    When the outcome is decided
    Then the C-level executives decide the outcome
    And the Employee relations investigator does not decide it

  Scenario: The outcome of a complaint about a C-level executive is decided by the board
    Given a complaint about a C-level executive has been investigated by an external investigator managed by the board
    When the outcome is decided
    Then the board decides the outcome

  # open register-2 mgmt2-033 (with mgmt2-022 and mgmt2-032)
  Scenario: Findings of an outside fraud investigation are acted on without re-investigating
    Given an outside investigation of suspected fraud implicating someone in Accounting & financial reporting has closed
    And the findings that concern an employee have been passed from Compliance to Employment & separation
    When the conduct outcome is decided
    Then an outcome short of termination is decided in Employment & separation on those findings, or the case is referred to the Management Team's reserved termination decision
    And the same facts are not re-investigated in Human Resources
    And the outside investigator is not instructed or joined from Human Resources
    And the outside investigator decides nothing about employment

  # Confirmation 20; Q-025 (second confirmation cycle, 10 December 2026)
  Scenario: Findings of the main-branch fraud investigation are acted on without re-investigating
    Given an investigation of suspected fraud in which nobody in Accounting & financial reporting is implicated has closed
    And the findings that concern an employee have been passed from Accounting & financial reporting to Employment & separation
    When the conduct outcome is decided
    Then an outcome short of termination is decided in Employment & separation on those findings, or the case is referred to the Management Team's reserved termination decision
    And the same facts are not re-investigated in Human Resources

  # Third open register, R-21 (The Board, 10 December 2026)
  Scenario: The Employment and separation officer decides an outcome it did not investigate and is not named in
    Given a complaint not about a Management Team member has been investigated and its findings are recorded
    And the Employment and separation officer neither investigated it nor is named in it
    When the outcome is decided
    Then the Employment and separation officer decides it
    And the outcome is recorded in Employment & separation
