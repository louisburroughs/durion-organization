# id: bss:catalog/specification/hiring-and-interviewing-training
# status: draft
# steward: TBD
# capability: bss:capability/hiring-and-interviewing-training
# Roles named here are candidate roles from the graph; none is agreed.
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
