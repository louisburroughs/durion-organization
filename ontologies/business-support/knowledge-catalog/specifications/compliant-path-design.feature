# id: bss:catalog/specification/compliant-path-design
# status: draft
# steward: TBD
# capability: bss:capability/compliant-path-design
# sources: ontologies/business-support/domain-models/domain-map.md (Legal; stance; Decisions from review,
#          legal advice from a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; Product Teams,
#          compliant-path design),
#          graph node bss:capability/compliant-path-design (description, mode reason, candidate);
#          bss:role/regulatory-advisor ("without holding a veto");
#          bss:journey/method-application-help (stage 4, outcome); bss:journey/compliant-path-design
#          (stages 2, 4 and 5, outcome)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service
# Not covered, because undecided: what follows when no compliant alternative is found; referral of a
# reserved matter to the Management Team's Compliance; a team that keeps to its blocked path; which
# link carries the alternatives to a Marketing or Business analytics requester or the Management Team;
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

  Scenario: A jurisdiction that is not known is named as an open point
    Given an alternative depends on which US state, or whether Canada, applies to the team's customers or people
    And that is not recorded
    When the alternative is given to the team
    Then each constraint it meets names its jurisdiction
    And the unknown state is named as an open point and none is chosen for the team
