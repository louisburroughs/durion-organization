# id: bss:catalog/specification/legal-awareness-training
# status: accepted
# version: 1.0.0
# steward: bss:role/regulatory-advisor
# capability: bss:capability/legal-awareness-training
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges and mode reason,
#          bss:journey/legal-awareness-training and bss:journey/legal-obligation-tracking),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2),
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review: legal advice by a
#          third-party expert service), bss:catalog/contract/legal-obligation-tracking (guarantee 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-106)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        mgmt:catalog/policy/obligations-published-once-for-every-domain,
#        mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
# Not covered, because undecided: the outside
# service cannot deliver; a named record of who completed training a law requires (an employer's record,
# not kept here; which states require it is evidence still needed); which US
# states are involved. See Open questions in capabilities/legal-awareness-training.md.
Feature: Legal awareness training
  Teams are taught the legal constraints that recur in their work, so they recognise them before asking for
  advice.

  @proposed
  Scenario: Approved training on a recurring legal constraint is delivered to teams
    Given recurring questions, a change in the law or a team's request show a training need
    And the third-party expert service has supplied or checked the legal content of the training
    When the Regulatory advisor has approved the training release
    Then the teams have current training on the recurring legal constraint
    And each constraint taught names the jurisdiction it comes from

  Scenario: Training that is not approved is not delivered
    Given a training release has been prepared
    And the Regulatory advisor has not approved it
    When teams look for legal awareness training
    Then the release is not delivered
    And the last approved release stays the one teams take

  Scenario: Training is offered and is not a condition of a team's work
    Given a team has not taken legal awareness training
    When the team goes ahead with its own work
    Then nothing in this capability holds the team's work back or approves it
    And the legal constraints still reach the team as published constraints with an explanation and help to meet them

  Scenario: A change in the law is taught only once it is in the obligations register
    Given the third-party expert service has assessed a change in the law
    And Compliance has not yet recorded it in the obligations register
    When legal awareness training is prepared or delivered
    Then the training does not teach the change as a legal constraint on teams

  Scenario: A notice of a change in the law declares no mandatory change
    Given a change in the law is in Compliance's obligations register
    When the affected teams are told of it
    Then no team has been told by this capability that it must make a change by a fixed date
    And a mandatory change from a legal obligation is declared by Compliance and published by Shared services management
    And a mandatory change and its date reach a team only from the Management Team

  Scenario: Training is required only where the law requires it and Compliance publishes it
    Given the law requires a kind of training of team members
    And Compliance has published that requirement in the obligations register
    When legal awareness training on it is offered
    Then taking it is required of the team members the requirement names
    And any other legal awareness training stays on request

  Scenario: Only a count of participants per team and session is recorded
    Given approved legal awareness training has been delivered in a session
    When the delivery is recorded
    Then Regulatory & compliance advisory holds the number of participants per team for that session
    And no participant is named in the record
