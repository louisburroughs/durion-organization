# id: bss:catalog/specification/kaizen-and-gemba-walk-organization
# status: draft
# steward: TBD
# capability: bss:capability/kaizen-and-gemba-walk-organization
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/team-process-improvement, stage 4. How a walk starts, whether a team
# must take part and AI's part follow the steward survey, Coaching & Advice 9; which changes
# reach a walk, Coaching & Advice 10; what may be shown, Coaching & Advice 11 and Team
# Management 14; the team's side declining coaching content, the Product Team's Management 13.
# No scenario covers
# the form of a walk for a remote workforce or what is kept of who took part: both are open
# questions in the capability entry.
Feature: Kaizen and gemba walk organization
  Teams show each other their process improvements at walks organized and hosted
  in Team & individual coaching, and each team decides for itself what to adopt.

  Scenario: A walk is held and each team decides for itself what to adopt
    Given a team has offered a process improvement to show at a kaizen and gemba walk
    When the Improvement walk host organizes and hosts the walk
    Then the teams that take part show each other their process improvements
    And each team takes back what it chooses, to decide by its own consensus what to adopt
    And the Improvement walk host decides nothing about what any team adopts

  Scenario: There is no central quality function
    Given a team has shown a process change at a kaizen and gemba walk
    When the Improvement walk host is asked to approve, reject or rank the team's process change
    Then the request is declined
    And the process change stays the team's own

  Scenario: A process change does not wait for a walk
    Given the Business Support Team has adopted a process change by consensus
    And no kaizen and gemba walk has been held
    When the team carries out the change
    Then the change stands as the team's
    And no approval from Team & individual coaching is needed

  Scenario: A person hosts and AI only helps with scheduling, invitations and logistics
    Given the Improvement walk host has set up a kaizen and gemba walk
    When AI sends the invitations and settles the logistics for it
    Then the walk is hosted by the Improvement walk host
    And AI decides nothing about what is shown or what any team adopts

  Scenario: A team's offer or request starts a walk
    Given no kaizen and gemba walk is planned
    When a team offers a process improvement to show, or asks for a walk
    Then the Improvement walk host sets up a walk
    And no cadence is needed for the walk to start

  Scenario: Only what a team offers reaches a walk
    Given a team has adopted a process change
    When the team has not offered it through its cross-team improvement sharing
    Then the change is not shown at a walk
    And a change the team offers is shown once the team says, in its offer, that the change is in use

  Scenario: A team may decline a walk
    Given a team has been invited to a kaizen and gemba walk
    When the team declines
    Then the walk goes ahead with the teams that take part
    And the team's absence is not treated as a failure

  Scenario: Customer, personal and confidential material is withheld or redacted
    Given a team has offered a process improvement to show at a walk
    When the improvement would show customer, personal or confidential material
    Then that material is withheld or redacted under Business Support's security and privacy rule
    And the same rule applies to every team

  Scenario: Nothing said in coaching is shown at a walk
    Given a team has been coached in Team & individual coaching
    When something said in that coaching is proposed for showing at a kaizen and gemba walk
    Then it is not shown
    And only what the team itself chooses to show of its process improvements is shown

  Scenario: A walk shows only the process and identifies no member without that member's agreement
    Given a team has offered a process improvement to show at a walk
    When the improvement would show one member's work or identify a member
    Then it is shown only if that member agrees
    And otherwise only the process is shown

  Scenario: A team declines coaching content offered for a walk
    Given a team is preparing what it offers through its own cross-team improvement sharing
    When coaching content is put forward for the walk
    Then the team's side declines it
    And it does not reach the walk
