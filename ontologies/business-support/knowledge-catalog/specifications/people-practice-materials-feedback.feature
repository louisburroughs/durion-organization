# id: bss:catalog/specification/people-practice-materials-feedback
# status: draft
# steward: TBD
# capability: bss:capability/people-practice-materials-feedback
# Roles named here are candidate roles from the graph; none is agreed.
# A training gap is as the Business Support glossary defines it (open register bss2-040). No scenario states how often feedback is reviewed: that is policy content (open register bss2-041).
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 7); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-030, bss-038); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042)
Feature: People-practice materials feedback
  Feedback on the people-practice materials is collected from teams and
  screeners, and the training gaps it shows are identified.

  Scenario: A team's feedback on the materials is collected
    Given a team has used the people-practice materials
    When the team gives feedback on them
    Then the feedback is held for the people-practice trainer
    And it names no member of the team

  Scenario: A screener's feedback on the screening guides is collected
    Given a candidate screener has used the screening guides
    When the screener gives feedback on them
    Then the feedback is held for the people-practice trainer

  Scenario: A training gap is identified from the feedback
    Given feedback has been collected on the materials
    When the feedback shows something in-house material does not cover
    Then the people-practice trainer states the training gap
    And the gap names no member and is not measured against any member's assessed need
    And the gap is available to external training programme sourcing

  Scenario: The Technical Team's aggregated feedback on the materials is received
    Given the Technical Team has aggregated its feedback on Business Support's people-practice materials and training
    When the Technical Team sends it to People-practice training & materials
    Then the feedback is held for the people-practice trainer
    And it names no member and carries no assessment, development-plan or coaching content
    And it is feedback for the people-practice trainer, not a gate on any team

  Scenario: The people-practice trainer decides what the feedback shows
    Given AI has grouped the feedback and drafted a training gap
    When the people-practice trainer reviews it
    Then the gap stands as the people-practice trainer states it

  Scenario: Feedback comes before alignment of the materials with the frameworks
    Given feedback on the materials has been collected
    When the materials are aligned with the published role and pay frameworks
    Then the feedback is available to that alignment

  Scenario: The Technical Team's own members' feedback is not collected here
    Given a member of the Technical Team has feedback on their own onboarding or development
    When the Technical Team collects it
    Then it is collected by the Technical Team's own capability
    And feedback on the member's own development stays in the Technical Team
    And Business Support collects none of it
