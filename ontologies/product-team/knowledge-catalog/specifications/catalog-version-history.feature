# id: pt:catalog/specification/catalog-version-history
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/catalog-version-history
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, bss:catalog/policy/who-may-request-a-legal-hold
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description, mode reason and
#          relations to Contracts & MCP tool catalog and Records management & retention);
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review: "How far do legal holds and the
#          retention schedule reach?");
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/meaning-approval, stage 5;
#          pt:journey/catalog-error-correction, stage 3; pt:journey/contract-and-tool-release-cycle, stage 6;
#          pt:journey/ontology-records-request, stages 2 and 3);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15 and 16)
# Decided 7 December 2026: a version is recorded at approval and is in force from release (Product Evolution 16); the
#          whole history passes on a transfer, with its holds (Product Evolution 15).
# Not specified because undecided: how long the history is kept and whether it is ever disposed of; whether
#          the evidence behind a version is part of the history.
# Decided 10 December 2026 (third open register, R-39): the approver recorded is "the team" with the team decision
#          record id where consensus is needed, or the role id for an ordinary entry; never a person's name.
Feature: Catalog version history
  Keeping the history of approved meaning so that the team can establish which version of a term or rule was in force
  at a given time and who approved it.

  Scenario: An approved version is recorded in the history
    Given the meaning of a term has been approved
    When its version is recorded
    Then the catalog version history holds that version of the term
    And it holds when the version came into force and who approved it

  Scenario: The version in force at a given time is established
    Given the catalog version history holds more than one version of a rule
    When the Catalog steward asks which version was in force at a given time
    Then the version in force at that time is established
    And who approved that version is established

  Scenario: An earlier version stays in the history when meaning changes
    Given the catalog version history holds an approved version of a rule
    And a changed meaning of the rule has been approved
    When the new version is recorded
    Then the earlier version stays in the history as it was approved
    And the history shows when the earlier version ceased to be in force

  Scenario: Contracts and tools are tied to the catalog version they were generated from
    Given contracts and the MCP catalog have been generated from the catalog
    When the Contract and tool curator records the tie
    Then the history shows which catalog version those contracts and that MCP catalog were generated from

  Scenario: Catalog history under a legal hold is kept
    Given the team has been told from Records management & retention that a legal hold covers catalog history the team holds
    When disposal of that history is asked for
    Then the history is kept
    And the team has set no legal hold of its own

  # Basis: steward survey, Product Evolution 16
  Scenario: A version is in force from release
    Given a changed meaning of a rule has been approved
    When its version is recorded at approval
    Then the version is not yet in force
    And it is in force from the release that carries the change

  # Basis: open register pt-006 (FINAL-SET.md)
  Scenario: A source withdrawn after its evidence was handed over is noted in the history
    Given evidence has been handed over with its provenance
    And the source it rests on is later withdrawn
    When the withdrawal is recorded
    Then the history holds a note on the evidence's provenance: source withdrawn on the date
    And the Catalog steward is told
    And no recorded version of meaning is changed by the note

  # Basis: third open register, R-39 (FINAL-SET.md, 10 December 2026); steward survey, Product Ontology 1
  Scenario Outline: The approver is recorded as the source of authority, never as a person
    Given the meaning of <item> has been approved
    When the Catalog steward records its version
    Then the history records as approver <approver>
    And no person's name is recorded as approver

    Examples:
      | item                                | approver                                                 |
      | the first model                     | "the team" with the id of the team decision record       |
      | an agent tool exposure              | "the team" with the id of the team decision record       |
      | an ordinary entry                   | the role id the team's decision rights name for approving it |

  # Basis: steward survey, Product Evolution 15
  Scenario: The whole history passes on a transfer, with its holds
    Given the product is being transferred to a receiving team
    And a legal hold covers part of the catalog history
    When the catalog history is handed over
    Then every recorded version passes to the receiving team
    And the legal hold passes with the history it covers
