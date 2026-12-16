# Approval round 6: contracts (brief)

The Board's choices (16 December 2026):

- **What approval covers:** only the terms a decision settles, as in round 5c. Every other term stays in the contract, marked **proposed**.
- **Steward:** a capability contract's steward is its capability entry's steward. A contract between two domains is stewarded by the **providing side**: the steward of the capability that provides the service. A change to it still needs the consent of the other side's agent.
- **Error vocabularies:** a code is approved when a term of an approved contract uses it. Codes no approved term uses stay draft.
- **Review:** each home domain's agent reviews its own contracts, and a contract between two domains also goes to the other side's agent. Then the teams consent, the Management agents agree for Governance, and The Board confirms, as in round 5c.

**Scope:** 949 contracts (699 capability contracts, counting the 6 slots, and 250 contracts between domains) and the four error vocabularies. Your list is `lists/<your-agent-name>.md`. A contract between domains is listed for its providing side (the `context_map_link` `from` side) and, separately, for the other side.

## Decided or proposed

A **term** is a numbered precondition or guarantee, or a row of a table (inputs, outputs, error behaviour, exposed, required, permitted interactions, shared meaning). A term is **decided** when it follows from one of these:

- a recorded decision: a domain map's Decisions from review, a `decisions-steward-survey.md`, or the open registers' confirmations and Board answers;
- an accepted policy or invariant (round 5a);
- the capability's accepted entry (round 5b), other than "How it is done" and its open questions;
- a decided scenario of the accepted specification (round 5c: a scenario not tagged `@proposed`);
- an accepted role or journey (round 4), or a context-map row.

A term is **proposed** when it rests on anything else: the mode or provider, an open question, a `@proposed` scenario, a figure still to be set, or nothing in the record. A row whose code is in the `undecided` class records an open question: list it as proposed.

## What to flag

1. **Proposed:** a term that is not decided. Give the section and the term (its number, or the first cell of its row) and why.
2. **Contradiction:** a term contradicts a recorded decision, the accepted entry or a decided scenario. Give the fix (exact old -> new text), citing the source.
3. **Header:** `capability`, `graph_nodes`, `sources`, the "Related capabilities" or "Links" sections, or an open question a decision has since settled, are wrong or out of date.
4. **Wording:** a subdomain or domain acts, a person is named, a vendor or technology is named, or one country's law is stated as universal.

For a contract between domains you provide, also give its **steward**: the accepted role (an `Actor` id from the graph) accountable for the capability on your side that provides what the contract carries. If the contract's Owner section names the other side as owner, say so instead.

For a contract between domains where you are the **other side**, flag only what misstates your side: what you send or receive, your roles, your terms, your decisions.

Leave status, version, steward and decision to the script. Every term you do not list is taken as decided, so list every proposed one. Cite the file and the row for every finding. Invent nothing. Where a fix is not plain from the record, say "open" and give no text.

## Findings file

Write `findings/<your-agent-name>.md` in this format:

```
# Round 6 findings: <agent>

Contracts reviewed: N (own C, other side O). Proposed terms: P. Other findings: F.

## Findings
| Contract id | Section | Term | Kind (1-4) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |

## Stewards of contracts between domains
| Contract id | Steward (role id) | Source |
```
