---
id: mgmt:catalog/contract/shareholder-vote-administration
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/shareholder-vote-administration
graph_nodes: [mgmt:capability/shareholder-vote-administration]
sources:
  - mgmt:catalog/capability/shareholder-vote-administration
  - mgmt:catalog/specification/shareholder-vote-administration
  - mgmt:catalog/contract/corporate-restructuring-and-transactions
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8 and 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 16)
---

# Shareholder vote administration: capability contract

Promises shareholders and investors, and the lead of the matter voted on, that a vote is organized, that nothing goes out and no outcome stands until the accountable role holder has approved the materials and certified the outcome, and that the outcome is passed on as certified. It decides neither the matter nor whether the matter needs a vote. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter needing a vote | The corporate action put to shareholders or investors, and that it has been identified as needing their approval | *Proposed:* Open: Governance (Board reporting) or Strategy (Corporate restructuring and transactions) in `mgmt:journey/shareholder-vote`, stage 1; no context-map row carries it (entry, open question 4) | no | always |
| Those entitled to vote | Who may vote and what each holds, read from the shareholder register | Governance (Corporate records keeping): the shareholder register sits with the corporate records in Governance (Strategy & Governance 8). Open: no context-map row is named for reading it (open question 2) | yes: identity and holdings of shareholders and investors | always |
| *Proposed.* The rules of the vote | Notice, quorum, the majority needed, consent in writing. Open: not recorded (entry, open question 2) | Open (the charter, investor agreements and law) | no | always |
| That the materials have passed the disclosure gate | That the notice and voting materials are approved under the disclosure policy | Governance and Compliance. *Proposed:* Open: by which link (entry, open question 7) | no | before the notice goes out |
| *Proposed.* The approval of the voting materials | That the accountable role holder has approved the notice and materials | Investor relations officer | no | always, before anything goes out |
| The votes cast | How each of those entitled voted | Existing investors & shareholders (external party, through an anti-corruption layer); held in Existing investor relations | yes | for the count |
| *Proposed.* The certification of the outcome | That the accountable role holder has certified the counted outcome | Investor relations officer. Open: whether the Corporate secretary certifies (entry, open question 5) | no | always, before an outcome is passed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The notice and voting materials | The notice of the vote and what is to be voted on, as approved (context map: "Reports, votes, feedback") | Existing investors & shareholders (external party, through an anti-corruption layer) | yes (sent to named holders) |
| The certified outcome, for the corporate records | The outcome as certified | Governance (Corporate records keeping). Open: no context-map row carries it (entry, open question 4) | *Proposed:* Open: whether it shows how a named investor voted |
| The certified outcome, for reporting | The outcome as certified | Existing investor relations (Investor reporting; same subdomain) | *Proposed:* Open, as above |
| *Proposed.* The certified outcome, for the matter's lead | The outcome as certified | Open: Strategy for a company-level transaction; no row carries it | Open, as above |

## Preconditions

1. A matter has been identified as needing shareholder or investor approval (specification, first scenario, first Given; `mgmt:journey/shareholder-vote`, stage 1). Open: which matters do, and who establishes it (entry, open question 1).
2. Those entitled to vote are known (first scenario, second Given), from the shareholder register kept with the corporate records in Governance (Strategy & Governance 8).
3. *Proposed.* The rules of the vote are known. Open: nothing recorded makes this true (entry, open question 2); no scenario.
4. The notice and voting materials have passed the disclosure gate (context map, section 3; `mgmt:journey/shareholder-vote`, stage 2).

## Guarantees

