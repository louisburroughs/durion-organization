# id: mgmt:catalog/specification/code-of-conduct-application
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-consensus-facilitator
# capability: mgmt:capability/code-of-conduct-application
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Decisions from review: "Who sets the code of conduct and the
#          conflict-of-interest rule for consensus decisions?"; "Who handles a complaint about a Management Team member?";
#          "Who decides the outcome of a complaint about a Management Team member?"; "Where does investigating a complaint
#          about a Management Team member sit?"), ontologies/management/domain-models/journey-map.md
#          (mgmt-code-of-conduct-in-team, stages 1 and 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 8, 9, 11, as amended in review)
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance,
#        mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
# Not covered, because undecided: how a referral reaches Governance or Employment & separation (no agreed message); who
# decides that a concern has not been settled; no code in force. See Open questions in
# capabilities/code-of-conduct-application.md.
# The last scenario rests on the capability's candidate mode (human-only), which is not agreed.
Feature: Code of conduct application
  Applying the code of conduct set in Governance to the Management Team's own members and its own decisions.

  Scenario: The team measures a conduct concern against the code Governance sets
    Given a conduct concern arises in the Management Team's own work or decisions
    When the Management Team consensus facilitator recognizes the concern against the code of conduct
    Then the concern is measured against the code of conduct set in Governance
    And the team applies no code of its own in its place

  Scenario: A concern that is not a complaint is settled in conversation
    Given a conduct concern in the team's own work is not a complaint
    When the members concerned settle it in conversation, with Business Support coaching if they ask for it
    Then only the fact that the concern is closed is recorded
    And nothing said in the conversation or the coaching is recorded
    And nothing is referred to Governance

  Scenario: A complaint about a Management Team member is referred to Governance
    Given a conduct concern in the team's work is a complaint about a Management Team member who does not work in Governance
    When the concern is referred
    Then the complaint goes to Governance, where complaints about Management Team members are received
    And this holds whether or not the member is a C-level executive

  Scenario: A concern the members have not settled is referred like a complaint
    Given a conduct concern in the team's own work is not a complaint
    And the members concerned have not settled it
    When the concern is referred
    Then it goes to Governance's intake, or to complaint intake in Employment & separation if it is about someone working in Governance

  Scenario: A complaint or concern about someone working in Governance goes to Employment & separation
    Given a complaint, or a concern not settled, is about someone working in Governance
    When it is referred
    Then it goes to complaint intake in Employment & separation
    And it is not referred to Governance's intake

  Scenario: A concern about the whole Management Team goes to Employment & separation
    Given a conduct concern is about a decision the whole Management Team took
    When it is referred
    Then it goes to complaint intake in Employment & separation
    And it is not referred to Governance's intake

  Scenario: Another member holds the facilitator role when the facilitator is the subject
    Given a conduct concern is about the member who holds the Management Team consensus facilitator role
    When the code of conduct is applied to it
    Then another member holds the consensus facilitator role for the case

  Scenario: The team neither investigates the complaint nor decides its outcome
    Given a complaint about a Management Team member has been referred to Governance
    When the team goes on with its work
    Then the team does not investigate the complaint
    And the outcome is not decided by the team's consensus
    And the team is told nothing of the complaint by this capability

  Scenario: A concern about someone outside the Management Team is not referred to Governance
    Given a conduct concern in the team's work is about someone who is not a Management Team member
    When the concern is to be passed on as a complaint
    Then it is not referred to Governance
    And complaint intake in Employment & separation is where it is received

  @proposed
  Scenario: A person applies the code to a colleague
    Given a conduct concern about a member is before the team
    When the code of conduct is applied to it
    Then a person applies it
    And no AI agent judges the concern or refers the complaint
