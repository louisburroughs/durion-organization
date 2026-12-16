# id: bss:catalog/specification/security-policy-and-standards
# status: accepted
# version: 1.0.0
# steward: bss:role/security-risk-architect
# capability: bss:capability/security-policy-and-standards
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Security policy & risk),
#          ontologies/business-support/domain-models/context-map.md (sections 1, 2 and 4),
#          ontologies/business-support/domain-models/journey-map.md (Setting and maintaining a security policy),
#          ontologies/management/domain-models/journey-map.md (Device from purchase to disposal, stage 5),
#          ontologies/management/domain-models/domain-map.md (Workplace technology & support; Decisions from review),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 10, 11),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15; Product Ontology 9)
# rules: bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        mgmt:catalog/policy/workplace-technology-within-security-and-access-policies,
#        bss:catalog/policy/one-exception-route-for-security-and-privacy-policies
# The Security risk architect role signs a policy off (Data Management & Security 10).
# Not covered, because undecided: how affected teams are consulted; the risk appetite; how a policy reaches the Management Team; what a data-removal policy says. See Open questions in
# capabilities/security-policy-and-standards.md.
Feature: Security policy and standards
  Security policies and standards every team must meet are written, published and maintained, with help to meet them.

  Scenario: A security policy is published for every team once the Security risk architect has signed it off
    Given a risk assessment, an incident lesson, a new obligation or a team request shows a security policy is needed
    And a policy has been drafted
    When the Security risk architect has signed it off
    Then the policy is published once, for every team including the Technical Team
    And it reaches Product engineering in each Product Team and Technical standards in the Technical Team as a published constraint with help to meet it

  Scenario: A published security policy binds on publication
    Given a security policy has been signed off and published
    When a team asks whether it must meet the policy
    Then the policy binds the team from its publication
    And it does not wait to be incorporated into a technical standard

  Scenario: Standards incorporates a security policy into a technical standard only where one is needed
    Given a security policy has been published
    When the policy needs a technical standard to be met in tooling or code
    Then it is incorporated into a technical standard in the Management Team's Standards
    And where no technical standard is needed, the published policy alone binds

  Scenario: An exception is accepted by the owning team only within the risk appetite and recorded in Security policy & risk
    Given a team cannot meet a published security policy
    And the policy allows an exception
    When the team accepts the security risk instead
    Then the acceptance is in writing and time-limited, and recorded in Security policy & risk
    And no acceptance is recorded for a risk above the risk appetite

  Scenario: Customer or production personal data beyond masked data in a team's sandbox needs an exception in Security policy & risk
    Given a Product Team's sandbox receives only synthetic or masked data
    When the team wants customer or production personal data in a sandbox or in its research repository beyond usability session material
    Then the use needs an exception recorded in Security policy & risk
    And without the exception it does not go ahead

  Scenario: A check against Business Support's security policies for a provisional exposure uses published policies only
    Given a Product Team exposes a capability to its AI agent before an AI agent standard is approved
    When the exposure is checked against Business Support's security and privacy policies
    Then the check is made against published policies and not against a draft
    And the exposure is recorded as provisional by the team and rechecked once a standard is approved

  Scenario: A draft policy that is not approved binds nobody
    Given a security policy has been drafted
    And it has not been approved
    When a team asks which security policy applies to it
    Then the team is given only published policies
    And the draft is not presented as a policy any team must meet

  Scenario: A revised policy replaces the earlier one, and a retired policy no longer binds
    Given a published security policy is revised or retired after approval
    When a team asks which security policy applies to it
    Then the team is given the revised policy, and not the earlier version
    And a retired policy is not given as one the team must meet

  Scenario: Removing company data from a device to be disposed of follows the published policy and is done where the device is held
    Given a device is to be disposed of after a refresh decision
    And a published security policy covers removing company data from equipment
    When company data is to be removed from the device
    Then it is removed in Workplace technology & support within that policy
    And Security policy and standards has removed no data, disposed of nothing and set aside no legal hold
