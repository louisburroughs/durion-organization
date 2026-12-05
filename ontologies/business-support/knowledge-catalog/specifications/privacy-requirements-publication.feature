# id: bss:catalog/specification/privacy-requirements-publication
# status: draft
# steward: TBD
# capability: bss:capability/privacy-requirements-publication
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; section 1, "legal
#          requirements"; section 2, Conformist row; section 4, "privacy requirements"),
#          ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/privacy-requirements-published-once-for-every-team
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: whether the Privacy officer checks revised people-practice materials and what
# a result would do; a team that asks for an exception to a requirement or disagrees with it; a requirement
# that is needed and has not been published (candidate data included); a published requirement that proves
# wrong; how a change is made known to teams. See Open questions in
# capabilities/privacy-requirements-publication.md.
Feature: Privacy requirements publication
  Privacy law is turned into published requirements that every team must meet, with explanation and help to
  meet them.

  Scenario: Privacy requirements are published for every team once the Privacy officer has approved them
    Given Regulatory & compliance advisory has handed over the legal requirements that privacy law places on Durion
    And privacy requirements have been drafted from them
    When the Privacy officer has reviewed and approved the draft
    Then the privacy requirements are published once, for every team, including the Technical Team
    And each requirement names the jurisdiction of the law it comes from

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
