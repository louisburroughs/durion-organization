# id: pt:catalog/specification/research-privacy-safeguards
# status: draft
# steward: TBD
# capability: pt:capability/research-privacy-safeguards
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/business-support/domain-models/journey-map.md
#          (Setting and maintaining privacy requirements, stage 5); ontologies/product-team/domain-models/journey-map.md
#          (Running a round of practitioner research, stages 3 and 7)
# rules: bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: how a practitioner's consent is obtained and recorded; which US state
# (or Canadian) law applies; how long research records are kept; whether the Technical Team's safeguards
# bind the team; a practitioner who withdraws. See Open questions in capabilities/research-privacy-safeguards.md.
Feature: Research privacy safeguards

  Scenario: The published privacy requirements are applied to the team's practitioner research
    Given Privacy & data protection has published privacy requirements approved by the Privacy officer
    And the team plans practitioner research
    When the Practitioner researcher applies the requirements to the research
    Then the research applies the published requirements as they are
    And the team decides for itself how to meet them

  Scenario: A requirement that is not approved is not applied as a requirement
    Given a privacy requirement is still a draft
    When the Practitioner researcher applies the requirements to the research
    Then the draft is not treated as a requirement of the research

  Scenario: Asking for help with a requirement is not asking for approval
    Given the Practitioner researcher is unsure what a published requirement means for the research
    When the Practitioner researcher asks Privacy & data protection for an explanation or help
    Then the team receives the explanation or help
    And the research is neither approved nor refused through that request

  Scenario: Research records are kept by the retention schedule, not by a period of the team's own
    Given research records are held in Knowledge acquisition & practitioner research
    When the team decides how long to keep them
    Then they are kept for the period Records management & retention sets for their kind
    And the team sets no period of its own

  Scenario: Research records under a legal hold are not disposed of
    Given research records are held in Knowledge acquisition & practitioner research
    And a legal hold covers them
    When their disposal is considered
    Then the records are kept
    And they are not disposed of until the hold is lifted
