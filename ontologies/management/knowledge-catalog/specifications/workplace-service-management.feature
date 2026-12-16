# id: mgmt:catalog/specification/workplace-service-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-support-agent
# capability: mgmt:capability/workplace-service-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Workplace technology & support;
#          Decisions from review, where granting a new employee's access sits, 4 December 2026),
#          ontologies/management/domain-models/journey-map.md (Planning workplace technology and internal
#          systems, trigger, stage 2 and stage 5),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode and relates_to edges),
#          mgmt:catalog/contract/workplace-technology-planning (input "Recurring problems and needs")
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: measuring the performance and cost of workplace technology support for the review of current systems
# and service performance (journey mgmt:journey/workplace-technology-planning-cycle, stage 2), and the approval
# that makes how support is offered stand.
# "Support offering" and "support performance summary" are proposed names; no source gives them.
# The approval in these scenarios follows the graph's mode, a candidate.
# Not covered, because undecided: which measures are used and over what period; where the cost of support
# comes from; what the support offering contains, including the limits set for AI; a period with no support
# requests; what follows when support performs badly or does not fit the plan; a measure taken by person.
# See Open questions in capabilities/workplace-service-management.md.
Feature: Workplace service management

  Scenario: The review receives the performance and cost of support
    Given a planning point has brought the review of current systems and service performance
    And a support offering approved by the Workplace support agent stands
    When the performance and cost of workplace technology support are measured for the period
    Then the review has the support performance summary, taken against the support offering
    And the summary shows recurring problems and needs by kind and never by person

  @proposed
  Scenario: How support is offered does not stand before it is approved
    Given a support offering has been drafted
    When the Workplace support agent has not approved it
    Then no support offering stands
    And nothing is measured against the draft as if it were agreed

  Scenario: The support offering stays within the security and access policies
    Given a support offering is drafted or changed
    When the Workplace support agent approves it
    Then how support is offered, requested and resolved is within Business Support's security and access policies
    And the support offering has support grant no access

  Scenario: The measure informs the plan and changes nothing in it
    Given the support performance summary shows that support does not fit what people need
    When the review of current systems and service performance uses it
    Then the workplace technology plan is changed only in workplace technology planning and agreed by consensus
    And workplace service management changes nothing in the plan
