# id: pt:catalog/specification/production-ai-agent-oversight
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/production-ai-agent-oversight
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/business-support/domain-models/journey-map.md; pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent; bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5, other 17, other 18); ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1, 3); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-047); ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (Business Support runtime policies, The Board, 14 December 2026); ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-35, pt3-075)
# Roles are from the Product Team and Management graphs (accepted, approval round 4a). The only periods stated are the log retention periods of the Business Support runtime policies; no other time or threshold is recorded.
# The Site reliability engineer's approval rests on the graph's candidate mode and its reason ("a person must stay accountable").
# Not specified because undecided: which wrong actions halt the agent automatically;
#          which security events are agreed; what the AI standards require;
#          how agent activity reaches Security monitoring (Business Support's to decide); what an agent risk report contains;
#          what evidence of disposal is returned.
Feature: Production AI agent oversight
  Watching the product's AI agent in production, keeping a trail of its actions,
  and halting or restricting it when it acts wrongly.

  # Graph description; graph mode reason ("Action trails ... are rule-based").
  # Business Support runtime policies, The Board, 14 December 2026: record ids only.
  Scenario: The agent's actions in production are kept in its action trail
    Given the product's AI agent is running in production
    When the agent takes an action
    Then the action is recorded in the agent's action trail
    And the entry holds record ids only, never names, contacts or request text
    And the trail is available to the Site reliability engineer under the access policy
    And entries are de-identified before they are reviewed

  # Graph mode reason ("a person must stay accountable for restricting ... the agent").
  @proposed
  Scenario: A restriction of the agent takes effect only once the Site reliability engineer has approved it
    Given the agent has been found acting wrongly
    And a restriction of the agent has been drafted
    When the Site reliability engineer approves the restriction
    Then the agent is restricted as approved

  # Product Team decisions-steward-survey.md, Product Development 5 and other 17.
  Scenario: A halted agent returns to full service only once its rule is corrected and the tools are released
    Given the product's AI agent has been halted for acting wrongly
    And the rule it acted on has not yet been corrected, or the corrected tools have not yet been released
    When its return to full service is considered
    Then it does not return to full service
    And the Site reliability engineer may approve its running restricted meanwhile

  # Product Team decisions-steward-survey.md, Product Development 5.
  Scenario: A corrected agent returns to full service
    Given the rule a halted agent acted on has been corrected
    And the corrected tools have been released through Release deployment
    When the Site reliability engineer approves its restoration
    Then the agent returns to full service

  # Journey bss:journey/retention-and-disposal-cycle, stage 5. Rule: bss policies/retention-schedule-and-legal-holds-reach-everything ("AI agent logs").
  # Business Support runtime policies, The Board, 14 December 2026: SRE deletes by age and records each disposal;
  # decision logs 13 months, allowed request text 30 days, security-incident logs their own period (at least 2 years).
  Scenario: Trail entries are disposed of only once their published period has passed and no hold covers them
    Given the retention schedule publishes a period for AI agent logs
    And that period has passed for entries of the action trail
    And no legal hold covers those entries
    When the Site reliability engineer approves their disposal
    Then the entries are disposed of by age
    And the disposal is recorded

  # Open register 2, pt2-047 (Board answer 7): agent logs have their own disposal route.
  Scenario: Agent-log entries are disposed of in AI agent oversight, not in backup operation
    Given entries of the agent's action trail have reached the end of their retention period
    And no legal hold covers them
    When they are disposed of
    Then they are disposed of in Production AI agent oversight
    And Backup and restore operation disposes of trail entries only as part of a backup it disposes of
    And evidence of the disposal goes to Records disposal in Records management & retention

  Scenario: A legal hold keeps the agent's action trail
    Given a legal hold covers entries of the agent's action trail
    When their disposal is considered
    Then deletion of those entries is paused
    And the entries are kept while the hold applies

  # Decisions from review: "Who watches the risk from AI agents ...?" Context map: "SRE | The risk from the team's own AI agents".
  Scenario: The team reports its own agent's risk to Enterprise risk
    Given the product's AI agent carries a risk the team has identified
    When the Site reliability engineer approves the report
    Then the report of the agent's risk goes to Enterprise risk in the Management Team
    And the Technical Team's watch on model providers does not replace it

  # FINAL-SET.md (pt-029): AI-agent risk joins the team's periodic risk report; an event keeps its own route.
  Scenario: The agent's risk joins the team's periodic risk report
    Given the product's AI agent carries a risk the team has identified
    And the team's periodic risk report is being prepared
    When the Site reliability engineer approves the periodic input
    Then the input goes to the team's risk report through Project management
    And an event such as an AI-agent incident still goes to Enterprise risk on its own route

  # Business Support decisions-steward-survey.md, Data Management & Security 3: the owning team's halt control stops the
  # agent first; the owning team restores it once the Security incident responder role agrees.
  Scenario: An agent halted in a security incident is restored only once the Security incident responder agrees
    Given the product's AI agent is suspected of acting in a security incident
    When the team's halt control is used
    Then the agent is halted before its identity is suspended in Identity & access management
    When the Site reliability engineer approves the agent's restoration
    And the Security incident responder has not agreed
    Then the agent stays halted or restricted
    When the Security incident responder agrees
    Then the team restores the agent to service

  # Third open register R-35 (pt3-075); contract precondition 7 and guarantee 12.
  Scenario: An agent halted outside a security incident is restored only once the Product engineer has agreed
    Given the product's AI agent was halted outside a security incident
    When the Site reliability engineer approves the agent's restoration
    And the Product engineer has not agreed
    Then the agent stays halted or restricted
    When the Product engineer agrees
    Then the agent is restored to service
