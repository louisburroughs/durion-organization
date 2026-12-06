# id: mgmt:catalog/specification/insurance-programme-management
# status: draft
# steward: TBD
# capability: mgmt:capability/insurance-programme-management
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Responsibilities
#          confirmed in review, Insurance),
#          ontologies/management/domain-models/context-map.md (section 3, Insurers and Enterprise risk),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stage 4;
#          mgmt:journey/insurance-claim),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Written for one journey (defending a lawsuit or claim). Not covered, because undecided: how much control the
# insurer takes over the defence; who may bind cover; when an insurer must be notified; a claim that is not
# covered; placing and renewing cover; risk surveys.
# See Open questions in capabilities/insurance-programme-management.md.
Feature: Insurance programme management

  Scenario: The insurer is notified of a claim made against the corporation
    Given a claim against the corporation is recorded in Disputes & claims
    And Enterprise risk has been told of the claim
    When the Enterprise risk officer decides that the insurer is notified
    Then the notification of the claim is handed over for the insurer
    And the notification is recorded in Enterprise risk

  Scenario: What the insurer answers is recorded and made known to Disputes & claims
    Given the insurer has been notified of a claim
    When the insurer's answer on the claim comes back
    Then the answer is recorded with the insurance claim
    And the Disputes and claims coordinator is told of it

  Scenario: The insurance claim runs alongside the defence, which stays directed in Disputes & claims
    Given an insurance claim is open for a claim against the corporation
    When the defence of that claim is directed
    Then the insurance claim is handled in Enterprise risk
    And the defence is directed in Disputes & claims, not in Enterprise risk

  Scenario: A notification is not recorded as made when it could not be handed over
    Given the Enterprise risk officer has decided that the insurer is notified
    And the notification could not be handed over for the insurer
    When the notification is asked for as made
    Then it is not recorded as made
