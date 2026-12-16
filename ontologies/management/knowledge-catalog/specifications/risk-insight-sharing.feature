# id: mgmt:catalog/specification/risk-insight-sharing
# status: accepted
# version: 1.0.0
# steward: mgmt:role/enterprise-risk-officer
# capability: mgmt:capability/risk-insight-sharing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Enterprise risk; Organizational well-being),
#          ontologies/management/domain-models/context-map.md (All domains to Risk & Compliance; design rules),
#          ontologies/management/domain-models/journey-map.md (enterprise risk reporting cycle, stage 6 and
#          outcome), ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-051),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-041),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-083)
# rules: none in the catalog; the context-map rows above
# Not covered, because undecided: whether the row from Procurement carries "risk insight back"; the limits the
# sharing runs within; whether one team's reported risk may be shown to another; who receives insight;
# whether a domain or team that did not report receives it; insight found wrong after it was shared.
# See Open questions in capabilities/risk-insight-sharing.md.
Feature: Risk insight sharing

  Scenario: A domain or team that reported receives the insight that concerns it
    Given a domain or team has reported risk into the enterprise risk register
    And the enterprise risk picture shows a risk that reaches that domain or team from elsewhere
    When risk insight is shared
    Then that domain or team has the insight that concerns it

  @proposed
  Scenario: What was shared is reviewed afterwards by the Enterprise risk officer
    Given risk insight has been shared with a domain or team
    When the Enterprise risk officer reviews what was shared
    Then the record shows that the shared insight has been reviewed

  Scenario: Nothing about one person is shared
    Given the enterprise risk picture holds people risk in aggregate
    When risk insight is shared
    Then nothing in the insight is a fact about one person

  Scenario: Sharing insight directs nobody
    Given a domain or team has received risk insight
    When it decides what to do about the risk
    Then the decision is its own
    And the insight is not an instruction or an approval

  Scenario: Sharing insight changes nothing in the register
    Given risk insight has been shared
    When the enterprise risk register is read
    Then its risk entries are as they were before the sharing

  @proposed
  Scenario: Insight goes back to a Product Team over its own row
    Given a Product Team has reported risk into the enterprise risk register
    When risk insight is shared
    Then the Product Team receives the insight that concerns it over its own context-map row with Enterprise risk
    And the insight does not pass through Product portfolio management
