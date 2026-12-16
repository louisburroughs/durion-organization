---
id: mgmt:catalog/contract/supplier-claim-pursuit
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/supplier-claim-pursuit
graph_nodes: [mgmt:capability/supplier-claim-pursuit]
sources:
  - mgmt:catalog/capability/supplier-claim-pursuit
  - mgmt:catalog/specification/supplier-claim-pursuit
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/outside-counsel-instruction
  - mgmt:catalog/contract/dispute-settlement-and-resolution
  - mgmt:catalog/contract/corporate-vendor-management
  - bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim
  - mgmt:catalog/contract/accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-19)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-24, mgmt3-068; R-18, mgmt3-095)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-01, mgmt4-061)
---

# Claim pursuit: capability contract

Promises the corporation that a claim it has against a supplier or any other party is pursued from Disputes & claims, only on a person's decision, with the legal judgement left to outside counsel, with Business Support supporting and not directing, and with nothing agreed with the other party here: the claim's end is passed to dispute settlement and resolution. Who decides to pursue was decided on 7 December 2026 (steward survey Risk & Compliance 13); when counsel is needed is open. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The claim record | Who claims what against whom, how it arrived and where its handling stands | Disputes & claims (`mgmt:capability/lawsuit-and-claim-intake`) | yes where the other party is a person; held in Disputes & claims | always |
| The contract facts for a vendor claim | The contract, its terms and the record of the issue (the vendor relationship and performance record) a claim against a vendor of the corporation rests on | Procurement, handed over by the Corporate buyer (`hand-over-contract-facts` in `mgmt:capability/corporate-vendor-management` and `mgmt:capability/shared-vendor-contract-ownership`), on the row Procurement to Disputes & claims, "Contract facts for a vendor claim" (The Board, second confirmation cycle, C-19, 10 December 2026); kept with the claim record at intake | no, unless a vendor is one person (open) | for a claim against a corporate or shared vendor |
| *Proposed.* A team's report of a supplier failure | That a supplier a Product Team bought from has failed it | A Product Team's Purchasing & outside services (graph edge). Open: no context-map row carries it | Open | for such a claim. Open: whether the team pursues it itself (entry, open question 5) |
| A fraud finding that caused a loss | That a party owes the corporation for a loss found in an investigation | Accounting & financial reporting (`mgmt:capability/financial-fraud-investigation`; journey stage 1), straight to Disputes & claims (steward survey Risk & Compliance 15), on the row Accounting & financial reporting to Disputes & claims | Open | for such a claim |
| Legal advice and case support | The supplier contract and its history, legal analysis and earlier advice the claim needs | Business Support Team (context-map row "Legal advice and case support on disputes and litigation"; `bss:capability/dispute-case-support`; graph edge to Contract support) | Open | when supplied |
| The assessment of the claim | What the claim rests on and what it may recover, prepared with AI help; never a decision | Disputes & claims (this capability) | as the claim record | before a decision |
| The decision to pursue | Whether a person has decided to pursue the claim, and how hard | Within the delegated limit (1% of the annual operating budget per matter; fourth open register, P-01), the Disputes and claims lead (`mgmt:role/disputes-and-claims-coordinator`, relabelled by R-18); above it, the CEO once Governance lists it; a material matter (5%, or the other P-24 grounds), the board (steward survey Risk & Compliance 13; third open register, P-24) | no | before any pursuit |
| That outside counsel is instructed | Which counsel acts for the corporation in the claim | Disputes & claims (`mgmt:capability/outside-counsel-instruction`) | no: the firm, not a person | for a hand-over to counsel. *Proposed:* Open: when counsel is needed (entry, open question 2) |
| Counsel's advice and report | Counsel's assessment, the representation given, and what has happened in the pursuit | External legal counsel (external party, through Disputes & claims' anti-corruption layer; context map, section 3) | Open: depends on the claim | as the pursuit runs |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The assessment, for a decision | The prepared assessment of the claim | The person who decides: in Disputes & claims within limits; above a limit, to Governance for the CEO; a material matter, for the board (steward survey Risk & Compliance 13), on the row Disputes & claims to Governance ("A settlement or pursuit above a limit ...") | as the claim record |
| The pursuit decision | Whether the claim is pursued and how hard, and who decided | Held in Disputes & claims, with the claim record | no |
| The direction to counsel | How the corporation wants the claim pursued | External legal counsel (external party, through the anti-corruption layer) | Open: depends on the claim |
| The record of the pursuit | The decision, the directions given, counsel's advice and reports, and where the pursuit stands | Held in Disputes & claims, with the claim record | yes where the other party is a person |
| The matter, for its end | That the claim has reached recovery, a settlement or a decision to abandon it | Disputes & claims (`mgmt:capability/dispute-settlement-and-resolution`, Inputs) | as the claim record |

## Preconditions

1. A claim by the corporation against a supplier or another party is recorded in Disputes & claims (`mgmt:catalog/contract/lawsuit-and-claim-intake`, guarantees 1 and 4; scenarios "A claim is pursued only on a person's decision" and "A claim against a party other than a supplier is pursued in the same way", Given).
2. For any pursuit: a person has decided to pursue the claim ("A claim is pursued only on a person's decision"): within delegated limits in Disputes & claims, above a limit the CEO, for a material matter the board (steward survey Risk & Compliance 13).
3. For a hand-over to counsel: outside counsel has been instructed for the claim (`mgmt:capability/outside-counsel-instruction`, guarantee 1; scenario "The legal judgement in pursuing the claim comes from outside counsel", second Given).

## Guarantees

1. A claim is pursued only on a person's decision, which is recorded with the claim; an AI assessment or a draft alone starts nothing ("A claim is pursued only on a person's decision").
2. A claim of the corporation is pursued in Disputes & claims whoever the other party is ("A claim against a party other than a supplier is pursued in the same way"; policy, points 1 and 3).
3. The legal judgement in the pursuit is outside counsel's: direction reaches counsel only from Disputes & claims, counsel's advice and reports are recorded with the claim, and no legal judgement is given here ("The legal judgement in pursuing the claim comes from outside counsel"; policy, point 6).
4. What Business Support supplies supports the pursuit and directs nothing; whether and how the claim is pursued is decided in Disputes & claims ("Business Support's Legal domain supports the pursuit and does not direct it"; policy, point 2).
5. Nothing is agreed with the other party here: recovery, a settlement or a decision to abandon is passed to dispute settlement and resolution ("Bringing the claim to its end is passed to dispute settlement and resolution"; `mgmt:catalog/contract/dispute-settlement-and-resolution`, Inputs).
6. A decision to pursue is taken in Disputes & claims only within delegated limits; above a limit it goes to the CEO once Governance has listed it, and a material matter to the board ("A pursuit above a delegated limit is decided by the CEO"; steward survey Risk & Compliance 13).

## Error behaviour

Codes are *new* unless marked; new ones are proposed in this run's notes and are not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question. A supplier failure is pursued only once it is recorded as a claim (precondition 1), and the contract facts reach Disputes & claims on the row Procurement to Disputes & claims (The Board, second confirmation cycle, C-19, 10 December 2026). `mgmt.undecided.vendor-issue-to-claim-handover` is raised here again, narrowed to the point still open, when a vendor issue or a finding that a supplier owes the corporation becomes a claim (third open register, mgmt3-044).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Something is asked of a claim that is not recorded | `mgmt.not-found.claim-not-found` (existing) | Nothing is pursued or recorded | Checks which claim is meant, or has it taken in |
| A claim is to be pursued, or direction handed to counsel, and no person has decided to pursue it (an AI agent, or an assessment alone) | `mgmt.not-permitted.claim-pursued-without-a-persons-decision` | Nothing is pursued (guarantee 1) | Takes the assessment to the person who decides |
| Someone outside Disputes & claims is to pursue a claim of the corporation, or to direct its pursuit | `mgmt.not-permitted.claim-pursued-outside-disputes-claims` | No pursuit is directed from there (guarantees 2 and 4) | Brings the claim to Disputes & claims |
| Direction is to be handed to counsel and no outside counsel is instructed for the claim | `mgmt.not-ready.outside-counsel-not-instructed` (existing) | Nothing is handed over (precondition 3) | Has counsel instructed (Outside counsel instruction) |
| Something is to be agreed with the other party as part of pursuing the claim | `mgmt.declined.settlement-not-agreed-in-claim-pursuit` | Nothing is agreed (guarantee 5) | Takes it to dispute settlement and resolution |
| *Proposed.* Outside counsel does not act or does not report | `mgmt.provider-unavailable.outside-counsel-not-delivering` (existing) | The record shows what was handed over and that nothing has come back | Open: takes it up under the engagement (Outside counsel instruction) |
| *Proposed.* A supplier failure is raised for pursuit and whether it has become a claim is not defined (the hand-over once it is one is decided, C-19) | `mgmt.undecided.vendor-issue-to-claim-handover` (existing; meaning narrowed by the third open register, mgmt3-044) | Nothing is pursued on an assumed point | Stops and raises the open question; the matter goes to intake to be confirmed as a claim |
| *Proposed.* The dollar value of the delegated limit (1% of the annual operating budget per matter) or of the material line (5%) is needed and has no value because the first operating budget is not yet approved, or the CEO's decision on it is not yet on Governance's list (who decides is decided: the Disputes and claims lead inside the limit, the CEO in between, the board for a material matter; third open register, P-24 and R-18; the shares, fourth open register, P-01) | `mgmt.undecided.claim-pursuit-decision-authority` (meaning narrowed again, see apply-4 notes) | Nothing is pursued on an assumption (guarantee 6) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It must be known whether outside counsel is needed for this pursuit | `mgmt.undecided.counsel-need-for-claim-pursuit` | Nothing is assumed about counsel | Stops and raises the open question (entry, open question 2) |
| *Proposed.* What must be done by when depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 2 (points 1 and 3), guarantee 3 (point 6), guarantee 4 (point 2).
- Guarantee 1 rests on the decided scenario "A claim is pursued only on a person's decision", not on a catalog rule.
- No external constraint is enforced: no law on limitation periods, demands, notice or the protection of legal communications is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/supplier-or-third-party-claim`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Claim pursuit | requires | Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | Precondition 1 holds only because intake recorded the claim (stage 2 before stage 3) |
| Dispute case support (`bss:capability/dispute-case-support`) | precedes | Claim pursuit | Order only: stage 2 before stage 3; the support may go on as the pursuit runs (context-map row) |
| Claim pursuit | parallel_with | Outside counsel instruction (`mgmt:capability/outside-counsel-instruction`) | Both are used at stage 4; counsel is engaged "where needed", so not every pursuit requires it (open question 2) |
| Claim pursuit | precedes | Dispute settlement and resolution (`mgmt:capability/dispute-settlement-and-resolution`) | The matter is passed on for its end (guarantee 5; stage 4 before stage 5). Not `requires`: that capability also takes matters from Defence direction |

No edge to the stage 1 capabilities (Corporate vendor management, Team vendor management, Financial fraud investigation): what they report reaches Lawsuit and claim intake (the contract facts from Procurement and the fraud finding from Accounting & financial reporting on their rows; a team's report on no row). No edge to Contract obligation advice: which Legal capability supplies the "legal advice" on the row is not recorded.

## Links

- Capability entry: [`../capabilities/supplier-claim-pursuit.md`](../capabilities/supplier-claim-pursuit.md)
- Specification: [`../specifications/supplier-claim-pursuit.feature`](../specifications/supplier-claim-pursuit.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Who owns disputes and litigation ...?", "Which Management subdomain holds disputes and litigation?", "Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers?" and "Does the Management Team get its legal advice in-house or from an outside expert service?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`](../../../business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md) (Business Support Team, draft); Business Support owns what is exposed. External legal counsel is an external party, not a domain. [`procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`](procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md) (Procurement; C-19) and [`accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss`](accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss.md) (Accounting & financial reporting). No row carries a Product Team's report.

## Open questions

1. *Decided (steward survey Risk & Compliance 13):* by delegated limits (guarantee 6). The limits and what makes a matter material are not set (entry, open question 1).
2. When outside counsel is needed (entry, open question 2).
3. The reports that start a claim (entry, open question 3). *Decided:* the row from Accounting & financial reporting (steward survey Risk & Compliance 15) is drawn, and the contract facts for a vendor claim come on the row Procurement to Disputes & claims (The Board, second confirmation cycle, C-19). Still no row for a Product Team's report of a supplier failure.
4. The Business Support row is one-way, and which Legal subdomain supplies the supplier contract is not recorded (entry, open question 4).
5. Whether a team's own supplier claim is pursued here (entry, open question 5).
6. No context-map row carries the outcome to Procurement for supplier risk (entry, open question 6).
7. Privilege with AI assistance (entry, open question 8).
