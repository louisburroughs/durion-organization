# id: tech:catalog/specification/decision-input-to-standards
# status: accepted
# version: 1.0.0
# steward: tech:role/reference-architect
# capability: tech:capability/decision-input-to-standards
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Architecture decision practice (ADRs); purpose;
#          Decisions from review "Who approves technical standards?"), ontologies/technical/domain-models/context-map.md
#          (section 1, row "decisions: Decisions inform standards"; section 2), ontologies/technical/knowledge-graph/graph.yaml
#          (description, mode, mode reason, roles), ontologies/technical/domain-models/journey-map.md (Proposing a new
#          technical standard, stage 1), ontologies/technical/domain-models/decisions-steward-survey.md
#          (Architecture & Standards 2 and 3)
# rules: none in a catalog; "Only approved standards bind teams" is recorded in the domain maps only
# Not covered, because undecided: what makes a decision recurring or significant; what the input holds beyond the
# linked or unlinked mark; what follows a review that finds input wrong. See Open questions in
# capabilities/decision-input-to-standards.md.
Feature: Decision input to standards

  Scenario: Flagged recorded decisions reach Technical standards as input
    Given recorded architecture decisions have been flagged as input to standards
    When the input is passed on
    Then the input is in Technical standards for drafting
    And the Standards proposer can see which recorded decisions it rests on

  Scenario: Input to standards proposes nothing and binds no team
    Given input to standards has been passed on
    When no proposed standard has been drafted and approved from it
    Then no standard is proposed to Standards
    And no team is bound by it
    And no recorded architecture decision is changed

  @proposed
  Scenario: Input is passed on without waiting for a person and reviewed afterwards
    Given an AI agent has passed input to standards on with no person present
    When the Reference architect next reviews the input passed on since the last review
    Then each input passed on in that time is in the review

  Scenario: A decision that is not recorded is not passed on
    Given an architecture decision is not in a decision record
    When it is put forward as input to standards
    Then nothing is passed on to Technical standards as a recorded decision

  Scenario: A decision with no business decision may still go, marked as unlinked
    Given a recorded architecture decision is marked "no business decision" with a reason
    And it has been flagged as input to standards
    When the input is passed on
    Then it is in Technical standards as input
    And the input marks it as unlinked, with the reason

  Scenario: A Product Team's records are read only when the team shares them
    Given a Product Team has recorded architecture decisions for its own product
    When the team has shared those records with the Technical Team
    Then the shared records may be flagged as input to standards
    And records the team has not shared are not read
