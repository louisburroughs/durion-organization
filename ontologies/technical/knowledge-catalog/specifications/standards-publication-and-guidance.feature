# id: tech:catalog/specification/standards-publication-and-guidance
# status: draft
# steward: TBD
# capability: tech:capability/standards-publication-and-guidance
# sources: ontologies/technical/domain-models/domain-map.md (Technical standards; purpose; Decisions from review
#          "Who approves technical standards?"), ontologies/technical/domain-models/context-map.md (section 2,
#          "Proposals that aren't approved stay advice"; Product Teams row "technical standards"),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, roles),
#          mgmt:catalog/contract/standards-publication-and-versioning, pt:catalog/contract/architecture-and-framework-selection,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
# rules: none in a catalog; recorded in the domain and context maps only (see "Rules it depends on" in the entry)
# Not covered, because undecided: how a team's question reaches Technical standards; what follows a review that
# finds guidance wrong; guidance on a new version. See Open questions in
# capabilities/standards-publication-and-guidance.md.
# Sources also: ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-047: when a
#          proposal may be shown).
Feature: Standards publication and guidance

  Scenario: An approved standard is given guidance to meet it
    Given Standards has approved a technical standard and it is published
    When guidance to meet the standard is published
    Then the Product Teams have the guidance with the approved standard it helps to meet
    And the guidance names the testable checks for the standard
    And the guidance adds no requirement to the approved standard

  Scenario: The approved text is published by Standards, not here
    Given Standards has approved a technical standard
    When the approved text is to be published
    Then Standards publishes it
    And this capability publishes only the guidance to meet it

  Scenario: Advice for a returned proposal is marked "returned" with the reason
    Given a proposed standard has been shown to the teams as advice
    When Standards returns the proposal to the Technical Team with reasons
    Then the advice is marked "returned" with Standards' reason
    And it is not withdrawn
    And it binds no team

  Scenario: A proposal is shown to teams only as advice
    Given a proposed standard has not been approved by Standards
    When it is shown to the teams
    Then it is marked as advice
    And it binds no team

  # Third open register, tech3-047 (10 December 2026).
  Scenario: A proposal may be shown from its submission until Standards decides
    Given a proposed standard has been submitted to Standards
    And Standards has not yet decided it
    When it is shown to the teams
    Then it is marked "proposed, not approved"
    And it binds no team

  Scenario: Nothing unapproved is given guidance as a standard
    Given a standard has not been approved by Standards
    When guidance to meet it as a standard is asked for
    Then no guidance is published for it as a standard

  Scenario: Guidance is given without waiting for a person and reviewed afterwards
    Given an AI agent has published guidance or answered a team's question on meeting an approved standard with no person present
    When the Standards proposer next reviews the guidance and answers given since the last review
    Then each guidance and answer given in that time is in the review

  Scenario: Guidance is help, not an approval of the team's choice
    Given a Product Team is choosing how to meet an approved standard
    When it uses the guidance
    Then the team makes and records its own choice
    And no approval from the Technical Team is needed for it
