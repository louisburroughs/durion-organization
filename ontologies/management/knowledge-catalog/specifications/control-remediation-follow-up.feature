# id: mgmt:catalog/specification/control-remediation-follow-up
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/control-remediation-follow-up
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Compliance),
#          ontologies/management/domain-models/context-map.md (Enterprise risk and Compliance, "Obligations;
#          control status"), ontologies/management/domain-models/journey-map.md (control testing cycle,
#          stages 4 and 7), ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 8),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 9),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3; Strategy &
#          Governance 8)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: a fix that is late or not made; a fix that requires a working standard to
# change; how shortfalls arrive from a government inquiry.
# See Open questions in capabilities/control-remediation-follow-up.md.
Feature: Control remediation follow-up

  Scenario: A shortfall that control testing finds is recorded
    Given an approved result of control testing shows that a required control does not work
    When the shortfall is passed to control remediation follow-up
    Then the shortfall is recorded as open against that control

  Scenario: A fix stands once it is agreed with the operating domain and approved
    Given a shortfall is recorded as open
    And a fix has been proposed and the domain that operates the control has agreed to it
    When the Compliance officer approves the fix
    Then the fix stands as the agreed fix for the shortfall

  Scenario: A fix that the operating domain has not agreed does not stand
    Given a shortfall is recorded as open
    And a fix has been proposed that the domain that operates the control has not agreed to
    And the fix does not meet a legal obligation
    When the fix is put forward for approval
    Then the fix does not stand as the agreed fix

  Scenario: A shortfall stays open until the control is retested
    Given an agreed fix has been made by the domain that operates the control
    And the control has not been retested
    When the shortfall is asked about
    Then the shortfall is still open

  Scenario: Open shortfalls show as control status in Enterprise risk
    Given a shortfall is recorded as open
    When control status is taken into Enterprise risk
    Then the open shortfall is part of the control status

  Scenario: A fix that meets a legal obligation binds the operating domain
    Given a shortfall is recorded as open
    And the proposed fix meets a legal obligation
    And the domain that operates the control has not agreed to it
    When the Compliance officer approves the fix
    Then the fix stands as the agreed fix for the shortfall
    And the record shows the legal obligation the fix rests on

  Scenario: A disagreement over a fix that rests on no legal obligation goes to Governance
    Given a shortfall is recorded as open
    And the domain that operates the control and Compliance disagree over a fix that does not meet a legal obligation
    When the disagreement is recorded
    Then the matter goes to Governance
    And no fix stands and the shortfall stays open until Governance has answered

  Scenario: A failed retest keeps the same shortfall open under a revised fix
    Given an agreed fix has been made and the control has been retested
    When the retest shows the control still does not work
    Then the same shortfall stays open
    And a revised fix is proposed for it
    And no new shortfall is opened

  Scenario: A certification finding passed on by Standards is recorded as a shortfall
    Given a certification audit has found a shortfall, or a certification has been refused or lost
    When it is passed from Standards to Compliance
    Then it is recorded as an open shortfall against the control it concerns
    And it is followed to remediation and a retest as any other shortfall
    And the certification body is not dealt with in Compliance
