# id: tech:catalog/specification/capability-and-cross-domain-contract-method
# status: accepted
# version: 1.0.0
# steward: tech:role/specification-practice-coach
# capability: tech:capability/capability-and-cross-domain-contract-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; rows "specification & contract templates" and "capability & cross-domain contracts"),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 18),
#          guidelines/product-ontology/05-contracts-and-tools.md (Backend contracts, Established),
#          ontologies/_templates/contract.md (Proposed)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3); ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
# Not covered, because undecided: the receiving Product Team subdomain;
# how teams and contract tooling learn of a changed method. See Open questions in
# capabilities/capability-and-cross-domain-contract-method.md.
Feature: Capability and cross-domain contract method

  Scenario: An approved method is available to every Product Team and to contract tooling
    Given the Specification practice coach has approved the contract method and its templates
    When a Product Team writes the contracts of its capabilities from the business side
    Then the team can take up the method without asking for it
    And API documentation & contract tooling can work from the same method

  @proposed
  Scenario: A cross-domain contract is written only for a link the context maps carry
    Given a capability hands something to another domain
    And no context-map row carries the hand-over
    When a Contract and tool curator applies the method
    Then the method asks for no cross-domain contract for it
    And it asks that the hand-over be reported as an open question

  @proposed
  Scenario: A drafted method is not offered until the coach approves it
    Given an AI agent has drafted a revision of the contract template
    And the Specification practice coach has not approved it
    When a Contract and tool curator reads the method
    Then the drafted revision is not part of it
    And the method approved before still stands

  Scenario: The method writes and approves no team's contracts
    Given a Product Team has written contracts for its capabilities
    When the team approves them
    Then the Technical Team has written, approved or rejected none of them
    And nothing is required of the team on the template's own authority
