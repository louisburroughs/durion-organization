# id: mgmt:catalog/specification/control-remediation-follow-up
# status: draft
# steward: TBD
# capability: mgmt:capability/control-remediation-follow-up
# sources: ontologies/management/domain-models/domain-map.md (Compliance),
#          ontologies/management/domain-models/context-map.md (Enterprise risk and Compliance, "Obligations;
#          control status"), ontologies/management/domain-models/journey-map.md (control testing cycle,
#          stages 4 and 7), ontologies/management/knowledge-graph/graph.yaml
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: the operating domain and Compliance not agreeing on a fix; a fix that is
# late or not made; a retest that shows the control still does not work; a fix that requires a working
# standard to change; how shortfalls arrive from the outside auditor, a certification audit or a
# government inquiry.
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
    When the fix is put forward for approval
    Then the fix does not stand as the agreed fix

  Scenario: A shortfall stays open until the control is retested
    Given an agreed fix has been made by the domain that operates the control
    And the control has not been retested
    When the shortfall is asked about
    Then the shortfall is still open

  Scenario: Open shortfalls show as control status in Enterprise risk
    Given a shortfall is recorded as open
    When Enterprise risk takes in control status
    Then the open shortfall is part of the control status
