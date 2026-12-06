# id: bss:catalog/specification/data-classification
# status: draft
# steward: TBD
# capability: bss:capability/data-classification
# sources: ontologies/business-support/domain-models/journey-map.md (Checking a vendor against security and
#          privacy requirements, stage 2), ontologies/business-support/domain-models/context-map.md
#          (section 2, shared kernel of Data Management & Security), graph node
#          bss:capability/data-classification (description, mode and mode reason, relates_to edges and
#          contributing roles, candidate)
# rules: bss:catalog/policy/procurement-advice-is-advisory,
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team
# Scope: classifying the data a vendor will touch, for a vendor check
# (bss:journey/vendor-security-assessment, stage 2).
# Not covered, because undecided: the classification scheme and its levels; whether a classification
# must be approved before the vendor security requirements are applied; how the data a vendor will
# touch reaches the Data steward; what follows a disagreement. See Open questions in
# capabilities/data-classification.md.
Feature: Data classification

  Scenario: A classification stands only once the Data steward has approved it
    Given the data a vendor will touch has been described for a vendor check
    And a classification of that data has been proposed against the classification scheme
    When the Data steward approves the classification
    Then the classification stands
    And no proposal is relied on as a classification before that approval

  Scenario: The approved classification is available to those who apply the controls
    Given the Data steward has approved the classification of the data a vendor will touch
    When the vendor security requirements are applied to the vendor
    Then the Security risk architect and the Vendor security liaison have the approved classification
    And the Privacy officer has it for the privacy check of the vendor

  Scenario: A classification chooses no vendor and approves no purchase
    Given the data a vendor will touch has an approved classification
    When the buying team decides about the vendor
    Then the decision is the buying team's
    And the classification has chosen no vendor and approved or refused no purchase

  Scenario: A classification sets no control
    Given the data a vendor will touch has an approved classification
    When the controls that apply to it are needed
    Then they are taken from the published security and privacy policies and the retention schedule
    And the classification itself has set or changed no control
