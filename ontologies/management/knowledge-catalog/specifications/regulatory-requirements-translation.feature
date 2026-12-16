# id: mgmt:catalog/specification/regulatory-requirements-translation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/regulatory-requirements-translation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Standards row, "Only approved standards bind teams"),
#          ontologies/management/domain-models/context-map.md (Compliance to Standards, "Regulatory requirements"),
#          ontologies/management/domain-models/journey-map.md (obligation-adoption stage 4; regulatory-requirement-to-standard outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason),
#          mgmt:catalog/policy/obligations-published-once-for-every-domain,
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
# Not covered, because undecided: whether
# Standards drafts the working standard or the Technical Team proposes it; requirements reaching Standards from
# Business Support; state or provincial requirements; revising a working standard when the obligation changes.
# See Open questions in capabilities/regulatory-requirements-translation.md.
Feature: Regulatory requirements translation

  Scenario: A regulatory requirement becomes an approved working standard
    Given Compliance has handed Standards a regulatory requirement with its required controls
    And no approved standard already meets it
    When a working standard is drafted from the requirement
    And the Management Team approves the draft by consensus with the CTO's agreement
    Then the approved working standard passes to Standards publication and versioning
    And the requirement it meets is recorded with it
    And Standards records the decision with its reasons

  Scenario: A draft working standard binds no team until it is approved
    Given a working standard has been drafted from a regulatory requirement
    And the Management Team has not approved it
    When its publication is asked for
    Then it is not passed to publication
    And it binds no team

  Scenario: Without the CTO's agreement a draft is not approved
    Given the Management Team has reached consensus to approve a draft working standard
    And the CTO has not agreed
    When its publication is asked for
    Then it is not passed to publication
    And it binds no team

  @proposed
  Scenario: A declined draft is not used
    Given a working standard has been drafted from a regulatory requirement
    When the Management Team declines the draft
    Then nothing passes to publication
    And the draft may be changed and put forward again

  Scenario: Existing standards already meet the requirement
    Given Compliance has handed Standards a regulatory requirement
    When the requirement is assessed against the approved standards
    And the Management Team approves, with the CTO's agreement, the finding that existing standards already meet it
    Then Standards records which approved standards meet the requirement
    And no new working standard is drafted

  Scenario: Translation starts only after the obligation is published
    Given a requirement reaches Standards before Compliance has published the obligation
    When its translation is asked for
    Then no working standard is drafted from it
    And translation starts only after the obligation is published

  Scenario: Only a requirement Compliance has published is translated
    Given a requirement reaches Standards that Compliance has not published or handed over
    When its translation is asked for
    Then it is not turned into a working standard
    And it is referred to Compliance, where obligations are identified and published
