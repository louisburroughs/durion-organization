# id: bss:catalog/specification/compliant-path-design
# status: accepted
# version: 1.0.0
# steward: bss:role/regulatory-advisor
# capability: bss:capability/compliant-path-design
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Legal; stance; Decisions from review,
#          legal advice from a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; Product Teams,
#          compliant-path design),
#          graph node bss:capability/compliant-path-design (description, mode reason);
#          bss:role/regulatory-advisor ("without holding a veto");
#          bss:journey/method-application-help (stage 4, outcome); bss:journey/compliant-path-design
#          (stages 2, 4 and 5, outcome);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service
# Not covered, because undecided: which context-map link carries the alternatives to a Marketing or Business analytics requester or the
# Management Team;
# what happens when the outside service cannot deliver. See Open questions in
# capabilities/compliant-path-design.md.
Feature: Compliant-path design

  Scenario: Compliant alternatives are designed with the team on the outside service's judgement
    Given a team's preferred way of applying a method is blocked by a legal constraint
    And the team has said what it wants to do and what blocks it
    When the Regulatory advisor works with the third-party expert service and the team
    Then the team is given one or more compliant alternatives
    And what is compliant in each is the outside service's judgement

  Scenario: The team chooses its path; the alternatives approve or refuse nothing
    Given a team has been given compliant alternatives
    When the team chooses a path
    Then the choice is the team's own
    And the Regulatory advisor neither approves nor refuses the team's plan

  Scenario: The team carries out its own marketing or analysis on the chosen path
    Given a team applying a shared method has chosen a compliant path
    When the path is carried out
    Then the team does its own marketing or analysis on it
    And no marketing, analysis or change to the team's plan is done in Regulatory & compliance advisory

  @proposed
  Scenario: A jurisdiction that is not known is named as an open point
    Given an alternative depends on which US state, or whether Canada, applies to the team's customers or people
    And that is not recorded
    When the alternative is given to the team
    Then each constraint it meets names its jurisdiction
    And the unknown state is named as an open point and none is chosen for the team

  Scenario: A question referred from method help is answered to the team that asked
    Given a team applying a shared method has met a legal question
    And the method steward has referred the question to Legal
    When compliant alternatives are designed
    Then they go to the team subdomain that asked
    And not to the method steward

  Scenario: With no compliant path found, the team decides with Legal's advice on record
    Given a team's preferred path is blocked by a legal constraint
    And no compliant alternative is found
    When the team is told
    Then Legal's advice is on record
    And the team decides its path itself
    And the legal obligations still bind

  # Third open register, bss3-039 (10 December 2026); Q-046.
  Scenario: A reserved matter is named to the team, which refers it itself
    Given a team's preferred path is blocked by a constraint only the Management Team's Compliance can settle
    When the team is given Legal's answer
    Then the team is told that the matter is reserved and that it goes to Compliance
    And the team refers the matter to Compliance itself
    And Legal makes no referral and approves or refuses nothing

  # Fourth open register, bss4-049 (11 December 2026).
  Scenario: A reserved matter goes to Compliance's obligations register publication
    Given a team has been told that a matter is reserved to the Management Team's Compliance
    When the team refers the matter
    Then the matter is received by Obligations register publication in Compliance
    And a sanctions or export-control matter is passed on inside Compliance to the trade compliance programme
    And no new row is needed for that passing on
