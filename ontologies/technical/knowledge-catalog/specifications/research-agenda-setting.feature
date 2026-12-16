# id: tech:catalog/specification/research-agenda-setting
# status: accepted
# version: 1.0.0
# steward: tech:role/technology-researcher
# capability: tech:capability/research-agenda-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/journey-map.md (Scouting a new technology into an experiment,
#          stage 2; Setting the research agenda, stages 1 to 4),
#          ontologies/technical/domain-models/domain-map.md (Consensus decisions & escalation; purpose
#          "Demonstrate, don't police"), context-map design rules (no routine approval gates),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12 and 13),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-75: the share is 20%),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-25: counted in planned
#          person-days from the team's work plan; tech4-042: only the escalation route of Experimentation &
#          Innovation 12 is superseded)
# rules: pt:catalog/invariant/consensus-not-voting (points 1 and 2); tech:catalog/policy/scouted-work-share-of-planned-research (points 1 to 4);
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions;
#        tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1)
# "Agenda draft" and "agreed research agenda" are proposed names: the first for what stage 3 of
# Setting the research agenda drafts, the second the journey's outcome wording.
# Not covered, because undecided: how candidate topics are ranked; whether an unchosen candidate is set aside with a
# reason; whether strategic themes or technical priorities bind the agenda; how the agreed agenda reaches
# Team work planning. See Open questions in capabilities/research-agenda-setting.md.
Feature: Research agenda setting

  @proposed
  Scenario: A candidate topic the Technology researcher chooses is put on the agenda draft
    Given a technology found by technology scouting is a candidate topic
    When the Technology researcher chooses it for the research agenda
    Then it is on the agenda draft with where it came from

  @proposed
  Scenario: A ranking an AI agent prepares is not a choice
    Given an AI agent has gathered and ranked the candidate topics
    And no Technology researcher has chosen any of them
    When the agenda draft is read
    Then no candidate topic is on it because of the ranking alone

  Scenario: The agenda draft is not the agreed research agenda until the team has reached consensus
    Given the agenda draft holds the topics the Technology researcher has chosen
    And the Technical Team has not reached consensus on it
    When the agenda is asked for as the team's agreed research agenda
    Then the draft is not given as the agreed research agenda
    And no vote or tie-breaker makes it so

  Scenario: A topic on the research agenda is not a recommendation and asks nothing of any team
    Given a received innovation from a Product Team is on the research agenda
    When any team reads the research agenda
    Then the innovation is not shown as recommended by the Technical Team
    And no Product Team is asked to approve, change or adopt anything
    And nothing has been bought, licensed or run in production because it was chosen

  Scenario: A scouted topic goes on alone only within the reserved share
    Given the agreed research agenda reserves 20% of the research capacity it plans for scouted work
    And a technology found by scouting is not on the agreed research agenda
    When the Technology researcher takes it up alone within the share
    Then it goes to Practical experimentation as a chosen topic recorded against the share
    And a topic beyond the share goes on only with the team's consensus

  Scenario: The scouted-work share is counted in planned person-days
    Given the agreed research agenda plans a number of person-days for research in this cycle, in the team's work plan
    And scouted work taken up alone has already used 20% of those person-days
    When the Technology researcher wants to take up another scouted topic alone in the same cycle
    Then the topic does not go on alone because the scouted-work share is used up
    And it goes to the team's consensus on the agenda

  Scenario: When consensus on a new agenda fails, the previous agenda stands
    Given the Technical Team has an agreed research agenda
    And the team cannot reach consensus on a new agenda draft
    When Business Support's facilitation has been tried and the team still cannot agree
    Then the previous agreed research agenda still stands
    And the Consensus facilitator sends the matter to the Management Team
    And the agreed research agenda is the one the team reaches by consensus or the one the Management Team decides
    And the Consensus facilitator records the Management Team's decision

  Scenario: A change to the MCP specification is not a scouting signal
    Given the MCP specification has changed
    When candidate topics for the research agenda are gathered
    Then the change is not a candidate topic
    And it is handled in its own journey, MCP specification change uptake
