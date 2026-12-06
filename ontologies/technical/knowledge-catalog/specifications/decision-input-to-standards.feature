# id: tech:catalog/specification/decision-input-to-standards
# status: draft
# steward: TBD
# capability: tech:capability/decision-input-to-standards
# sources: ontologies/technical/domain-models/domain-map.md (Architecture decision practice (ADRs); purpose;
#          Decisions from review "Who approves technical standards?"), ontologies/technical/domain-models/context-map.md
#          (section 1, row "decisions: Decisions inform standards"; section 2), ontologies/technical/knowledge-graph/graph.yaml
#          (description, mode, mode reason, roles), ontologies/technical/domain-models/journey-map.md (Proposing a new
#          technical standard, stage 1)
# rules: none in a catalog; "Only approved standards bind teams" is recorded in the domain maps only
# Not covered, because undecided: what makes a decision recurring or significant; whether a Product Team's decision
# records are read; what the input holds; what follows a review that finds input wrong. See Open questions in
# capabilities/decision-input-to-standards.md.
Feature: Decision input to standards

  Scenario: Flagged recorded decisions reach Technical standards as input
    Given recorded architecture decisions have been flagged as input to standards
    When the input is passed on
    Then Technical standards has the input for drafting
    And the Standards proposer can see which recorded decisions it rests on

  Scenario: Input to standards proposes nothing and binds no team
    Given input to standards has been passed on
    When no proposed standard has been drafted and approved from it
    Then no standard is proposed to Standards
    And no team is bound by it
    And no recorded architecture decision is changed

  Scenario: Input is passed on without waiting for a person and reviewed afterwards
    Given an AI agent has passed input to standards on with no person present
    When the Reference architect next reviews the input passed on since the last review
    Then each input passed on in that time is in the review

  Scenario: A decision that is not recorded is not passed on
    Given an architecture decision is not in a decision record
    When it is put forward as input to standards
    Then nothing is passed on to Technical standards as a recorded decision
