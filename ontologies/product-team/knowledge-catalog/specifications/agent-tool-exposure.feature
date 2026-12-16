# id: pt:catalog/specification/agent-tool-exposure
# status: accepted
# version: 1.0.0
# steward: pt:role/contract-and-tool-curator
# capability: pt:capability/agent-tool-exposure
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason; roles; relations;
#          pt:journey/agent-tool-exposure-request trigger, outcome, stages and gaps); ontologies/product-team/domain-models/
#          domain-map.md (Decisions from review: the product's AI agent; exceptions to an approved standard);
#          pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent; pt:catalog/contract/contract-definition (guarantee 2);
#          guidelines/product-ontology/README.md (rules 5 and 9); guidelines/product-ontology/05-contracts-and-tools.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1, 7 and 9)
# rules: pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent; tech:catalog/policy/engineering-principles-security (EP-SEC-05, EP-SEC-13); tech:catalog/policy/engineering-principles-ai (EP-AI-01, EP-AI-03, EP-AI-09, EP-AI-11)
# The mode (AI-assisted) is a candidate.
# Decided 7 December 2026: an exposure needs the team's consensus (Product Ontology 1); permissions come first and
#          exposure selects a subset of the documented operations (Product Ontology 7); before any AI agent standard is
#          approved, an exposure may be made provisionally after a check against Business Support's security and privacy
#          policies, and is rechecked once a standard is approved; the standards cover the production agent only
#          (Product Ontology 9).
# Decided 10 December 2026 (third open register, pt3-043.13): which tool actions need a person's confirmation.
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
    And the team may ask for an exception in Standards
    And the capability is exposed only if the exception is granted in Standards

  # Basis: guidelines rule 9 (Established); guide 5, "Keep the MCP catalog in sync"; graph relation to Product engineering
  Scenario: Leaving a tool out of the list is not access control
    Given a capability is exposed as a tool with the permissions it requires
    Then each call of the tool is authorized when it runs, against those permissions, in Product engineering
    And a tool's absence from the agent's list is never relied on to keep the agent from acting

  # Basis: steward survey, Product Ontology 1
  Scenario: An exposure is decided by the team's consensus
    Given a capability has been checked for exposure to the product's AI agent
    When the team has not reached consensus on exposing it
    Then the capability is not exposed
    And no single member or vote exposes it in the team's place

  # Basis: steward survey, Product Ontology 7
  Scenario: An exposure selects from operations whose permissions are already defined
    Given a capability's operations are documented
    And the permissions of an operation have not been defined
    When its exposure to the product's AI agent is asked for
    Then that operation is not exposed
    And the exposure is made only from operations whose permissions are defined

  # Basis: steward survey, Product Ontology 9
  Scenario: Before any AI agent standard is approved, an exposure is provisional
    Given no AI agent standard has been approved
    And the exposure has been checked against Business Support's security and privacy policies and meets them
    When the team decides by consensus to expose the capability
    Then the capability is exposed and recorded as provisional

  # Basis: steward survey, Product Ontology 9
  Scenario: A provisional exposure that does not meet the security and privacy policies is not made
    Given no AI agent standard has been approved
    And the exposure does not meet Business Support's security and privacy policies
    When its exposure is asked for
    Then the capability is not exposed

  # Basis: steward survey, Product Ontology 9
  Scenario: A provisional exposure is rechecked once a standard is approved
    Given a capability is exposed provisionally
    When an AI agent standard is approved
    Then the exposure is rechecked against that standard
    And it stays exposed only if it falls within the standard or an exception is granted in Standards

  # Basis: third open register, pt3-043.13 (FINAL-SET.md, 10 December 2026); steward survey, Product Ontology 1 and 9
  Scenario Outline: An exposed action needs a person's confirmation in the stated cases
    Given a capability is put to the team for exposure as a tool of the product's AI agent
    And one of its actions <case>
    When the team decides the exposure by consensus
    Then the action is exposed only with a person's confirmation before it takes effect
    And the operation's approvals in the tool design state why

    Examples:
      | case                                                                         |
      | belongs to a capability whose mode is AI-led and human-approved              |
      | belongs to a capability whose mode is human-only                             |
      | changes recorded data                                                        |
      | touches personal data                                                        |
      | acts outside the product                                                     |
