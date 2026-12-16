# id: tech:catalog/specification/learning-effectiveness-review
# status: accepted
# version: 1.0.0
# steward: tech:role/capability-assessor
# capability: tech:capability/learning-effectiveness-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/journey-map.md (Growing a member's skills through mentoring and
#          experiments, stages 4 and 5 and outcome), tech:catalog/contract/development-planning (guarantee 2),
#          tech:catalog/contract/experiment-based-learning (guarantee 5),
#          graph mode, secondary mode, mode reason and role edges of tech:capability/learning-effectiveness-review (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-038),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-72, R-48),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-27: 12 months from
#          collection; P-28: a legal hold pauses deletion; both draft and marked as needing evidence)
# rules: bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall,
#        mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: what counts as showing the planned growth and
# when a check is due; what is recorded of confidential conversations; a member who disagrees with a finding;
# the review across members.
# See Open questions in capabilities/learning-effectiveness-review.md.
Feature: Learning effectiveness review

  Scenario: A member's progress is checked against the development plan
    Given a member has an agreed development plan
    And the Mentor has given evidence of the member's growth from mentoring and experiments
    When the Capability assessor checks the member's progress against the plan
    Then a progress finding records whether the member is showing the growth set out in the plan
    And the finding is available to the Mentor and to the revision of the development plan

  @proposed
  Scenario: A comparison an AI agent prepares is not a progress finding
    Given an AI agent has compared a member's evidence of growth with the development plan
    And the Capability assessor has not judged the comparison
    When the member's progress finding is asked for
    Then no progress finding is given for the member

  Scenario: An adjustment where growth falls short does not take effect until it is agreed
    Given a progress finding records that a member is not showing the growth set out in the plan
    When an adjustment to the learning approach is proposed
    Then the learning approach stays as it was until the Mentor and the member have agreed the adjustment
    And no other role is asked to approve it
    And a revision of the plan is agreed in Development planning

  Scenario: A progress finding changes neither the plan nor the member's employment by itself
    Given a progress finding has been recorded for a member
    When the finding is used
    Then the development plan stands as agreed until it is revised in development planning
    And the member's employment, placement, published role and base pay remain as the Management Team set them

  Scenario: Member feedback is collected here
    Given the Technical Team reviews its talent practices
    When its own members' feedback on those practices is to be collected
    Then Learning effectiveness review collects it
    And no capability of Business Support collects it for the team
    And collecting it records no progress finding and changes no plan

  Scenario: Feedback on Business Support's materials is handed over aggregated
    Given members' collected feedback includes feedback on Business Support's people-practice materials and training
    When the Talent pathway steward hands that feedback to People-practice training and materials
    Then only feedback on those materials and that training is handed over, aggregated
    And it names no member and carries no assessment, development-plan or coaching content
    And feedback on a member's own development stays in the Technical Team
    And the hand-over asks Business Support for no approval

  Scenario: Raw member feedback is read only by two roles and deleted within 12 months
    Given members' feedback on the team's talent practices has been collected
    When the feedback is read or kept
    Then only the Talent pathway steward and the Capability assessor may read the raw feedback
    And it is kept apart from members' progress records
    And after the review it is summarised without names
    And the raw feedback is deleted within 12 months

  @proposed
  Scenario: Each piece of raw feedback is deleted 12 months after it was collected
    Given a piece of raw member feedback was collected on a known day
    And no legal hold covers it
    When 12 months have passed since that day
    Then that piece of raw feedback is deleted
    And only the fact and date of the deletion are kept, not the feedback

  Scenario: Raw feedback is not deleted before its date
    Given a piece of raw member feedback was collected less than 12 months ago
    When its deletion is asked for
    Then the feedback is kept until its own deletion date

  Scenario: A legal hold pauses the deletion of raw feedback
    Given Records management and retention has placed a legal hold that covers a piece of raw member feedback
    When its 12 months have passed
    Then the feedback is not deleted
    And it stays readable only by the Talent pathway steward and the Capability assessor
    And it is deleted once the hold is lifted, or at the end of its 12 months if that is later

  Scenario: The summary of member feedback names nobody
    Given the review of the team's talent practices has used the collected member feedback
    When the summary is written
    Then the summary names no member
    And a summary that would name a member is not written

  Scenario: What a member says in Business Support coaching is not used in the review
    Given a member has had coaching from Business Support
    When the member's progress is checked against the plan
    Then nothing said in the coaching is asked for or used
