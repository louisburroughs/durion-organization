# id: bss:catalog/specification/external-training-programme-sourcing
# status: draft
# steward: TBD
# capability: bss:capability/external-training-programme-sourcing
# Roles named here are candidate roles from the graph; none is agreed.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 7 and 9)
Feature: External training programme sourcing
  Programmes and materials from outside training providers are searched for,
  judged for fit and adapted to Durion's practices. The training gap is
  identified elsewhere, in the materials feedback and upkeep work.

  Scenario: An outside programme is adapted to Durion's practices before teams use it
    Given a training gap that in-house material does not cover has been stated
    And the people-practice trainer has judged that a training provider's programme fits the gap
    And the programme and materials have been obtained from the training provider
    When the programme is adapted
    Then the adapted programme is stated in Durion's practices
    And the training provider's terms have not become Business Support's own
    And the adapted programme is with the people-practice training that teams receive

  Scenario: What an adapted programme says about roles and pay matches the frameworks
    Given the Management Team has published its role and pay frameworks
    When an outside programme is adapted
    Then what the adapted programme says about roles and pay matches the frameworks

  Scenario: The fit of a provider's programme is judged by a person
    Given a training gap has been stated
    And training providers and their programmes have been searched and compared
    When the comparison is relied on to bring a programme in
    Then the people-practice trainer has judged the provider's quality and fit

  Scenario: A decision not to adopt is recorded
    Given a training gap has been stated
    And training providers and their programmes have been searched and compared
    When the people-practice trainer judges that no programme fits the gap
    Then a decision not to adopt an outside programme is recorded
    And no outside programme is brought into use

  Scenario: Searching and comparing commits Durion to nothing
    Given training providers and their programmes have been searched and compared
    When the people-practice trainer judges that a programme fits the gap
    Then no contract has been signed and nothing has been bought by that judgment
    And the provider's security and privacy check, the contract and the purchase are carried out by their own capabilities

  Scenario: The people-practice trainer decides adoption and buys within the agreed budget
    Given the people-practice trainer has judged that a training provider's programme fits the gap
    When the programme is to be adopted
    Then the trainer's judgment is the decision to adopt, with no consensus of the Business Support Team per programme
    And the programme is bought from the Business Support Team's agreed budget within the Management Team's limits
    And the Management Team's Payables pays the provider
