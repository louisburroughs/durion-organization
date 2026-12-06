# id: mgmt:catalog/specification/regulatory-requirements-translation
# status: draft
# steward: TBD
# capability: mgmt:capability/regulatory-requirements-translation
# sources: ontologies/management/domain-models/domain-map.md (Standards row, "Only approved standards bind teams"),
#          ontologies/management/domain-models/context-map.md (Compliance to Standards, "Regulatory requirements"),
#          ontologies/management/domain-models/journey-map.md (obligation-adoption stage 4; regulatory-requirement-to-standard outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason),
#          mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: whether translation starts before or after the obligation is published; whether
# Standards drafts the working standard or the Technical Team proposes it; whether the CTO must agree; requirements
# reaching Standards from Business Support; state or provincial requirements; revising a working standard when the
# obligation changes. See Open questions in capabilities/regulatory-requirements-translation.md.
Feature: Regulatory requirements translation

  Scenario: A regulatory requirement becomes an approved working standard
    Given Compliance has handed Standards a regulatory requirement with its required controls
    And no approved standard already meets it
    When a working standard is drafted from the requirement
    And the Standards steward approves the draft
    Then the approved working standard passes to Standards publication and versioning
    And the requirement it meets is recorded with it

  Scenario: A draft working standard binds no team until it is approved
    Given a working standard has been drafted from a regulatory requirement
    And the Standards steward has not approved it
    When its publication is asked for
    Then it is not passed to publication
    And it binds no team

  Scenario: A declined draft is not used
    Given a working standard has been drafted from a regulatory requirement
    When the Standards steward declines the draft
    Then nothing passes to publication
    And the draft may be changed and put forward again

  Scenario: Existing standards already meet the requirement
    Given Compliance has handed Standards a regulatory requirement
    When the requirement is assessed against the approved standards
    And the Standards steward approves the finding that existing standards already meet it
    Then Standards records which approved standards meet the requirement
    And no new working standard is drafted

  Scenario: Only a requirement Compliance has published is translated
    Given a requirement reaches Standards that Compliance has not published or handed over
    When its translation is asked for
    Then it is not turned into a working standard
    And it is referred to Compliance, where obligations are identified and published
