# id: bss:catalog/specification/legal-constraint-explanation
# status: draft
# steward: TBD
# capability: bss:capability/legal-constraint-explanation
# sources: ontologies/business-support/domain-models/domain-map.md (Legal; Decisions from review, legal advice
#          by a third-party expert service), ontologies/business-support/domain-models/context-map.md (design
#          principle 2), ontologies/business-support/domain-models/journey-map.md,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: the outside service cannot deliver; the Regulatory advisor does not accept
# what comes back; a constraint that is a matter reserved to the Management Team; a team that disagrees with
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

  Scenario: A changed employment obligation is explained so the affected materials can be assessed
    Given Compliance has reported a changed employment obligation
    And the People-practice trainer has asked which constraints it places on training, materials and screening guides
    When the Regulatory advisor has approved the explanation
    Then the People-practice trainer and the Candidate screener are told which constraints apply and why
    And the training, materials and screening guides are changed where they sit, not in Regulatory & compliance advisory