1. A matter identified as needing approval is put to a vote and the outcome of the vote is recorded ("A matter that needs shareholder or investor approval is put to a vote and its outcome is recorded").
2. *Proposed.* Nothing is sent to shareholders or investors until the accountable role holder has approved the notice and voting materials ("Voting materials do not go out until a role holder has approved them"; rests on the capability's candidate mode).
3. *Proposed.* Nothing is passed on as the outcome of a vote until the accountable role holder has certified it ("An outcome stands only once a role holder has certified it"; rests on the capability's candidate mode).
4. The certified outcome is passed on to be recorded in the corporate records and to be reported to investors, as it was certified ("The certified outcome is passed on to be recorded and reported"; rests on `mgmt:journey/shareholder-vote`, accepted in approval round 4b).
5. Organizing a vote decides neither whether the matter needs a vote nor the matter itself; the matter is decided only by the votes cast, and no outcome is given that the vote did not give ("Organizing a vote decides neither the matter nor whether it needs a vote").

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A vote is asked for and the matter has not been identified as needing one | `mgmt.not-ready.vote-matter-not-identified` (*new*) | No vote is organized on it (guarantee 5) | Take the matter to where it is identified (Governance or Strategy) |
| *Proposed.* The rules of the vote (who may vote, notice, quorum, majority, consent in writing) are needed and not recorded | `mgmt.undecided.shareholder-vote-rules-not-recorded` (*new*) | No notice goes out and no outcome is certified on an assumed rule | Stops and raises the open question (entry, open question 2) |
| The notice is to go out and the materials have not passed the disclosure gate | `mgmt.not-ready.disclosure-gate-not-passed` | Nothing goes out | Take the materials through the disclosure gate |
| *Proposed.* The notice is to go out and the accountable role holder has not approved the materials | `mgmt.not-ready.voting-materials-not-approved` (*new*) | Nothing goes out (guarantee 2) | Take the materials to approval |
| *Proposed.* The accountable role holder declines the materials | `mgmt.declined.voting-materials-not-approved` (*new*) | The materials do not stand and nothing goes out | Change the materials and propose them again |
| *Proposed.* The outcome is asked for, or is to be passed on, and it is not certified | `mgmt.not-ready.vote-outcome-not-certified` (*new*) | Nothing is passed on as the outcome (guarantee 3) | Wait for the certification |
| *Proposed.* The count or the outcome is disputed | `mgmt.undecided.vote-outcome-disputed` (*new*) | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The matter is withdrawn before the vote is held | `mgmt.withdrawn.vote-matter-withdrawn` (*new*) | No outcome is certified. Open: what those already given notice are told | Open |
| *Proposed.* A vote is asked about and none was organized on that matter | `mgmt.not-found.shareholder-vote-not-found` (*new*) | Nothing is returned as a vote or an outcome | Checks the matter |

`mgmt.undecided.corporate-transaction-approval` and `mgmt.undecided.share-register-not-located` are no longer raised here (open register 2, Confirmation 16): a company-level transaction is signed only on the board's resolution and any required vote, and whether a vote is required is identified where the matter is led, not here (Strategy & Governance 9; guarantee 5; `mgmt.not-ready.vote-matter-not-identified` covers a matter not yet identified); the shareholder register sits with the corporate records in Governance (Strategy & Governance 8).

*Proposed.* A vote that does not approve the matter is an outcome, not an error: it is certified and passed on as it is. What the matter's lead then does is open (entry, open question 6).

## Rules enforced

- Management context map, section 3 (no catalog entry yet; the disclosure policy sits in Governance): precondition 4.
- `mgmt:catalog/policy/product-level-and-company-level-moves`: guarantee 5 (the transaction is led and decided in Strategy; the vote neither leads nor replaces it).
- No rule of the vote itself is enforced, because none is recorded (precondition 3).

## Related capabilities

Edges to other capabilities of the journey *Company-level restructuring, merger, acquisition or exit* (`mgmt:journey/company-restructuring-or-transaction`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Board reporting (`mgmt:capability/board-reporting`) | precedes | Shareholder vote administration | Order only: board approval at stage 4, the vote at stage 5. Not `requires`: which transactions need the board, a vote or both is not recorded |
| Corporate records keeping (`mgmt:capability/corporate-records-keeping`) | precedes | Shareholder vote administration | Order only: stage 4 before stage 5 |

The edge "Investor reporting requires Shareholder vote administration" is in the investor reporting contract.

## Links

- Capability entry: [`../capabilities/shareholder-vote-administration.md`](../capabilities/shareholder-vote-administration.md)
- Specification: [`../specifications/shareholder-vote-administration.feature`](../specifications/shareholder-vote-administration.feature)
- Rules: [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md)
- Decisions: Management domain map, Decisions from review, "Is investor relations its own domain?"; "Where do changes to the board's membership (adding and removing board members) sit?"
- Cross-domain contracts it relies on: none written and none exists. No context-map row carries the matter in or the certified outcome out (open question 2).

## Open questions

1. Precondition 3 has no source that makes it true: the rules of a vote are not recorded (entry, open question 2). Until they are, every operation that sends a notice or certifies an outcome is open. Precondition 2 is settled in where the register sits (Strategy & Governance 8). Which transactions need a stockholder vote under Delaware law and the charter is evidence not in the RAG; it is for the matter's lead to identify, not for this capability.
2. No context-map row carries the matter needing a vote to Existing investor relations, the shareholder register from Governance to Existing investor relations, or the certified outcome to Governance or to the matter's lead (entry, open question 4).
3. Who certifies: the Investor relations officer (the capability's accountable role) or the Corporate secretary (entry, open question 5).
4. Whether a recorded or reported outcome shows how a named investor voted. The personal-data cells follow from the answer.
5. `mgmt.not-ready.disclosure-gate-not-passed` is defined in `errors.md` for a covenant report; it is reused here with the same meaning for voting materials, and its wording there needs widening.
