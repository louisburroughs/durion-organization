# id: mgmt:catalog/specification/investor-feedback-handling
# status: accepted
# version: 1.0.0
# steward: mgmt:role/investor-relations-officer
# capability: mgmt:capability/investor-feedback-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Existing investor relations; Strategy),
#          ontologies/management/domain-models/context-map.md (Existing investor relations to Strategy,
#          "Investor feedback"; Governance to Existing investor relations, "Disclosure policy"; section 2,
#          the disclosure gate),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-strategy-cycle
#          stage 2; mgmt:journey/investor-reporting-cycle stage 6),
#          ontologies/management/knowledge-graph/graph.yaml (capability description and candidate mode)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: whether feedback is passed on attributed to an investor or as themes
# only; feedback that is not about strategy; whether an investor is told what became of the feedback; how
# this capability and Strategy's investor feedback intake divide the work.
# See Open questions in capabilities/investor-feedback-handling.md.
Feature: Investor feedback handling

  Scenario: Feedback gathered from investors and shareholders reaches Strategy
    Given investors or shareholders have given feedback to the Investor relations officer
    When the feedback is passed on
    Then Strategy has the investor feedback to inform the strategy

  @proposed
  Scenario: A summary is passed on only when the Investor relations officer stands behind it
    Given feedback has been gathered and a summary of it has been prepared
    And the Investor relations officer has not confirmed the summary
    When the feedback is to be passed on to Strategy
    Then the summary is not passed on as the investors' feedback

  Scenario: Passing feedback on decides nothing about the strategy
    Given investor feedback has reached Strategy
    When the corporate themes and goals are next set
    Then the themes and goals are set in Strategy
    And nothing was promised to an investor about the strategy by gathering the feedback

  Scenario: Nothing is said to investors beyond the disclosure policy while feedback is gathered
    Given a disclosure policy is in force
    When the Investor relations officer gathers feedback from an investor
    Then the investor is told nothing that the disclosure policy does not allow
