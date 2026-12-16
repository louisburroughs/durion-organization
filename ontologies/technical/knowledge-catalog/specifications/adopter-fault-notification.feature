# id: tech:catalog/specification/adopter-fault-notification
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-disseminator
# capability: tech:capability/adopter-fault-notification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions
#          "Security, identity & compliance" and "Production operations"),
#          ontologies/technical/domain-models/journey-map.md (Warning adopters of a faulty packaged innovation, stages 2 to 4),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 3, 4 and 5),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-046),
#          ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-47)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/security-policies-published-once-for-every-team
# Not covered, because undecided: teams not shown in the register; the hand-overs with
# no context-map row; what the guidance says and whether or by when a team must act.
# See Open questions in capabilities/adopter-fault-notification.md.
Feature: Adopter fault notification

  Scenario: An approved warning reaches every team the register shows as having adopted the packaged innovation
    Given a fault in a packaged innovation has been re-tested and confirmed by the Innovation generalizer
    And the recommendation and adoption register shows the teams that adopted the packaged innovation
    And a warning with guidance on what to do has been drafted
    When the Innovation disseminator approves the warning
    Then the warning is sent to every adopting team the register shows
    And it names the teams, never a person

  @proposed
  Scenario: A drafted warning that is not approved reaches no team
    Given a warning about a faulty packaged innovation has been drafted
    When the Innovation disseminator has not approved it, or declines it
    Then no team is sent the warning

  Scenario: No warning goes out on a fault that has not been confirmed
    Given a fault in a packaged innovation has been reported by an adopting team or found by the Technical Team
    When the Innovation generalizer has not confirmed the fault by re-testing
    Then no warning is sent to any team

  Scenario: A warning by itself requires nothing of a team
    Given an adopting team has been sent an approved warning
    When the team decides what to do in its own product
    Then nothing is required of the team by the warning itself
    And the Technical Team fixes, deploys and runs nothing in the product
    And what binds the team comes only from an approved standard or a Business Support security or privacy policy

  Scenario: A packaged innovation taken into the maintained reusable set is not warned about here
    Given a packaged innovation has been taken into the maintained reusable set
    When a fault in it is confirmed
    Then no warning about it is drafted in adopter fault notification
    And Reusable frameworks & components warns its adopters and corrects or withdraws it

  Scenario: A fault in other Technical Team tooling goes to the subdomain that supplied it
    Given a fault is found in Technical Team tooling that is not a packaged innovation
    When a warning to its adopters is asked for here
    Then no warning is drafted in adopter fault notification
    And the fault goes to the subdomain that supplied the tooling, which warns its adopters using the one register

  Scenario: A security-relevant finding goes once to Vulnerability tracking
    Given a confirmed fault in a packaged innovation is security-relevant
    When the adopters are warned
    Then the security-relevant finding is sent once to Business Support's Vulnerability tracking, which tells the owning team
    And the warning to adopters covers everything else and does not repeat the security notice
