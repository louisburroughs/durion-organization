# id: bss:catalog/specification/legal-constraint-explanation
# status: accepted
# version: 1.0.0
# steward: bss:role/regulatory-advisor
# capability: bss:capability/legal-constraint-explanation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Legal; Decisions from review, legal advice
#          by a third-party expert service), ontologies/business-support/domain-models/context-map.md (design
#          principle 2), ontologies/business-support/domain-models/journey-map.md,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-120)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service
# Not covered, because undecided: the outside service cannot deliver; the Regulatory advisor does not accept
# what comes back; a team that disagrees with
# the explanation; a question that holds personal data. See Open questions in
# capabilities/legal-constraint-explanation.md.
Feature: Legal constraint explanation
  A team is told which legal constraints apply to what it wants to do, and why.

  Scenario: A team is told which legal constraints apply, and why
    Given a team has asked which legal constraints apply to something it wants to do
    And the third-party expert service has said which constraints apply
    When the Regulatory advisor has reviewed and approved the explanation
    Then the team is told which legal constraints apply and why
    And each constraint names the jurisdiction it comes from

  Scenario: An explanation reaches the team only after the Regulatory advisor has approved it
    Given the third-party expert service has returned its advice on a team's question
    And the Regulatory advisor has not approved an explanation
    When the team looks for the explanation
    Then no explanation has been passed to the team

  Scenario: An explanation informs the team's decision and does not make it
    Given a team has been told that a legal constraint blocks its preferred path
    When the team considers what to do
    Then the team has been told why the constraint applies
    And the team is offered the design of a compliant alternative
    And the Regulatory advisor has neither approved nor refused the team's plan

  Scenario: A jurisdiction that is not known is named as an open point
    Given a team's question depends on which US state its people or customers are in
    And that state is not recorded
    When the explanation is passed to the team
    Then the explanation names the state as an open point
    And no state has been chosen for the team

  Scenario: A changed employment obligation is explained only when the trainer asks
    Given Compliance has published a changed employment obligation in its obligations register
    And the People-practice trainer has read the register and needs an explanation of what it places on training, materials and screening guides
    When the trainer asks and the Regulatory advisor has approved the explanation
    Then the People-practice trainer and the Candidate screener are told which constraints apply and why
    And the training, materials and screening guides are changed where they sit, not in Regulatory & compliance advisory

  Scenario: A revision of the people-practice materials does not wait for an explanation
    Given a changed employment obligation is published in Compliance's register
    And the People-practice trainer has not asked for an explanation
    When the trainer revises the affected materials
    Then the revision goes ahead
    And no explanation is a step it must wait for

  Scenario: The screening role asks only when unsure
    Given the screening role has checked screening criteria against the published hiring practices and US federal equal-employment rules
    When the screening role is sure of the result
    Then screening starts without an explanation from Regulatory & compliance advisory
    And Regulatory & compliance advisory is asked only when the screening role is unsure

  Scenario: New or changed advertising and consent constraints in a method are confirmed
    Given a marketing or analytics method, template or data-use guidance carries a new or changed advertising or consent constraint
    And the method steward has asked for it to be confirmed
    When the Regulatory advisor has approved the confirmation
    Then the method steward is told the constraint is confirmed, or what is wrong with it
    And the method steward, not Regulatory & compliance advisory, approves the method

  Scenario: Reused confirmed constraints need no second confirmation
    Given an advertising or consent constraint has already been confirmed
    When a method, template or guidance reuses it unchanged
    Then no second confirmation is asked for
