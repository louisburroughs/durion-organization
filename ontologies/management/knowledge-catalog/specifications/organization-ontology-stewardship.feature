# id: mgmt:catalog/specification/organization-ontology-stewardship
# status: draft
# steward: TBD
# capability: mgmt:capability/organization-ontology-stewardship
# sources: ontologies/management/domain-models/domain-map.md (Governance; Responsibilities confirmed in
#          review), CLAUDE.md (layer flow; invention rule; working agreements; checks),
#          mgmt:rag/organizational-operating-model (Management ontology and corporate constitution)
# rules: none in a catalog; the scenarios rest on repository guidance (CLAUDE.md).
# Not covered, because undecided: who the approving role holder is; what happens when the checks fail
# on an approved change; the proposed constitution; contradicting decisions.
# See Open questions in capabilities/organization-ontology-stewardship.md.
Feature: Organization ontology stewardship

  Scenario: A recorded decision is carried into the organization ontology
    Given a decision about how Durion is organized is recorded in a domain map's Decisions from review
    And a change that carries the decision and its knock-on effects has been drafted
    When the role holder approves the change
    Then the organization ontology states what the decision says
    And the repository's checks pass

  Scenario: A drafted change that is not approved is not in the organization ontology
    Given a change to the organization ontology has been drafted
    And no role holder has approved it
    When the organization ontology is read
    Then the drafted change is not part of it

  Scenario: A proposal is not recorded as a decision
    Given a proposal about how Durion is organized
    And no decision on it is recorded in a Decisions from review table
    When a change is drafted from the proposal
    Then the proposal stays marked as a proposal or a draft
    And it is not stated as a decision

  Scenario: A change that would move a responsibility between teams waits for a decision
    Given a drafted change would move a responsibility from one team to another
    And no recorded decision moves it
    When the change is put forward
    Then the change is not made
    And the question is put to the steward

  Scenario: No personal data is kept in the organization ontology
    Given a drafted change would name a person or hold a fact about a person
    When the change is put forward
    Then the fact is left out of the organization ontology
    And the record stays with the subdomain that holds it
