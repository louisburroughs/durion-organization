---
id: mgmt:catalog/capability/shareholder-vote-administration
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/shareholder-vote-administration]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Existing investor relations; Governance, the corporation's own records; Decisions from review, board membership changes)
  - ontologies/management/domain-models/context-map.md (section 1, links of Existing investor relations; section 3, Existing investors & shareholders)
  - ontologies/management/domain-models/journey-map.md (Company-level restructuring, merger, acquisition or exit; Holding a shareholder or investor vote; Raising capital from new investors, stage 8 gap)
  - mgmt:catalog/capability/corporate-restructuring-and-transactions
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
---

# Shareholder vote administration

Organizes shareholder and investor votes and records their outcomes.

## Where it sits

Existing investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Whether a matter needs a vote is identified elsewhere (in the candidate journey `mgmt:journey/shareholder-vote`, stage 1, by Board reporting and Corporate restructuring and transactions); the corporation's own records, where the outcome is kept, sit in Governance (`mgmt:capability/corporate-records-keeping`).

This is a vote of shareholders and investors on a corporate action. It is not a way for a team to decide: teams decide by consensus, and a vote or tie-breaker never settles a team's collective matter (`pt:catalog/invariant/consensus-not-voting`).

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: none named in the graph.
- In `mgmt:journey/shareholder-vote`, the Corporate secretary takes part in the notice and voting materials (stage 2) and records the outcome (stage 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: notices, counting and records follow rules; a role holder approves the materials and certifies the outcome.

## Starts when

A corporate action needs shareholder or investor approval under the charter, investor agreements or law (trigger of the candidate journey `mgmt:journey/shareholder-vote`), and the matter has been identified as needing a vote.

In `mgmt:journey/company-restructuring-or-transaction`, stage 5 ("Shareholder vote where required"), it starts after the board's approval (stage 4), where the transaction needs a vote. Which transactions do is not recorded: the stage carries the gap "Which transactions need a shareholder vote depends on Delaware law and the corporate documents, which are not yet in the RAG".

## Ends when

The vote has been held, its outcome certified by the accountable role holder and passed on to be recorded in the corporate records and reported to investors (outcome of `mgmt:journey/shareholder-vote`: "The vote outcome is recorded in the corporate records and acted on").

## Exceptions

Each is an open question, except the one marked settled.

- Whether the matter needs a vote at all is not established (Open questions 1).
- The rules of the vote (who may vote, notice, quorum, the majority needed, consent in writing) are not recorded (Open questions 2).
- Who is entitled to vote: *settled* in where it is read; the shareholder register sits with the corporate records in Governance (Strategy & Governance 8; Open questions 3).
- The vote does not approve the matter: what then happens to the transaction sits with its lead, not here.
- A shareholder or investor disputes the count or the outcome.
- The matter is withdrawn before the vote is held.

## Rules it depends on

- "Reports, votes, feedback" (Management context map, external parties: Existing investors & shareholders, Existing investor relations); "votes" in the domain map's row for Existing investor relations. No rule of the vote is recorded.
- "Anything leaving the company passes the disclosure gate in Governance and Compliance" (context map, section 3): notices and voting materials leave the company. `mgmt:journey/shareholder-vote`, stage 2, uses Disclosure policy.
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft): the transaction voted on is led and decided there, not here.
- No policy or invariant of its own was written: the rules of a vote would come from Delaware (US) law, the charter and the investor agreements, none of which is in the RAG.

## Used by

- `mgmt:journey/company-restructuring-or-transaction`, stage 5, "Shareholder vote where required".
- Also, per the graph, not examined in full: `mgmt:journey/shareholder-vote` (stages 2 and 3; the home journey) and `mgmt:journey/board-membership-change` (stage 3).

## Specification

[`../specifications/shareholder-vote-administration.feature`](../specifications/shareholder-vote-administration.feature)

## Contract

[`../contracts/shareholder-vote-administration.md`](../contracts/shareholder-vote-administration.md) (draft). No cross-domain contract was written: no context-map row carries a matter for a vote to Existing investor relations or a certified outcome to Governance (Open questions 4).

## Personal data

Yes. Who is entitled to vote, what each holds and how each voted are facts about investors and shareholders, who may be persons. They are held in Existing investor relations; the share register itself sits with the corporate records in Governance (Strategy & Governance 8). The contract flags them. Whether a recorded outcome shows how a named investor voted is open.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. See the run notes, evidence needed.

## Open questions

1. **Which matters need a shareholder or investor vote**, and who establishes that for a given matter (journey gap, stage 5; transaction entry, open question 1). Delaware (US) law and the corporate documents are not in the RAG.
2. **The rules of a vote**: who may vote, how much notice, what counts as a quorum, which majority, whether consent may be given in writing instead of at a meeting, and whether classes of investors vote apart. None is recorded, so no scenario states how a count decides.
3. **Where the share register is kept: settled** (Strategy & Governance 8, 7 December 2026; open register 2, Confirmation 16): with the corporate records in Governance. `mgmt.undecided.share-register-not-located` is no longer raised. Still open: no context-map row is named for Existing investor relations to read it.
4. No context-map row carries the matter needing a vote from Governance or Strategy to Existing investor relations, or the certified outcome from Existing investor relations to Governance for the corporate records. The only row from Existing investor relations to Governance carries "the investors' board nominations".
5. What "certifies" means and whether the Corporate secretary, not the Investor relations officer, certifies an outcome for the corporate record. The graph gives the capability one accountable role.
6. What happens when the vote does not approve the matter, or when the count is disputed.
7. Whether the voting materials pass the disclosure gate, by which link, and what the gate tests.
8. Whether "investor votes" under investor agreements (consents of a class of investors) and votes of shareholders are one thing here or two.
