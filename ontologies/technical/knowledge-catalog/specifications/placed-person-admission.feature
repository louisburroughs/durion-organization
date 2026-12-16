# id: tech:catalog/specification/placed-person-admission
# status: accepted
# version: 1.0.0
# steward: tech:role/membership-coordinator
# capability: tech:capability/placed-person-admission
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/decisions-steward-survey.md (Team Management, open point 1),
#          ontologies/management/knowledge-catalog/specifications/technical-team-placement.feature,
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1, L2),
#          ontologies/technical/domain-models/journey-map.md (graduate-and-developing-employee-placement)
# rules: none in the catalog; recorded decisions L1 and L2
# Policy content decided by The Board, 10 December 2026 (ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md,
#          section 4): P-73 (no waiting period before a further ask) and P-74 (a decline record is kept 2 years, or until
#          1 year after employment ends if later; draft, evidence still needed).
# Fourth open register: tech4-068 (no readiness finding for a person declined at placement) and
#          P-29 (a legal hold overrides disposal; draft).
# Not covered, because undecided: where the record is kept; how disposal is confirmed.
# See Open questions in capabilities/placed-person-admission.md.
Feature: Placed person admission
  Recording the Technical Team's admission, or decline, of a person Talent acquisition has placed with it, after the team has decided by consensus.

  Scenario: The team admits a placed person by consensus
    Given the Management Team has placed a person with the Technical Team, in Talent acquisition
    And the team has decided by consensus to admit the person
    When the Membership coordinator records the outcome
    Then the person's admission is recorded
    And the person is handed on to graduate intake or onboarding, and to first TMLU agreement

  Scenario: The team declines a placed person
    Given the Management Team has placed a person with the Technical Team, in Talent acquisition
    And the team has decided by consensus to decline the person
    When the Membership coordinator records the outcome
    Then the decline is recorded with a team-level reason and no comparison of people
    And the placement is given to Technical team placement as an uncompleted placement

  Scenario: A decline records whether another ask would be considered
    Given the team has declined a placed person
    When the decline is recorded
    Then the record states whether the team would consider another ask
    And it states what would have to change
    And it holds no count of declines and no profile of the person

  Scenario: A decline starts no onboarding and no development plan
    Given the team has declined a placed person
    When the decline has been given to Technical team placement
    Then no onboarding is started for the person
    And no development plan is started for the person
    And the person is not marked unfit

  Scenario: Nothing is recorded before the team has decided
    Given a person has been placed with the Technical Team
    And the team has not reached consensus on the admission
    When an admission or a decline is asked to be recorded
    Then nothing is recorded
    And the person is not handed on

  Scenario: A placed person needs no further selection
    Given the role holder has decided to place a person with the Technical Team
    When the team considers the admission
    Then the team does not select among candidates
    And the admission is decided without a comparison of people

  Scenario: A further ask for a declined person is a new admission
    Given the team has declined a placed person
    And a further placement of the same person into the same team has been asked for, stating what has changed against the record
    When the team considers the admission
    Then the team admits or declines by a new consensus, not as an appeal

  Scenario: No waiting period applies to a further ask
    Given the team has declined a placed person
    And a new assessment of the person has been made outside the Technical Team since the decline
    When a further placement of the same person into the same team is asked for soon after the decline
    Then the ask is considered, because the new assessment counts as a change
    And no waiting period is applied

  # Fourth open register, tech4-068: a readiness review is made only on a Technical Team member
  Scenario: A readiness finding is never the change for a person declined at placement
    Given the team has declined a placed person
    When a further placement of the same person into the same team is asked for
    Then the change it states is a new assessment made outside the Technical Team, or another change measured against what the decline record says would have to change
    And no readiness finding is offered as the change, because the person is not a Technical Team member

  # Draft: The Board, P-29 (fourth open register); evidence still needed
  Scenario: A legal hold keeps a decline record past its disposal date
    Given a decline record has reached the end of its keeping period
    And a legal hold applies to it
    When disposal falls due
    Then the record is kept, unchanged, until the hold is lifted
    And it is disposed of at the later of the hold's end and the end of its keeping period
