# id: mgmt:catalog/specification/obligations-register-publication
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/obligations-register-publication
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance; Compliance),
#          ontologies/management/domain-models/context-map.md (section 2, Risk & Compliance to all domains;
#          section 3, External legal counsel and Compliance; Business Support Team and Compliance),
#          ontologies/management/knowledge-graph/graph.yaml (candidate description and mode),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14; People Enablement 3),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-089),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-049),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-015, mgmt5-016),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: what happens when outside counsel cannot say whether an obligation binds;
# obligations of US states and Canadian provinces (the places are not listed); when a published version
# takes effect. No scenario states a law.
# See Open questions in capabilities/obligations-register-publication.md.
Feature: Obligations register publication

  # Fourth open register, bss4-049 (draft).
  Scenario: A reserved matter a team refers is received in one place
    Given Business Support's compliant-path design has told a team that a constraint is reserved to Compliance
    When the team refers the matter to Compliance itself
    Then the matter is received in Obligations register publication
    And a sanctions or export-control matter is passed on inside Compliance to the trade-compliance programme
    And nothing the team does is approved or stopped by the receipt

  Scenario: A binding obligation is published with its required controls
    Given outside counsel has identified an obligation that binds the corporation
    And the controls that meet the obligation are defined
    When the Compliance officer approves a version of the obligations register that holds the obligation
    Then the obligation is published with its required controls
    And the version is available to every domain

  Scenario: Every domain uses the same published version
    Given a version of the obligations register is published
    When two domains read the obligations that apply to them
    Then both read from the same published version
    And neither keeps a version of its own

  Scenario: A changed obligation is published as a new version
    Given an obligation in the published obligations register has changed
    When the Compliance officer approves the register with the change
    Then the change is published as a new version of the register
    And the earlier version can still be told apart from the new one

  @proposed
  Scenario: Nothing is published without approval
    Given a version of the obligations register has been drafted
    And the Compliance officer has not approved it
    When a domain reads the obligations register
    Then the domain reads the last published version
    And the drafted version is not shown as published

  Scenario: An obligation without required controls is not published
    Given an obligation has been identified as binding the corporation
    And no control that meets it is defined
    When a version of the obligations register is drafted
    Then the obligation is not published in that version

  Scenario: Translation into standards starts only after publication
    Given an obligation is in a drafted version of the obligations register
    And the version has not been approved and published
    When Standards is to translate the obligation into working standards
    Then the translation does not start
    And it starts once the version holding the obligation is published

  Scenario: The register is the single source and is read directly
    Given Regulatory & compliance advisory has learned of a change in the law
    When the change is passed to Compliance
    Then the obligations register is updated
    And no Business Support view of the obligations stands beside the register
    And Privacy & data protection and People-practice training & materials read the published version directly

  Scenario: Compliance declares a legal change and Shared services management carries it to the teams
    Given an obligation in the published obligations register has changed and requires a change from the teams
    When the Compliance officer declares the change as mandatory and fixes its date
    Then the change is published to the teams from Shared services management
    And progress is tracked and requests for a later date are taken there
    And delivery is not tracked in Compliance

  Scenario: A condition of employment required by law is held once, in the register
    Given a condition of employment is required by law
    When the condition is published in Talent acquisition
    Then the published condition cites its entry in the obligations register
    And the legal text is not restated outside the register
    And a condition Durion sets itself is published in Talent acquisition alone
