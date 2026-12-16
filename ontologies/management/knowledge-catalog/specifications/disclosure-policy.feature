# id: mgmt:catalog/specification/disclosure-policy
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/disclosure-policy
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Existing investor relations),
#          ontologies/management/domain-models/context-map.md (sections 1, 2 and 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Decided in Strategy & Governance 10 (ontologies/management/domain-models/decisions-steward-survey.md): one gate, one
# decision with Compliance's check as an input; deal material passes before it leaves; a person's briefing needs nothing more.
# Not covered, because undecided: the content of the policy; which other material must pass the gate;
# material that left without passing the gate.
# See Open questions in capabilities/disclosure-policy.md.
Feature: Disclosure policy

  Scenario: Material cleared under the disclosure policy may leave the company
    Given a disclosure policy is in force
    And material for an outside audience has been brought to the disclosure gate
    When the material is cleared under the disclosure policy
    Then the disclosure gate's one decision clears that material
    And the one who brought the material is told it is cleared

  Scenario: Material that has not passed the disclosure gate does not leave the company
    Given material for an outside audience has been prepared
    And the material has not passed the disclosure gate
    When the material is asked to be released
    Then the material does not leave the company

  Scenario: Internal plans and the portfolio model are not exposed directly
    Given material for an outside audience holds an internal plan or the portfolio model as it stands
    When the material is checked against the disclosure policy
    Then the material is held back with the reason

  Scenario: What is said to investors follows the disclosure policy
    Given a disclosure policy is in force
    When a report to investors is prepared in Existing investor relations
    Then the report says only what the disclosure policy allows to be said to investors

  Scenario: One disclosure gate gives one decision and tells the submitter
    Given material for an outside audience has been brought to the disclosure gate
    And Compliance has checked the material against obligations
    When the disclosure gate decides
    Then Disclosure policy gives one decision, with Compliance's check as an input
    And the one who brought the material is told the decision

  Scenario: Deal material passes the gate before it leaves
    Given material about a deal is to leave the company
    When it has not passed the disclosure gate
    Then the material does not leave the company

  Scenario: A briefing or media answer a person gives needs nothing more
    Given a person gives a briefing or answers the media in their own words
    When no written material is released
    Then no further clearance from Disclosure policy is needed

  Scenario: A draft is not the disclosure policy
    Given a change to the disclosure policy has been drafted
    And no person has decided it
    When material is checked at the disclosure gate
    Then the material is checked against the disclosure policy in force, not the draft
