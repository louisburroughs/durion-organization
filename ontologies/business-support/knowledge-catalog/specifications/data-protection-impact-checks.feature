# id: bss:catalog/specification/data-protection-impact-checks
# status: draft
# steward: TBD
# capability: bss:capability/data-protection-impact-checks
# sources: ontologies/business-support/domain-models/domain-map.md (Purpose; Data Management & Security; People Enablement),
#          ontologies/business-support/domain-models/context-map.md (section 1, "data inventory"; section 2),
#          ontologies/business-support/domain-models/journey-map.md (Checking a plan for privacy impact; Finding and
#          engaging a recruiting partner for a team, stage 3),
#          ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        bss:catalog/policy/procurement-advice-is-advisory
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: when a check is required rather than optional; what follows when no compliant
# path is found; which jurisdictions' requirements apply; how a request and a result cross to a team. See Open
# questions in capabilities/data-protection-impact-checks.md.
Feature: Data protection impact checks
  A planned feature, process or vendor is checked for privacy impact, and the team is helped to design a
  compliant path.

  Scenario: The result of a check reaches the team once the Privacy officer has approved it
    Given privacy requirements have been published
    And a team has described a plan and the kinds of personal data it would collect or use
    And the plan has been checked against the published privacy requirements
    When the Privacy officer has approved the result of the check
    Then the team is told the privacy impact found and which published requirements the plan meets and does not meet

  Scenario: A result that is not approved is relied on by nobody
    Given a plan has been checked against the published privacy requirements
    And the Privacy officer has not approved the result
    When the team asks for the result of the check
    Then the team is given no result from the unapproved check

  Scenario: A plan that does not meet a requirement is answered with a compliant path
    Given a plan has been checked and does not meet a published privacy requirement
    When the Privacy officer has approved the result of the check
    Then the team is given a compliant path it can follow, together with the result
    And no privacy requirement has been set or changed by the check

  Scenario: A recruiting partner's handling of candidate data is checked before the team chooses
    Given suitable recruiting partners have been found for a team's hiring need
    And how a partner would handle candidates' personal data has been described
    When the handling has been checked against the published privacy requirements and the Privacy officer has approved the result
    Then the team has the approved result for the partner before it chooses
    And no recruiting partner has been chosen and no purchase approved or refused by the check
