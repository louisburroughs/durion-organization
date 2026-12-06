# id: tech:catalog/specification/standards-proposal-drafting
# status: draft
# steward: TBD
# capability: tech:capability/standards-proposal-drafting
# sources: ontologies/technical/domain-models/domain-map.md (Technical standards; purpose; Decisions from review,
#          "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an
#          exception to one?"), ontologies/technical/domain-models/context-map.md (section 2; Management Team rows
#          "proposed ⇄ approved standards (Standards)" and "Proposals to retire a standard ..."),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode reason, roles),
#          mgmt:catalog/contract/standards-publication-and-versioning
# rules: bss:catalog/policy/security-policies-published-once-for-every-team; others recorded in domain maps only
#        (see "Rules it depends on" in the entry)
# Not covered, because undecided: when a packaged innovation goes forward as a standard proposal (the stage 7
# gap of tech:journey/innovation-packaging-and-release); how a team's request reaches Technical standards;
# consultation of the teams before submission; what a proposal holds, including a successor; what follows a
# decline in Standards. See Open questions in capabilities/standards-proposal-drafting.md.
Feature: Standards proposal drafting

  Scenario: An approved draft is submitted to Standards as a proposed standard
    Given a draft of a technical standard has been prepared with AI help
    When the Standards proposer approves the draft
    Then the proposed standard is submitted to Standards
    And the Standards steward has it for a decision

  Scenario: A draft the Standards proposer has not approved is not a proposal
    Given a draft of a technical standard, a revision or a retirement has been prepared with AI help
    When the Standards proposer has not approved it
    Then nothing is submitted to Standards
    And no proposal from the Technical Team exists for it

  Scenario: A declined draft is not submitted
    Given a draft of a technical standard is awaiting the Standards proposer
    When the Standards proposer declines the draft
    Then nothing is submitted to Standards
    And the approved standards in force are unchanged

  Scenario: A proposal binds no team until Standards approves it
    Given a proposed standard, revision or retirement has been submitted to Standards
    When Standards has not approved it
    Then it binds no team and stays advice
    And an approved standard it would revise or retire still applies

  Scenario: A revision or retirement is proposed only for a published standard
    Given a draft revision or retirement names a standard that is not an approved, published standard
    When the Standards proposer is asked to approve it
    Then nothing is submitted to Standards
