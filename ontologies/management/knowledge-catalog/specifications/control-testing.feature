# id: mgmt:catalog/specification/control-testing
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/control-testing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Compliance; Decisions from review, independent audit),
#          ontologies/management/domain-models/context-map.md (Enterprise risk and Compliance, "Obligations;
#          control status"; External auditors and Compliance, "Control testing"),
#          ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 8),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 9)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: what a test consists of and how often it is made; the statuses a control
# can have; how evidence reaches Compliance from the domain that operates a control; the auditor's testing
# being late; what the outside auditor's testing hands to Compliance as distinct from what it reports to the
# board.
# See Open questions in capabilities/control-testing.md.
Feature: Control testing

  Scenario: A tested control has a known status once the Compliance officer approves the result
    Given a required control is published with the obligation it meets
    And a test of whether the control works has been made and its result drafted
    When the Compliance officer approves the test result
    Then the control has a known control status

  @proposed
  Scenario: A test result that is not approved is not control status
    Given a test result for a required control has been drafted
    And the Compliance officer has not approved it
    When control status is asked for
    Then the drafted result is not given as the control status

  Scenario: Control status is reported back to Enterprise risk
    Given the Compliance officer has approved the test result for a required control
    When the control status is reported
    Then Enterprise risk has the control status for the enterprise risk picture

  Scenario: Testing by the outside auditor is taken in as control testing
    Given Governance has arranged the outside auditor
    And the outside auditor has tested a required control
    When the auditor's result reaches Compliance
    Then the result is recorded as coming from the outside auditor

  Scenario: A shortfall a test finds is passed to remediation follow-up
    Given an approved test result shows that a required control does not work
    When the control status is reported
    Then the shortfall is passed to control remediation follow-up
    And control testing agrees no fix itself

  Scenario: An outside auditor's result stands as given
    Given the outside auditor has tested a required control
    When the auditor's result reaches Compliance
    Then it is recorded as the control status as the auditor gave it
    And it is neither reworked nor put to the Compliance officer's approval

  Scenario: A certification audit is not tested here
    Given a certification audit is being dealt with in Standards
    When the certification audit finds a shortfall, or a certification is refused or lost
    Then no control test is opened for it here
    And the shortfall reaches Compliance from Standards for remediation and a retest
