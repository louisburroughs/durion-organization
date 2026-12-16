# id: mgmt:catalog/specification/termination-decision
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/termination-decision
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation;
#          Decisions from review, "Who owns employment termination?"),
#          ontologies/management/domain-models/context-map.md (Governance to Employment & separation,
#          original TMLUs for termination cases), mgmt:catalog/contract/collective-separation-measures,
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 1),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01; Q-036)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: who advises when the CEO and the CTO cannot agree; the grounds and the steps
# that come first; whether a collective case draws on the original TMLU; review or reversal of a
# decision. No law is stated: the RAG holds no source on ending a person's employment.
# See Open questions in capabilities/termination-decision.md.
Feature: Termination decision

  Scenario: Employment is ended only by a decision of the Management Team
    Given a termination case about an employee has been put for decision
    When the Management Team decides that the employment is to be terminated
    Then the decision is recorded as a decision of the Management Team
    And the decision is passed on to be carried out

  Scenario: The CEO and the CTO decide a termination together by consensus
    Given a termination case about an employee below C-level has been prepared in Employment & separation
    When the Chief executive officer and the Chief technology officer agree that the employment is to be terminated
    Then the decision is recorded as the decision of both
    And the decision is passed on to be carried out

  Scenario: Without agreement between the CEO and the CTO no termination is decided
    Given a termination case has been put to the Chief executive officer and the Chief technology officer
    When they cannot agree
    Then they seek advice
    And neither of them decides alone
    And no termination decision is recorded until they agree

  Scenario: A C-level executive's termination goes to the board
    Given a termination case is about a C-level executive
    When the case is put for decision
    Then it goes to the board
    And what the board decides is carried out in Employment & separation for its employment effects

  Scenario: A team's removal of a member is not a termination decision
    Given a team has removed a member from the team
    When no termination decision has been made about that person
    Then the person is still an employee of Durion
    And nothing is passed on to be carried out as a termination

  Scenario: In a collective separation each termination is its own decision
    Given a collective separation measure has been planned
    And the notices and consultation that apply are done
    When the people affected are passed on for the termination decision
    Then no person's employment is treated as ended by the measure itself
    And a termination is carried out only for a person about whom a termination decision is recorded

  Scenario: A case that rests on the member's TMLU draws on the original that Governance holds
    Given a termination case rests on the member's TMLU
    When the case is prepared for decision
    Then the original TMLU is obtained from Governance
    And the decision is not made on a copy held elsewhere

  # Q-036, agreed wording of round 3; Board answer C-01 (second confirmation cycle, 10 December 2026)
  Scenario: The team is told a case has started only after the member, and never the grounds
    Given a termination case under the TMLU procedures concerning a member starts
    When the member's team is to be told
    Then the member is told first that the case has started
    And the member's team is then told from Employment & separation that a case concerning the member has started and that the original TMLU is to be handed to Governance
    And the notice names no grounds
    And the notice is not the departure notice
    And Governance sends no routine request for the original

  Scenario: A case that ends without termination produces no departure notice
    Given the member's team has been told that a termination case concerning the member has started
    When the case ends without a decision to terminate
    Then no departure notice is sent to the team
