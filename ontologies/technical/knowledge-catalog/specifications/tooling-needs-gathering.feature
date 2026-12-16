# id: tech:catalog/specification/tooling-needs-gathering
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-disseminator
# capability: tech:capability/tooling-needs-gathering
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; purpose),
#          ontologies/technical/domain-models/journey-map.md (Setting the research agenda, stages 1 to 4),
#          ontologies/technical/knowledge-catalog/glossary.md (Stated tooling need; Candidate topic),
#          tech:catalog/contract/research-agenda-setting (input "A stated tooling need"; guarantees 1 to 3)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions; context-map design rules
# The second scenario rests on the graph's candidate mode (AI-assisted) and its reason, not on a
# recorded decision.
# Not covered, because undecided: how a Product Team's need reaches Packaging & dissemination; whether
# stated needs reach Shared services management; which usage signals AI may collect; needs from teams
# other than Product Teams. See Open questions in capabilities/tooling-needs-gathering.md.
Feature: Tooling needs gathering

  Scenario: A need a team states becomes a candidate topic for the research agenda
    Given a team that uses the Technical Team's tools has stated what it needs from them
    When the Innovation disseminator records the stated tooling need with the team it came from
    Then the need is available to Research agenda setting as a candidate topic

  @proposed
  Scenario: A need drawn by AI from usage signals is a draft until the Innovation disseminator records it
    Given an AI agent has drawn a possible need from usage signals or survey answers
    When the Innovation disseminator has not recorded it
    Then it is not a stated tooling need and is not offered as a candidate topic

  Scenario: A stated tooling need commits nothing
    Given a stated tooling need has been recorded
    When the research agenda is set
    Then the need is on the agenda only if the Technology researcher chooses it and the team reaches consensus
    And recording it has committed the Technical Team to no work and asked nothing of the team that stated it

  Scenario: A need the team no longer has is taken out of the current view
    Given a stated tooling need has been recorded
    When the team that stated it says it no longer needs it
    Then the need is no longer offered as a candidate topic
