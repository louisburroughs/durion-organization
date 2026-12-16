# id: pt:catalog/specification/sandbox-environment-provisioning
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/sandbox-environment-provisioning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (SRE), ontologies/product-team/domain-models/context-map.md
#          (SRE | Product engineering | fixes, sandbox environments), ontologies/product-team/domain-models/journey-map.md
#          (Providing a development sandbox), ontologies/product-team/knowledge-graph/graph.yaml (candidate mode and its reason),
#          ontologies/technical/domain-models/domain-map.md (Decisions from review, "Lab environments"),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-034, tech3-034),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-059, bss5-041),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (R-06, P-14),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-21)
# rules: pt:catalog/policy/team-keeps-its-own-product-development-sandboxes
# Not covered, because undecided: what counts as masked data; retiring sandboxes nobody asks to remove,
# and their cost; use of a team's sandbox from outside the team other than a hosted Technical Team validation run (pt3-034); what the template and limits hold.
# See Open questions in capabilities/sandbox-environment-provisioning.md.
Feature: Sandbox environment provisioning

  @proposed
  Scenario: A member who needs a non-production environment is given a sandbox from the template
    Given a member needs a non-production environment to develop or test the product
    And the request is within the sandbox limits
    When the member asks for a sandbox
    Then a sandbox is created from the sandbox template
    And it is available to the member for development and testing

  @proposed
  Scenario: A request outside the sandbox limits is not met
    Given a member asks for a sandbox
    And the request is outside the sandbox limits
    When the request is handled
    Then no sandbox is created

  Scenario: A sandbox is never used to run the product for customers
    Given a sandbox has been provided
    When it would be used to run the product for its customers
    Then it is not used for that
    And the product runs for customers only in production, through DevOps

  Scenario: A sandbox is removed on request
    Given a sandbox is no longer needed
    When its removal is asked for
    Then the sandbox is removed

  Scenario: The team's sandboxes are its own
    Given the Technical Team keeps its own tools-development sandboxes
    When the team develops or tests its product
    Then it does so in the team's own sandboxes, provided in SRE

  # Product Team decisions-steward-survey.md, Product Development 15.
  Scenario: A sandbox receives only synthetic or masked data
    Given a sandbox needs data for development or testing
    When data is placed in it
    Then the data is synthetic or masked
    And no customer or production personal data and no usability session material is placed there

  # Product Team decisions-steward-survey.md, Product Development 15.
  Scenario: Other data enters a sandbox only with an exception
    Given data that is neither synthetic nor masked is to be placed in a sandbox
    When Security policy & risk has not granted an exception for it
    Then it is not placed in the sandbox

  # Third open register pt3-034 option B and tech3-034 (Q-126); contract guarantee 7.
  Scenario: A Technical Team validation run may use a team sandbox when the team chooses to host it
    Given Generalization & validation in the Technical Team asks to run a validation in one of the team's sandboxes
    When the team chooses to host it
    Then the item comes in and the outcome goes back on the two-way row between Generalization & validation and SRE
    And neither side's agreement is a gate on the other
    And the sandbox stays the team's, and no customer or production personal data is placed in it without an exception
    When the team chooses not to host it
    Then no validation run uses the team's sandbox

  # Fifth open register, pt5-059, bss5-041, X16; R-06 and P-14 (The Board, 11 December 2026); P-21 (fourth open register).
  Scenario: Product material is masked inside the team's environment before it is handed over
    Given the Product engineer has picked code, configuration and schema to go to a Technical Team sandbox or for reverse engineering
    And the owning team has agreed, and no secret, key or production address is left in it
    When the Site reliability engineer hands it over
    Then its personal data is masked inside the team's environment by the approved masking method version
    And the material goes with a statement "personal data masked: yes", the method and its version, the date, the confirming role and the masking record id
    And a hand-over record is kept with no content
    And nothing unmasked leaves the team
