# id: mgmt:catalog/specification/disclosure-policy
# status: draft
# steward: TBD
# capability: mgmt:capability/disclosure-policy
# sources: ontologies/management/domain-models/domain-map.md (Governance; Existing investor relations),
#          ontologies/management/domain-models/context-map.md (sections 1, 2 and 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: the content of the policy; which material must pass the gate; how the two
# halves of the gate combine; who decides the policy; material that left without passing the gate.
# See Open questions in capabilities/disclosure-policy.md.
Feature: Disclosure policy

  Scenario: Material cleared under the disclosure policy may leave the company
    Given a disclosure policy is in force
    And material for an outside audience has been brought to the disclosure gate
    When the material is cleared under the disclosure policy
    Then Governance's half of the disclosure gate is passed for that material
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
    When Existing investor relations prepares a report to investors
    Then the report says only what the disclosure policy allows to be said to investors

  Scenario: A draft is not the disclosure policy
    Given a change to the disclosure policy has been drafted
    And no person has decided it
    When material is checked at the disclosure gate
    Then the material is checked against the disclosure policy in force, not the draft
