# id: bss:catalog/specification/people-practice-materials-feedback
# status: accepted
# version: 1.0.0
# steward: bss:role/people-practice-trainer
# capability: bss:capability/people-practice-materials-feedback
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# A training gap is as the Business Support glossary defines it (open register bss2-040). The review cycle and the keeping period are The Board's policy answer P-04 (third open register, 10 December 2026; draft).
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 7); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-030, bss-038); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042); ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-04); ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-053)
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

  Scenario: Feedback is reviewed every quarter
    Given feedback on the materials has been collected
    When a quarter ends or a scheduled review of the materials falls due
    Then the people-practice trainer reviews the feedback held

  Scenario: Feedback is deleted after 2 years and its summary kept with the materials version
    Given a piece of feedback on the materials has been held for 2 years
    When the 2 years have passed
    Then the piece of feedback is deleted
    And a grouped summary that led to a change is kept as long as the materials version it changed

  Scenario: A legal hold pauses the deletion of feedback
    Given a piece of feedback on the materials has been held for 2 years
    And a legal hold covers that piece of feedback
    When the 2 years have passed
    Then the piece of feedback is not deleted while the hold applies
    And the deletion declines that piece with "bss.declined.records-under-legal-hold"
