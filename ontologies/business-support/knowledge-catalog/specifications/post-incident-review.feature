# id: bss:catalog/specification/post-incident-review
# status: accepted
# version: 1.0.0
# steward: bss:role/security-incident-responder
# capability: bss:capability/post-incident-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: graph node bss:capability/post-incident-review (description, mode reason, relates_to edge to
#          Security policy & risk, contributing role, candidate); Business Support domain map (Data Management
#          & Security; the team's description); Business Support context map ("security policies";
#          "incident handling"); pt:journey/security-incident-product-side, stage 7 ("Joint post-incident
#          review"); mgmt:journey/cross-team-emergency, stage 7
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
# Not covered, because undecided: a corporate review of a declared emergency; how lessons reach the continuity
# plan and the risk register; what "with the affected team" requires; what the review record holds about
# people. See Open questions in capabilities/post-incident-review.md.
Feature: Post-incident review

  @proposed
  Scenario: Each security incident is reviewed after it is contained and recovered
    Given a security incident has been contained and recovered
    When it is reviewed
    Then AI builds the timeline and drafts the findings and lessons
    And the findings are relied on only once the Security incident responder has approved them with the affected team

  Scenario: Approved lessons for policy and risk go to Security policy & risk
    Given the findings of a review are approved
    When lessons bear on security policy or on security risk assessment
    Then they are handed to Security policy & risk for the Security risk architect
    And the review itself changes no policy

  Scenario: Lessons for a team's practice are advice the team decides on
    Given the findings of a review are approved
    When lessons bear on how the affected team works
    Then they are given to the affected team as advice
    And the team decides its own practice

  Scenario: A product incident is reviewed jointly with the Product Team
    Given the security incident affected a Product Team's product
    When it is reviewed
    Then the review is held jointly with the Product Team's Incident coordinator
    And the product side of the review stays in the Product Team's own post-incident review

  @proposed
  Scenario: Findings that are not approved are not passed on
    Given AI has drafted the findings of a review
    When the Security incident responder does not approve them
    Then no lesson is handed to Security policy & risk or to the affected team
