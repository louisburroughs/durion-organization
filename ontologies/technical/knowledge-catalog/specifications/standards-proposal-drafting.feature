# id: tech:catalog/specification/standards-proposal-drafting
# status: accepted
# version: 1.0.0
# steward: tech:role/standards-proposer
# capability: tech:capability/standards-proposal-drafting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Technical standards; purpose; Decisions from review,
#          "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an
#          exception to one?"), ontologies/technical/domain-models/context-map.md (section 2; Management Team rows
#          "proposed ⇄ approved standards (Standards)" and "Proposals to retire a standard ..."),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode reason, roles),
#          mgmt:catalog/contract/standards-publication-and-versioning,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4;
#          Experimentation & Innovation 7),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1 and 2),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 18),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-043),
#          open register 2 confirmation apply, Q-123 (the one intake is held here; confirmed 10 December 2026),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-026, tech3-032,
#          tech3-046, tech3-048),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-052)
# rules: bss:catalog/policy/security-policies-published-once-for-every-team,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions (point 1),
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-13),
#        tech:catalog/policy/engineering-principles-security (EP-SEC-04, -10); others recorded in domain maps only
#        (see "Rules it depends on" in the entry)
# Not covered, because undecided: what a proposal holds, including a successor. See Open questions in
# capabilities/standards-proposal-drafting.md.
Feature: Standards proposal drafting

  Scenario: An approved draft is submitted to Standards as a proposed standard
    Given a draft of a technical standard has been prepared with AI help
    When the Standards proposer approves the draft
    Then the proposed standard is submitted to Standards
    And the Standards steward has it for a decision

  @proposed
  Scenario: A draft the Standards proposer has not approved is not a proposal
    Given a draft of a technical standard, a revision or a retirement has been prepared with AI help
    When the Standards proposer has not approved it
    Then nothing is submitted to Standards
    And no proposal from the Technical Team exists for it

  @proposed
  Scenario: A declined draft is not submitted
    Given a draft of a technical standard is awaiting the Standards proposer
    When the Standards proposer declines the draft
    Then nothing is submitted to Standards
    And the approved standards in force are unchanged

  Scenario: A proposal binds no team until it is approved in Standards
    Given a proposed standard, revision or retirement has been submitted to Standards
    When it has not been approved in Standards
    Then it binds no team and stays advice
    And an approved standard it would revise or retire still applies

  Scenario: A product ontology guideline proposal drafted in Knowledge Engineering is submitted through Technical standards
    Given a proposed product ontology guideline has been drafted in Knowledge Engineering and Product ontology guideline drafting has handed the draft to Standards proposal drafting
    When the Standards proposer approves it as the Technical Team's proposal
    Then it is submitted to Standards by Standards proposal drafting
    And the submitting capability is Standards proposal drafting, not another Technical standards capability
    And it is decided in Standards' one approval capability
    And it is not submitted to Standards by any other route

  Scenario: A revision or retirement is proposed only for a published standard
    Given a draft revision or retirement names a standard that is not an approved, published standard
    When the Standards proposer is asked to approve it
    Then nothing is submitted to Standards

  Scenario: The teams a proposal would bind are heard before submission
    Given a draft would bind Product Teams once approved
    And for a product ontology guideline, the draft would change what Product Teams' stewards follow
    When the teams, or for a guideline the Product Teams' stewards, comment on the draft
    Then their comments are recorded in the proposal
    And no comment approves or rejects the draft
    And the proposal is submitted only once the comments are recorded

  Scenario: A packaged innovation is drafted only as a proven pattern
    Given a packaged innovation has been released
    When it is offered as a candidate for a standard directly
    Then no draft is prepared from it
    And it can reach a proposal only through the pattern catalog once proven in use

  Scenario: A team's request for a standard is recorded at the one intake
    Given a team asks the Technical Team for a standard, or for an approved standard to be revised or retired
    When the request is recorded in Standards proposal drafting with the team's reasons
    Then it is the start of a draft
    And it approves nothing and binds no team
    And a packaged innovation offered as a request is not recorded as one

  # Third open register, tech3-046 (10 December 2026).
  Scenario: A returned proposal is put forward again only as a new version that answers each reason
    Given a proposed standard has been returned from Standards to the Technical Team with its reasons recorded
    When a new version of the proposal answers each of Standards' recorded reasons
    And the Standards proposer approves it
    Then the new version is submitted to Standards through the same route
    And no limit on the number of resubmissions applies

  # Third open register, tech3-046 (10 December 2026).
  Scenario: A new version that does not answer each reason is not submitted
    Given a proposed standard has been returned from Standards to the Technical Team with its reasons recorded
    When a new version is put forward that leaves one of Standards' recorded reasons unanswered
    Then nothing is submitted to Standards
    And the returned proposal stays as returned
