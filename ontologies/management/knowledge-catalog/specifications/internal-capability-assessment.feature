# id: mgmt:catalog/specification/internal-capability-assessment
# status: draft
# steward: TBD
# capability: mgmt:capability/internal-capability-assessment
# sources: ontologies/management/knowledge-graph/graph.yaml (candidate capability: description, mode reason, edges),
#          ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance to Human Resources;
#          All domains to Risk & Compliance),
#          ontologies/management/domain-models/domain-map.md (Strategy; Decisions from review, "Who owns restructuring,
#          mergers, acquisitions and exit?")
# rules: none in the catalog for this capability
# The first two scenarios rest on the capability's candidate description and mode, not on a recorded decision.
# Not covered, because undecided: what the assessment must cover; an assessment with a source missing; who may
# read an assessment made for a transaction in negotiation; whether the approval is the CEO's or the team's
# consensus; a source that changes after the assessment is relied on.
# See Open questions in capabilities/internal-capability-assessment.md.
Feature: Internal capability assessment

  Scenario: An approved assessment is available as an input to strategy
    Given an assessment of the corporation has been compiled from the financial position, the enterprise risk picture and the state of the products and Product Teams
    When the Chief executive officer approves the assessment
    Then the assessment is available as an input to strategy

  Scenario: An assessment that is not approved is not relied on
    Given an assessment of the corporation has been compiled
    And the Chief executive officer has not approved it
    When strategy work asks for the assessment
    Then no assessment is given as approved
    And the compiled draft is not passed on in its place

  Scenario: The assessment decides nothing
    Given an approved assessment of the corporation
    When an opportunity for a merger is assessed against strategy
    Then the assessment informs the work as an input
    And the assessment sets no themes or goals
    And the assessment decides no restructuring or transaction

  Scenario: The assessment names no person
    Given the corporation's competencies are assessed
    When the assessment is compiled
    Then the assessment names no person
    And what it holds about people is in aggregate only
