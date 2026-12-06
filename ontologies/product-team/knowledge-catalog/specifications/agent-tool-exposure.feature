# id: pt:catalog/specification/agent-tool-exposure
# status: draft
# steward: TBD
# capability: pt:capability/agent-tool-exposure
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason; roles; relations;
#          pt:journey/agent-tool-exposure-request trigger, outcome, stages and gaps); ontologies/product-team/domain-models/
#          domain-map.md (Decisions from review: the product's AI agent; exceptions to an approved standard);
#          pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent; pt:catalog/contract/contract-definition (guarantee 2);
#          guidelines/product-ontology/README.md (rules 5 and 9); guidelines/product-ontology/05-contracts-and-tools.md
# Roles are candidates from the graphs. The mode (AI-assisted) is a candidate.
# Not specified because undecided: whether a tool may be exposed before any AI agent standard is approved; whether the
#          Contract and tool curator or the team by consensus decides an exposure (the scenarios say "people decide");
#          which tool actions need human confirmation.
# See Open questions in capabilities/agent-tool-exposure.md.
Feature: Agent tool exposure
  Deciding which contract capabilities are exposed as MCP tools to the product's AI agent and which permissions each
  tool requires, within the approved AI standards.

  # Basis: graph description and mode reason; pt:journey/agent-tool-exposure-request stages 2, 3 and 5;
  #        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent point 2
  Scenario: A capability exposed within the approved AI standards goes to tool generation with its permissions
    Given a capability has an approved contract
    And it has been checked against the approved AI standards and falls within them
    And the permissions the tool would require have been defined
    When people decide to expose it to the product's AI agent
    Then the capability is recorded as exposed, with the permissions its tool requires
    And the decision is available to MCP catalog generation and to Product engineering

  # Basis: graph mode reason ("AI lists candidates and checks them against the standards"); guidelines rule 5;
  #        pt:journey/agent-tool-exposure-request outcome ("or the request is declined with reasons")
  Scenario: An AI-listed candidate is not an exposure, and a declined request keeps its reasons
    Given AI has listed a capability as a candidate tool for the product's AI agent
    And people have not decided its exposure
    Then the capability is not exposed
    And when people decline the request, it is recorded as declined with its reasons

  # Basis: pt:catalog/contract/contract-definition guarantee 2; graph description ("contract capabilities")
  Scenario: A capability without an approved contract is not exposed
    Given a capability has no contract, or its contract has not been approved
    When its exposure as a tool is asked for
    Then it is not exposed
    And the request is referred to Contract definition

  # Basis: Product Team domain map, Decisions from review (an exception to an approved standard is asked of Standards,
  #        which decides after the Technical Team's advice); pt:journey/agent-tool-exposure-request hands_to
  Scenario: An exposure outside the approved AI standards is not made without an exception
    Given an exposure has been checked against the approved AI standards and falls outside them
    Then the capability is not exposed
    And the team may ask Standards for an exception
    And the capability is exposed only if Standards grants the exception

  # Basis: guidelines rule 9 (Established); guide 5, "Keep the MCP catalog in sync"; graph relation to Product engineering
  Scenario: Leaving a tool out of the list is not access control
    Given a capability is exposed as a tool with the permissions it requires
    Then each call of the tool is authorized when it runs, against those permissions, in Product engineering
    And a tool's absence from the agent's list is never relied on to keep the agent from acting
