# id: bss:catalog/specification/signature-routing
# status: draft
# steward: TBD
# capability: bss:capability/signature-routing
# sources: ontologies/business-support/domain-models/domain-map.md (Contract support; Scope decisions, Contract
#          signature; Decisions from review, who sets the limits),
#          ontologies/business-support/domain-models/context-map.md (section 4, Management Team, "contracts above
#          delegated limits"), ontologies/management/domain-models/context-map.md,
#          ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Roles named here are candidate roles from the graph; none is agreed.
# Every scenario assumes a published delegated signature limit. None has a value yet, so none can be run today.
# Not covered, because undecided: who signs within the limits; a contract tested with no limit value; renewals,
# amendments, notices, terminations and assignments; a contract the Management Team returns with reasons; a
# limit that changes before signature. See Open questions in capabilities/signature-routing.md.
Feature: Signature routing
  A contract is checked against the delegated signature limits, and one above them goes to the Management Team for signature.

  Background:
    Given the Management Team has set a delegated signature limit
    And Business Support has published it in the service catalog

  Scenario: A contract above the delegated signature limit goes to the Management Team for signature
    Given a final contract has been prepared for signature
    When the check finds the contract above the delegated signature limit
    Then the contract is sent to the Management Team for signature
    And the team that asked is told that the contract is above the limit

  Scenario: A contract within the delegated signature limit is not sent to the Management Team
    Given a final contract has been prepared for signature
    When the check finds the contract within the delegated signature limit
    Then the contract is not sent to the Management Team
    And the team that asked is told that the contract is signed under the delegated authority

  Scenario: The check compares the contract with the published limit and judges nothing else
    Given a final contract has been prepared for signature
    When the contract is checked against the delegated signature limit
    Then the result says only whether the contract is within the limit or above it
    And whether to enter the deal and on what terms stays with the team that asked

  Scenario: The check and the sending bind nobody
    Given a contract has been sent to the Management Team for signature
    When anyone relies on the result of the check as a signature
    Then nobody is bound by it
    And the contract binds only when a person who may sign it has signed
