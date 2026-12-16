# id: pt:catalog/specification/ontology-bundle-setup
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/ontology-bundle-setup
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, relations);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 4);
#          guidelines/product-ontology/03-knowledge-authority.md (stewardship and intellectual capital, Established);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1 and 15)
# rules: pt:catalog/invariant/consensus-not-voting, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
# Decided 10 December 2026 (second confirmation cycle, Q-129): licence advice is sought only on the team's request,
# never as a step of setup; no scenario changes.
# Decided (open register 3, FINAL-SET pt3-045 oq 2, oq 6 and conflict A4): each steward is recorded as a role id,
# never a named member; a prefix is checked against the shared model registry before setup records it, and the
# team records the new prefix there (the registry approves nothing). Scenarios 7 and 8.
# Decided 11 December 2026 (fourth open register, pt4-064): a two-way row with the shared model registry carries the
# prefix check and the new prefix entry; no scenario changes. (R-15, pt4-089): the Catalog steward prepares and records,
# the team approves by consensus, recorded as "the team" with the decision record id. Scenario 9.
Feature: Ontology bundle setup

  Scenario: The bundle is set up on the team's own decisions
    Given the team has decided by consensus the ontology's name, its prefix and its decision rights for substantive changes
    And the stewardship of each domain has been allocated as a responsibility
    When the Catalog steward sets up the bundle
    Then the bundle records its name, its prefix, a root index with a routing description, its licence, each domain's steward, the team's decision rights and the status of each layer

  Scenario: Nothing the team has not decided is recorded as the bundle's name, prefix or decision rights
    Given the team has not reached consensus on the ontology's prefix
    When the bundle is to be set up
    Then no prefix is recorded for the bundle
    And a vote or a tie-breaker is not taken as the team's decision

  Scenario: The prefix is permanent
    Given the bundle has a prefix
    When a change of the prefix is proposed
    Then the prefix stays as it is
    And the ids in the bundle keep it

  Scenario: The curated catalog is proprietary by default and the licence assigns no intellectual property
    Given no explicit publication decision has been made for the product's ontology
    When the bundle's licence is recorded
    Then the licence treats the curated catalog as Durion's proprietary intellectual capital
    And no intellectual property is assigned or licensed to others by it

  Scenario: The decision rights say what needs the team's consensus
    Given the team agrees its decision rights by consensus
    When the bundle records them
    Then they require the team's consensus for the first model, the context map and each agent tool exposure
    And they say how ordinary entries are approved in Catalog stewardship & change control

  Scenario: Setup records no IP notice
    Given the bundle is set up
    And the existing knowledge has not yet been inventoried
    When the bundle's licence is recorded
    Then no notice of the bundle as Durion IP is recorded at setup

  Scenario: Each steward is recorded as a role
    Given the stewardship of a domain has been allocated as a responsibility
    When the bundle records that domain's steward
    Then the steward is recorded as a role id
    And no named member is recorded as the steward
    And who holds the role stays in the team's own records

  Scenario: The prefix is checked against the shared model registry
    Given the team has decided a prefix by consensus
    And the prefix is already listed in the shared model registry
    When the bundle is to be set up
    Then the prefix is not recorded for the bundle
    And the team is asked to decide another prefix

  # Basis: fourth open register, R-15 (pt4-089; The Board, 11 December 2026); R-39 (third open register)
  Scenario: The setup is approved by the team's consensus and recorded as the team
    Given the Catalog steward has prepared the bundle setup
    When the setup is approved
    Then the approval is the team's consensus decision
    And the catalog version history records the approver as "the team" with the decision record id
    And no person is recorded as having approved the setup alone
