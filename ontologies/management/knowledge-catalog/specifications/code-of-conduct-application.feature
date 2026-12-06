# id: mgmt:catalog/specification/code-of-conduct-application
# status: draft
# steward: TBD
# capability: mgmt:capability/code-of-conduct-application
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Decisions from review: "Who sets the code of conduct and the
#          conflict-of-interest rule for consensus decisions?"; "Who handles a complaint about a Management Team member?";
#          "Who decides the outcome of a complaint about a Management Team member?"; "Where does investigating a complaint
#          about a Management Team member sit?"), ontologies/management/domain-models/journey-map.md
#          (mgmt-code-of-conduct-in-team, stages 1 and 2)
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance,
#        mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
# Not covered, because undecided: what the team may handle itself short of a complaint; how a referral reaches Governance;
# a concern about the consensus facilitator role holder; no code in force. See Open questions in
# capabilities/code-of-conduct-application.md.
# The last scenario rests on the capability's candidate mode (human-only), which is not agreed.
Feature: Code of conduct application
  Applying the code of conduct set in Governance to the Management Team's own members and its own decisions.

  Scenario: The team measures a conduct concern against the code Governance sets
    Given a conduct concern arises in the Management Team's own work or decisions
    When the Management Team consensus facilitator recognizes the concern against the code of conduct
    Then the concern is measured against the code of conduct set in Governance
    And the team applies no code of its own in its place

  Scenario: A complaint about a Management Team member is referred to Governance
    Given a conduct concern in the team's work is a complaint about a Management Team member
    When the concern is referred
    Then the complaint goes to Governance, where complaints about Management Team members are received
    And this holds whether or not the member is a C-level executive

  Scenario: The team neither investigates the complaint nor decides its outcome
    Given a complaint about a Management Team member has been referred to Governance
    When the team goes on with its work
    Then the team does not investigate the complaint
    And the outcome is not decided by the team's consensus

  Scenario: A concern about someone outside the Management Team is not referred to Governance
    Given a conduct concern in the team's work is about someone who is not a Management Team member
    When the concern is to be passed on as a complaint
    Then it is not referred to Governance
    And complaint intake in Employment & separation is where it is received

  Scenario: A person applies the code to a colleague
    Given a conduct concern about a member is before the team
    When the code of conduct is applied to it
    Then a person applies it
    And no AI agent judges the concern or refers the complaint
