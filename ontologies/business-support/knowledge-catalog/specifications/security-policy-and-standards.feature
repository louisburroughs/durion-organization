# id: bss:catalog/specification/security-policy-and-standards
# status: draft
# steward: TBD
# capability: bss:capability/security-policy-and-standards
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Security policy & risk),
#          ontologies/business-support/domain-models/context-map.md (sections 1, 2 and 4),
#          ontologies/business-support/domain-models/journey-map.md (Setting and maintaining a security policy),
#          ontologies/management/domain-models/journey-map.md (Device from purchase to disposal, stage 5),
#          ontologies/management/domain-models/domain-map.md (Workplace technology & support; Decisions from review),
#          ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: which role signs off a policy before publication (the scenarios say only that a role
# approves, as the graph's mode reason does; the Security risk architect is the graph's candidate owner); how affected teams are consulted; interim exceptions; how a policy reaches the Management Team;
# what a data-removal policy says. See Open questions in capabilities/security-policy-and-standards.md.
Feature: Security policy and standards
  Security policies and standards every team must meet are written, published and maintained, with help to meet them.

  Scenario: A security policy is published for every team once it has been approved
    Given a risk assessment, an incident lesson, a new obligation or a team request shows a security policy is needed
    And a policy has been drafted
    When the role that approves security policies has approved it
    Then the policy is published once, for every team including the Technical Team
    And it reaches Product engineering in each Product Team and Technical standards in the Technical Team as a published constraint with help to meet it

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
    Then Workplace technology & support removes it within that policy
    And Security policy and standards has removed no data, disposed of nothing and set aside no legal hold
