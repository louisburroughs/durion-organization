# id: mgmt:catalog/specification/technical-standards-approval
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/technical-standards-approval
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Standards row; Decisions from review, retirement and exceptions),
#          ontologies/management/domain-models/journey-map.md (Approving a technical standard; Retiring an approved standard),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason), tech:catalog/contract/standards-proposal-drafting,
#          bss:catalog/policy/security-policies-published-once-for-every-team,
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1, Shared Operations 2),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-098),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-053, mgmt2-098),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046; R-22)
# Not covered, because undecided: whether a security standard binds only once approved here;
# how a refused retirement reaches a team that asked for it; when an approved standard starts to bind.
# See Open questions in capabilities/technical-standards-approval.md.
Feature: Technical standards approval

  Scenario: An approved proposal becomes an approved standard and passes to publication
    Given the Technical Team has submitted a proposed standard or revision that the Standards proposer approved
    And a review of the proposal for conflicts and impact has been prepared
    And the proposal has been checked against Business Support's security policies and Compliance's obligations
    When the Management Team approves the proposal by consensus with the CTO's agreement
    Then it is an approved standard
    And Standards records the decision with its reasons
    And it passes to Standards publication and versioning

  Scenario: A proposal that is not approved is returned with reasons and binds no team
    Given the Technical Team has submitted a proposed standard or revision
    When the Management Team does not approve it
    Then it is returned to the Technical Team with reasons
    And it binds no team
    And the approved standards in force are unchanged

  Scenario: A returned proposal may be put forward again, answering each recorded reason
    Given Standards has returned a proposal to the Technical Team with reasons
    When the Technical Team redrafts it and puts it forward again as a new version through the same route
    And the new version answers each of Standards' recorded reasons
    Then Standards takes it as a new proposal
    And no limit applies to how often a proposal is put forward again

  Scenario: A resubmission that does not answer each recorded reason is declined
    Given Standards has returned a proposal to the Technical Team with reasons
    When a new version is put forward that does not answer each of the recorded reasons
    Then it is declined as a resubmission without a response to the reasons
    And the approved standards in force are unchanged

  Scenario: The Standards steward records the consensus decision
    Given the Management Team has decided a proposal by consensus with the CTO's agreement
    When the decision is recorded
    Then the Standards steward records it, with the CTO's agreement
    And the consensus facilitator contributes the team's record of the consensus

  Scenario: Without the CTO's agreement nothing is approved
    Given the Management Team has reached consensus to approve a proposal
    And the CTO has not agreed
    When the proposal is to be treated as approved
    Then nothing is approved
    And nothing passes to publication

  Scenario: Nothing is decided before the check against security policies and obligations
    Given a proposal has not been checked against Business Support's security policies and Compliance's obligations
    When a decision on it is asked for
    Then nothing is approved and nothing is returned

  Scenario: Product Teams are heard through the Technical Team's proposal
    Given a Product Team wants to comment on a proposed standard
    When Standards reviews the proposal
    Then the team's comments are those the Technical Team's proposal records
    And Standards runs no consultation of its own

  Scenario: A review prepared with AI help is not a decision
    Given a review of a proposal has been prepared with AI help
    And the Management Team has not decided the proposal
    When the proposal is to be treated as approved or returned
    Then nothing is approved and nothing is returned
    And nothing passes to publication

  Scenario: An approved retirement passes to publication and the standard applies until then
    Given the Technical Team has proposed the retirement of an approved, published standard
    When the Management Team approves the retirement by consensus with the CTO's agreement
    Then the retirement passes to Standards publication and versioning, with any successor it names
    And until the retirement is approved, the standard still applies

  Scenario: Each of the Technical Team's three proposals is a separate decision
    Given the Technical Team has proposed a contract template, an error scheme and graph types
    When Standards takes the proposals
    Then each is decided separately, by Management Team consensus with the CTO's agreement
    And each is decided only after the check against Business Support's security policies and Compliance's obligations
    And until a proposal is decided it is a proposal and not an approved standard

  Scenario: The graph-types decision covers the node and edge types only
    Given the Technical Team's graph types are put to Standards for decision
    When the Management Team decides them by consensus with the CTO's agreement
    Then the decision covers the 11 node types and 11 edge types of the schema
    And the props conventions (mode, abstract journeys and deviations, branches) are not part of it
    And those conventions stay Technical Team proposals

  Scenario: Approval changes no published security policy
    Given a proposed standard carries a security policy Security policy & risk has published
    When the proposal is decided in Standards
    Then the published security policy is unchanged
    And Standards keeps no version of the security policy of its own
    And a change to the security policy is for Security policy & risk
