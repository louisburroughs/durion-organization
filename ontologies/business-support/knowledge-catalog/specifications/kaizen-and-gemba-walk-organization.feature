# id: bss:catalog/specification/kaizen-and-gemba-walk-organization
# status: accepted
# version: 1.0.0
# steward: bss:role/improvement-walk-host
# capability: bss:capability/kaizen-and-gemba-walk-organization
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for bss:journey/team-process-improvement, stage 4. How a walk starts, whether a team
# must take part and AI's part follow the steward survey, Coaching & Advice 9; which changes
# reach a walk, Coaching & Advice 10; what may be shown, Coaching & Advice 11 and Team
# Management 14; the team's side declining coaching content, the Product Team's Management 13.
# No scenario covers
# the form of a walk for a remote workforce: it is an open question in the capability entry.
# AI's unattended invitations and what is kept of a walk follow
# ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-047, bss-116).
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
    And no person need be present when AI sends the invitations
    And the invitations are reviewed after they are sent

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

  Scenario: What is kept of a walk holds no attendee names
    Given a kaizen and gemba walk has been held
    When Business Support keeps a record of the walk
    Then it keeps the offering team, the date, the process change shown, the host by role and the number of attendees
    And it keeps no list of attendee names and no member work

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

  # Fifth open register, bss5-034 (option C) and bss5-035: the stage 4 re-identification check
  # of bss:journey/anonymised-pattern-sharing is held by Data protection impact checks.
  Scenario: A pattern is shown at a walk only after the privacy check
    Given the Improvement walk host offers an anonymised pattern from Business Support's coaching practice as a theme for a walk
    When the pattern has not passed the re-identification check in Data protection impact checks
    Then it is not put in the walk plan
    And the host sends it to the check or leaves it out
    And a pattern that has passed is shown as a theme from coaching practice, not as a team's improvement
