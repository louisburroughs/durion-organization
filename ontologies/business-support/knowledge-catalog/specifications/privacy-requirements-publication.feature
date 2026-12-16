# id: bss:catalog/specification/privacy-requirements-publication
# status: accepted
# version: 1.0.0
# steward: bss:role/privacy-officer
# capability: bss:capability/privacy-requirements-publication
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; section 1, "legal
#          requirements"; section 2, Conformist row; section 4, "privacy requirements"),
#          ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14; People Enablement 4;
#          Marketing & Analytics Enablement 2; Data Management & Security 18)
# rules: bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        bss:catalog/policy/one-exception-route-for-security-and-privacy-policies
# Not covered, because undecided: a team that disagrees with a requirement; a requirement
# that is needed and has not been published (candidate data included); a published requirement that proves
# wrong; how a change is made known to teams. See Open questions in
# capabilities/privacy-requirements-publication.md.
Feature: Privacy requirements publication
  Privacy law is turned into published requirements that every team must meet, with explanation and help to
  meet them.

  Scenario: Privacy requirements are published for every team once the Privacy officer has approved them
    Given Compliance's obligations register holds the legal requirements that privacy law places on Durion
    And privacy requirements have been drafted from them
    When the Privacy officer has reviewed and approved the draft
    Then the privacy requirements are published once, for every team, including the Technical Team
    And each requirement names the jurisdiction of the law it comes from

  @proposed
  Scenario: A draft that is not approved is not a privacy requirement
    Given privacy requirements have been drafted
    And the Privacy officer has not approved the draft
    When a team looks for the privacy requirements it must meet
    Then the team finds only the requirements already approved and published
    And nothing in the draft binds the team

  Scenario: A requirement comes with an explanation and help to meet it
    Given a privacy requirement has been published
    And a team has asked what the requirement means for its work
    When the Privacy officer has approved the explanation
    Then the team is told why the requirement applies and is offered help to meet it
    And the requirement stands as published
    And the team's plan has been neither approved nor refused by the publication

  Scenario: A jurisdiction that is not known is named as an open point
    Given a privacy requirement depends on which US state or Canadian province people or customers are in
    And that state or province is not recorded
    When the requirement is published
    Then the requirement names the state or province as an open point
    And no state or province has been chosen for the teams

  Scenario: People-practice materials are revised against the published privacy requirements
    Given a scheduled review of the people-practice materials has fallen due
    And the People-practice trainer has asked which published privacy requirements bear on the materials and screening guides
    When the Privacy officer has approved the explanation
    Then the People-practice trainer and the Candidate screener are told which published requirements bear on them and why
    And the materials and screening guides are changed where they sit, not in Privacy & data protection
    And the People-practice trainer checks the release against the published requirements at approval

  # Business Support steward survey, People Enablement 4.
  Scenario: Revision does not wait for a requirement to be published
    Given people-practice materials are being revised
    And no privacy requirement bearing on them has been published
    When the People-practice trainer goes on with the revision
    Then the revision is not held back for a requirement to be published
    And the Privacy officer gives no result on the materials and helps only when asked

  # Business Support steward survey, Marketing & Analytics Enablement 2.
  Scenario: Privacy constraints in a new or changed method are confirmed once
    Given a marketing or analytics method, template or data-use guidance is new or changed
    When the privacy constraints built into it are to be relied on
    Then those privacy constraints are confirmed in Privacy & data protection
    And the method steward approves the method
    And a later reuse of the confirmed constraints needs no second confirmation
