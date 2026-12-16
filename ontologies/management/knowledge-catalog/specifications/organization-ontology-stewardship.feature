# id: mgmt:catalog/specification/organization-ontology-stewardship
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/organization-ontology-stewardship
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Responsibilities confirmed in
#          review), CLAUDE.md (layer flow; invention rule; working agreements; checks),
#          mgmt:rag/organizational-operating-model (Management ontology and corporate constitution),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
# rules: none in a catalog; the scenarios rest on repository guidance (CLAUDE.md) and the recorded decision.
# Not covered, because undecided: what happens when the checks fail on an approved change; the proposed
# constitution; contradicting decisions.
# See Open questions in capabilities/organization-ontology-stewardship.md.
Feature: Organization ontology stewardship

  Scenario: A recorded decision is carried into the organization ontology
    Given a decision about how Durion is organized is recorded in a domain map's Decisions from review
    And a change that carries the decision and its knock-on effects has been drafted
    When the role holder approves the change
    Then the organization ontology states what the decision says
    And the repository's checks pass

  Scenario: An editorial or generated change becomes authoritative on the Governance rules role's approval
    Given the Durion Product Team has produced an editorial or generated change to the organization ontology
    When the holder of the Governance rules role approves it
    Then the change becomes authoritative

  Scenario: A scope or responsibility change becomes authoritative only on the Management Team's consensus
    Given the Durion Product Team has produced a change to the organization ontology's scope or responsibilities
    And the Management Team has not reached consensus on it
    When the holder of the Governance rules role is asked to approve it
    Then the change does not become authoritative
    And it is taken to the Management Team's consensus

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
