# id: bss:catalog/specification/data-classification
# status: accepted
# version: 1.0.0
# steward: bss:role/data-steward
# capability: bss:capability/data-classification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/journey-map.md (Checking a vendor against security and
#          privacy requirements, stage 2), ontologies/business-support/domain-models/context-map.md
#          (section 2, shared kernel of Data Management & Security), graph node
#          bss:capability/data-classification (description, mode and mode reason, relates_to edges and
#          contributing roles, candidate),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12, 18),
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review, 15 December 2026,
#          four-class classification)
# rules: bss:catalog/policy/procurement-advice-is-advisory,
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        bss:catalog/policy/data-classified-in-four-classes,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Scope: classifying the data a vendor will touch, for a vendor check
# (bss:journey/vendor-security-assessment, stage 2).
# Not covered, because undecided: the criteria for each of the four classes; how the data a vendor will
# touch reaches the Data steward; what follows a disagreement. See Open questions in
# capabilities/data-classification.md.
Feature: Data classification

  @proposed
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

  Scenario: The classification sets which vendor security requirements apply
    Given the Data steward has approved the classification of the data a vendor will touch
    When the vendor security requirements that apply to the vendor are identified
    Then they are the requirements the classification calls for
    And they are identified before the team chooses the vendor

  Scenario: The sensitivity of research and assessment data follows the classification
    Given a team keeps personal data gathered in research or an assessment in its own restricted store
    When the sensitivity of that data is to be known
    Then it is the sensitivity the approved classification gives that kind of data
