# id: mgmt:catalog/specification/insurance-programme-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/enterprise-risk-officer
# capability: mgmt:capability/insurance-programme-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Responsibilities
#          confirmed in review, Insurance),
#          ontologies/management/domain-models/context-map.md (section 3, Insurers and Enterprise risk),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stage 4;
#          mgmt:journey/insurance-claim),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-031; C-06
#          item 4; for "An insurer's condition without its source is not passed on"),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-18)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Written for one journey (defending a lawsuit or claim), with the steward survey's decisions on losses from any
# team and insurers' conditions. Not covered, because undecided: what the policy's consent terms say; who may bind
# cover; when an insurer must be notified; a claim that is not covered; placing and renewing cover; risk surveys.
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
    And the Disputes and claims lead is told of it

  Scenario: The insurance claim runs alongside the defence, which stays directed in Disputes & claims
    Given an insurance claim is open for a claim against the corporation
    When the defence of that claim is directed
    Then the insurance claim is handled in Enterprise risk
    And the defence is directed in Disputes & claims, not in Enterprise risk

  @proposed
  Scenario: A notification is not recorded as made when it could not be handed over
    Given the Enterprise risk officer has decided that the insurer is notified
    And the notification could not be handed over for the insurer
    When the notification is asked for as made
    Then it is not recorded as made

  Scenario: A loss that may be insured is taken in from any team or incident
    Given a team or domain has a loss that may be covered by insurance
    And the loss comes from an incident below the level of a declared emergency, or is a first-party loss
    When the team or domain gives notice of the loss to Enterprise risk
    Then the notice is taken in by Insurance programme management
    And the Enterprise risk officer decides whether the insurer is notified
    And no other capability notifies the insurer

  Scenario: Insurers' conditions for hires reach Talent acquisition from Insurance programme management
    Given an insurer requires conditions of the people the corporation hires
    When the conditions are passed on for the conditions of employment
    Then they reach Talent acquisition from Insurance programme management, each with its source
    And the conditions the risk position requires are passed to Talent acquisition by Risk assessment and treatment itself

  Scenario: An insurer's condition without its source is not passed on
    Given an insurer requires a condition of the people the corporation hires
    And the cover the condition comes from is not recorded with it
    When the condition is to be passed to Talent acquisition
    Then it is not passed on
    And the Enterprise risk officer is asked for its source

  Scenario: Counsel and settlement on an insured claim are checked against the policy's consent terms
    Given a claim against the corporation is insured
    When outside counsel is to be instructed, or a settlement agreed, in Disputes & claims
    Then the policy's consent terms are checked in Insurance programme management
    And the Disputes and claims lead is told what they require before counsel is instructed or the settlement agreed
    And the defence stays directed in Disputes & claims
