# id: tech:catalog/specification/adopter-fault-notification
# status: draft
# steward: TBD
# capability: tech:capability/adopter-fault-notification
# sources: ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions
#          "Security, identity & compliance" and "Production operations"),
#          ontologies/technical/domain-models/journey-map.md (Warning adopters of a faulty packaged innovation, stages 2 to 4),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/security-policies-published-once-for-every-team
# Not covered, because undecided: which subdomain warns when the packaged innovation has become a shared
# component; faulty delivery or ontology validation tooling; a security-relevant fault; teams not shown in the
# register; the hand-overs with no context-map row; what the guidance says and whether or by when a team must act.
# See Open questions in capabilities/adopter-fault-notification.md.
Feature: Adopter fault notification

  Scenario: An approved warning reaches every team the register shows as having adopted the packaged innovation
    Given a fault in a packaged innovation has been re-tested and confirmed by the Innovation generalizer
    And the recommendation and adoption register shows the teams that adopted the packaged innovation
    And a warning with guidance on what to do has been drafted
    When the Innovation disseminator approves the warning
    Then the warning is sent to every adopting team the register shows
    And it names the teams, never a person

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
