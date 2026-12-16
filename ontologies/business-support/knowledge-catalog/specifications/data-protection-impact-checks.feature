# id: bss:catalog/specification/data-protection-impact-checks
# status: accepted
# version: 1.0.0
# steward: bss:role/privacy-officer
# capability: bss:capability/data-protection-impact-checks
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Purpose; Data Management & Security; People Enablement),
#          ontologies/business-support/domain-models/context-map.md (section 1, "data inventory"; section 2),
#          ontologies/business-support/domain-models/journey-map.md (Checking a plan for privacy impact; Finding and
#          engaging a recruiting partner for a team, stage 3),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12, 18; People Enablement 10)
# rules: bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        bss:catalog/policy/procurement-advice-is-advisory
# Not covered, because undecided: when a check of a planned feature or process is required; what follows when no compliant
# path is found; which jurisdictions' requirements apply; how a request and a result cross to a Product Team or Vendor management advice. See Open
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

  @proposed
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

  Scenario: A recruiting partner who fails the check is not engaged unless an exception is recorded
    Given a recruiting partner who handles personal data has failed the privacy impact check or the vendor security check
    When the owning team has neither accepted the risk in writing, for a limited time and within appetite where the policy allows it, nor had an exception recorded in Security policy & risk
    Then the partner is not engaged and another partner is sought
    And nobody accepts a risk above appetite
    And a changed requirement starts a re-check

  Scenario: A vendor's privacy check comes before the choice and reaches contract drafting as recommended terms
    Given a team is considering a vendor that would handle personal data
    When the vendor's handling has been checked and the Privacy officer has approved the result
    Then the team has the approved result before it chooses the vendor
    And the result reaches contract drafting as recommended terms
    And the team decides which recommended terms it adopts

  Scenario: A privacy referral runs alongside the work and does not stop it
    Given a team's research or assessment gathers personal data
    And the team has recorded consent and keeps the data in its own restricted store under the retention schedule
    When the work is referred to Privacy & data protection
    Then the work goes on while the referral is dealt with
    And the sensitivity of the data is that the data classification gives it
