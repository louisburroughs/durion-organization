# id: pt:catalog/specification/usability-testing
# status: accepted
# version: 1.0.0
# steward: pt:role/product-designer
# capability: pt:capability/usability-testing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, candidate mode and its reason, roles),
#          ontologies/product-team/domain-models/journey-map.md (feature delivery, stage 4),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14, Product Development 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 24)
# rules: pt:catalog/policy/team-designs-its-own-product
# Not covered, because undecided: who may take part and how they are recruited; which safeguards Research
# privacy safeguards sets; a shortfall of participants or a withdrawal.
# Retention periods are cited from P-52, P-12, K-20 and C-03 (draft policy, needs evidence; fourth open register pt4-065 option B),
# as Records management & retention's schedule entry "Research records" states them (fifth open register, pt5-064).
# Disposal and new-use consent: fifth open register, pt5-061 (X17) and pt5-058.
# See Open questions in capabilities/usability-testing.md.
Feature: Usability testing

  Scenario: A design is tried with users and the problems found are recorded against it
    Given the Product designer has a design or a prototype to try
    And the Product engineer has provided the prototype or test build it needs
    When users try it in sessions the Product designer observes
    Then the usability problems found are recorded against the design as usability findings

  Scenario: A summary drafted by AI is not a finding until the Product designer records it
    Given AI has transcribed and summarised a usability session
    When the summary has not been recorded by the Product designer
    Then it is not a usability finding

  Scenario: Usability findings are design input and change no design by themselves
    Given usability findings are recorded against a design
    When they are passed to user experience design
    Then the design is changed only by the Product designer through user experience design

  Scenario: A feature in production can be tried with users after release
    Given a feature is running in production
    When the Product designer has it tried with users
    Then the usability problems found are recorded against the feature as usability findings

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: A design that changes a user workflow is usability-tested before build
    Given a design changes a user workflow
    When it is to be built
    Then it has been usability-tested first

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: Testing a design that changes no user workflow is the team's choice
    Given a design changes no user workflow
    When it is to be built
    Then the team chooses whether to usability-test it first

  # Product Team decisions-steward-survey.md, Product Development 15.
  Scenario: Session material is kept in the product research repository under its safeguards
    Given a usability session has produced recordings or notes about participants
    When the session material is kept
    Then it is kept in the Product Team's product research repository, held by Product design & UX, with restricted access and the participant's consent
    And under the safeguards of Research privacy safeguards
    And its retention is set under the schedule of Records management & retention

  # OUTCOME.md, conflict 24.
  Scenario: Only aggregates leave the product research repository
    Given usability session material is kept in the product research repository
    When something from it is shared outside the repository
    Then only aggregates leave it

  # OUTCOME.md, conflict 24.
  Scenario: Session material is never kept in a shared, central or Technical Team store
    Given usability session material holds personal data
    When a shared, central or Technical Team store is to receive it
    Then it is not placed there

  # P-52 and P-12 (K-20); fourth open register pt4-065 option B. Draft policy, needs evidence.
  Scenario: Session recordings and masked notes are kept for P-52's periods, other raw material for P-12's
    Given a usability study's findings have been written
    And no legal hold covers its session material
    Then its recordings are deleted 90 days after the findings were written
    And its masked notes and transcripts are kept for 2 years
    And its other raw session material is deleted 12 months after the study ends

  # C-03 (The Board, 11 December 2026): P-12 governs consent records; P-52 follows it.
  Scenario: A consent record is kept 12 months longer than the material it covers
    Given a participant's consent covers session material kept in the product research repository
    When that material is deleted at the end of its period
    Then the participant's consent record is kept for 12 months more

  # Product Team decisions-steward-survey.md, Product Development 15.
  Scenario: Session material never goes into a sandbox
    Given usability session material holds personal data
    When a sandbox or another development store is to receive it
    Then it is not placed there
    And any other use needs an exception in Security policy & risk

  # Fifth open register, pt5-061 (X17, round 3); P-53's method from Backup and restore operation, guarantee 8.
  Scenario: Research material is disposed of at the end of its period after a fresh hold check
    Given session material in the product research repository, including customer discovery material kept there, has reached the end of its period in the schedule entry "Research records"
    When the Product designer disposes of it
    Then a legal-hold check is made against Records management & retention's holds before the disposal
    And material a hold covers is kept
    And the rest is disposed of, leaving a disposal record with no content

  # Fifth open register, pt5-058; P-42 (draft, needs evidence).
  Scenario: A new use of session material needs fresh consent and the team's consensus
    Given the team wants to use session material for a purpose its safeguards do not cover
    When the participant has given fresh, separate consent for that use
    And the Consensus facilitator has recorded the team's consensus on it
    Then the Product designer records the new-use consent with a reference to that consensus
    And without both the material is not used
