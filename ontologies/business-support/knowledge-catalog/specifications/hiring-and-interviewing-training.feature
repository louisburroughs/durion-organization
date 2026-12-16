# id: bss:catalog/specification/hiring-and-interviewing-training
# status: accepted
# version: 1.0.0
# steward: bss:role/people-practice-trainer
# capability: bss:capability/hiring-and-interviewing-training
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3; 4; 5); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-047)
# rules: bss:catalog/policy/people-practice-materials-follow-management-frameworks, bss:catalog/policy/screening-is-advisory, pt:catalog/policy/team-selects-its-own-members, pt:catalog/invariant/consensus-not-voting, mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay
Feature: Hiring and interviewing training and materials
  Teams are trained in how to hire and interview and are given the
  materials they use, so they can run their own hiring.

  Scenario: A team is equipped to interview its own candidates
    Given a Product Team is about to interview candidates for an open role
    And the team has asked Business Support for hiring and interviewing training
    When the training has been delivered and the materials handed over
    Then the team's members hold the current hiring and interviewing materials
    And the team runs its own interviews

  Scenario: The team selects, Business Support does not
    Given a Product Team has been trained in hiring and interviewing
    When the team selects the candidate it will hire
    Then the selection is made by the team, by consensus
    And Business Support has taken no part in the selection

  Scenario: The materials agree with the Management Team's frameworks
    Given the Management Team has published its role and pay frameworks
    When hiring and interviewing materials are released to teams
    Then what the materials say about roles and pay matches the frameworks
    And the people-practice trainer has approved the release

  Scenario: Screening follows the practices teams are trained in
    Given hiring and interviewing materials have been released to teams
    When screening guides are prepared for Candidate screening support
    Then the screening guides follow the same practices as the materials

  Scenario: A release is versioned and published by People-practice training & materials
    Given the people-practice trainer has approved a release of the hiring and interviewing materials
    When the release is published to teams
    Then People-practice training & materials publishes it with its version
    And the service catalog entry for the service does not change

  Scenario: A changed obligation marks the release under revision and revision does not wait
    Given the current hiring and interviewing materials rest on an employment obligation
    When Compliance's published obligations register shows that the obligation has changed
    Then the current release is marked "under revision" and stays available to teams
    And revision of the materials starts from the register
    And it does not wait for an explanation from Regulatory & compliance advisory

  Scenario: Teams and screeners are told what changed
    Given a revised release of the hiring and interviewing materials has been approved
    When the release is published
    Then teams and screeners are told what changed

  Scenario: A release is checked against the published privacy requirements at approval
    Given Privacy & data protection has published privacy requirements that apply to the materials
    When the people-practice trainer approves a release
    Then the release has been checked against the published privacy requirements

  Scenario: Revision goes ahead while no privacy requirement is published
    Given Privacy & data protection has published no privacy requirement that applies to the materials
    When the materials are to be revised
    Then the revision goes ahead
    And the people-practice trainer may ask the Privacy officer when unsure
