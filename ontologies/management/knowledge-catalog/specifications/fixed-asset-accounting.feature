# id: mgmt:catalog/specification/fixed-asset-accounting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/fixed-asset-accounting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting),
#          ontologies/management/domain-models/journey-map.md (Financial wind-down of a retired, sold or
#          transferred product; Closing the books for a period),
#          ontologies/management/knowledge-catalog/glossary.md (Workplace asset register),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and mode)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: the capitalisation and depreciation policy; what assets a product has
# and how they are treated when it is sold, spun off or transferred; how reports of devices and purchases
# reach the register; an entry for a closed period. See Open questions in capabilities/fixed-asset-accounting.md.
Feature: Fixed-asset accounting

  Scenario: An asset the corporation has acquired is entered in the financial register and the books
    Given the corporation has acquired an asset
    And the acquisition has been reported to Accounting & financial reporting
    When the acquisition is recorded
    Then the asset is in the financial register
    And its acquisition is recorded in the books

  Scenario: Depreciation is recorded by rule for the assets in the financial register
    Given an asset is in the financial register
    When a period's depreciation falls due
    Then the depreciation is recorded in the books by the rule in force for the asset

  @proposed
  Scenario: A disposal judgement takes effect only once a role holder has approved it
    Given a disposal of an asset has been proposed
    And the Financial controller has not approved it
    When the books are read
    Then the asset is still in the financial register as before
    And no disposal is recorded in the books

  Scenario: An approved disposal is recorded in the books
    Given a disposal of an asset has been proposed
    When the Financial controller approves it
    Then the disposal is recorded in the books
    And the financial register shows the asset as disposed of

  Scenario: The financial register changes nothing in the workplace asset register
    Given a disposal of a device has been recorded in the books
    When the workplace asset register is read
    Then the state it shows for the device has not been changed by the recording in the books
