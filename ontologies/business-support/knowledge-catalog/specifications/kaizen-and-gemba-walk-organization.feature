# id: bss:catalog/specification/kaizen-and-gemba-walk-organization
# status: draft
# steward: TBD
# capability: bss:capability/kaizen-and-gemba-walk-organization
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/team-process-improvement, stage 4. No scenario covers how often walks
# happen, whether a team must take part, the form of a walk for a remote workforce, whether AI may
# send invitations with no person present, or whether an improvement shown may show a member's
# work: all are open questions in the capability entry.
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
    Given a kaizen and gemba walk is to be organized
    When the Improvement walk host, with the help of AI, plans the walk and drafts the invitations
    Then the walk is hosted by the Improvement walk host
    And AI decides nothing about what is shown or what any team adopts

  Scenario: Nothing said in coaching is shown at a walk
    Given a team has been coached in Team & individual coaching
    When something said in that coaching is proposed for showing at a kaizen and gemba walk
    Then it is not shown
    And only what the team itself chooses to show of its process improvements is shown
