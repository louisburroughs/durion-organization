# id: bss:catalog/specification/onboarding-and-feedback-materials
# status: draft
# steward: TBD
# capability: bss:capability/onboarding-and-feedback-materials
# Roles named here are candidate roles from the graph; none is agreed.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3; 4; 5); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-047)
Feature: Onboarding and feedback training and materials
  Teams are trained in onboarding new members and giving each other
  feedback, and are given the materials they use to do both.

  Scenario: A team is equipped to onboard its new members and give feedback
    Given a team has asked Business Support for onboarding or feedback training
    When the training has been delivered and the materials handed over
    Then the team holds the current onboarding and feedback materials
    And the team uses the materials itself

  Scenario: The team onboards and gives feedback, Business Support does not
    Given a team holds the current onboarding and feedback materials
    When Business Support is asked to onboard the team's new member or to give feedback on the team's behalf
    Then Business Support declines
    And the team is still trained and still holds the materials
    And the onboarding of the new member stays in the team's own Membership & hiring

  Scenario: The materials agree with the Management Team's frameworks
    Given the Management Team has published its role and pay frameworks
    When onboarding and feedback materials are released to teams
    Then what the materials say about roles and pay matches the frameworks
    And the people-practice trainer has approved the release

  Scenario: A changed framework is carried into the materials
    Given the Management Team has changed a role and pay framework
    And the onboarding and feedback materials affected by the change have been identified
    When the people-practice trainer approves the revised release
    Then the current onboarding and feedback materials reflect the changed framework

  Scenario: A release that is not approved is not the current materials
    Given a revised release of the onboarding and feedback materials has been drafted
    And the people-practice trainer has not approved it
    When a team picks up the onboarding and feedback materials
    Then the team receives the last approved release

  Scenario: A changed obligation is read from the register and revision does not wait
    Given the current onboarding and feedback materials rest on an employment obligation
    When Compliance's published obligations register shows that the obligation has changed
    Then the current release is marked "under revision" and stays available to teams
    And revision of the materials starts from the register
    And it does not wait for an explanation from Regulatory & compliance advisory

  Scenario: A release under revision is read with a notice, not refused
    Given the current onboarding and feedback materials are marked "under revision"
    When a team reads the current materials
    Then the read succeeds and returns the release with its "under revision" mark
    And the notice "bss.not-ready.materials-release-under-revision" is given with it
    And the team may use the release or wait for the revised release

  Scenario: Teams and screeners are told what changed
    Given a revised release of the onboarding and feedback materials has been approved
    When the release is published
    Then teams and screeners are told what changed

  Scenario: A release is checked against the published privacy requirements at approval
    Given Privacy & data protection has published privacy requirements that apply to the materials
    When the people-practice trainer approves a release
    Then the release has been checked against the published privacy requirements
