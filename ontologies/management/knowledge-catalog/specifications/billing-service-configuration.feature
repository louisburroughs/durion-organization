# id: mgmt:catalog/specification/billing-service-configuration
# status: draft
# steward: TBD
# capability: mgmt:capability/billing-service-configuration
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations;
#          Decisions from review, "Is the standard billing service part of the finance system?"),
#          ontologies/management/domain-models/context-map.md (Workplace technology & support to Revenue
#          collection & billing operations),
#          ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode)
# rules: none in the catalog; the decisions above.
# Not covered, because undecided: which part of putting prices and plans live is the team's plan setup and
# which is the Management Team's configuration; a price outside the team pricing limit; testing before
# approval; a change found wrong after it took effect; notice to and migration of existing subscribers;
# what looking after the billing data covers. See Open questions in capabilities/billing-service-configuration.md.
Feature: Billing service configuration

  Scenario: A configuration change takes effect only once a role holder has approved it
    Given a change to the configuration of the standard billing service has been prepared for a stated need
    When the Billing operations specialist approves the change
    Then the change is in effect in the billing service

  Scenario: A prepared change that is not approved changes nothing
    Given a change to the configuration of the standard billing service has been prepared
    And no role holder has approved it
    When the configuration of the billing service is used to bill customers
    Then the configuration is the one in effect before the change was prepared

  Scenario: A declined change does not stand
    Given a change to the configuration of the standard billing service has been prepared
    When the Billing operations specialist declines the change
    Then the change does not stand
    And the configuration of the billing service is unchanged

  Scenario: The billing service stays separate from the finance system
    Given a change to the configuration of the standard billing service is in effect
    When the finance system is looked at
    Then the configuration and data of the finance system are unchanged

  Scenario: Access to the billing provider's console is not granted here
    Given a member of staff needs an account on the billing provider's console
    When the need is brought to billing service configuration
    Then no account or access is granted here
    And the need is passed to Workplace technology & support
