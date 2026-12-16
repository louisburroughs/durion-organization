# Approval round 7: tool designs (brief)

The Board's choices (16 December 2026):

- **What approval covers:** only the operations a decision settles, as in rounds 5c and 6. Every other operation stays in the file, marked **proposed**.
- **Mode and provider stay proposals.** So does the **realization** (build, buy, open source, manual, provider hand-over): it is a sourcing expectation, not a decision. Nothing is built or bought by this round.
- **Steward:** the capability entry's steward (its accountable role). A script sets it.
- **Review:** each home domain's agent reviews its own tool designs. An event that crosses to another domain also goes to the other side's agent. Data Management & Security reviews the personal-data and AI-agent flags of every operation. Then the teams consent, the Management agents agree for Governance, and The Board confirms.
- **Fields:** `status: accepted`, `version: 1.0.0`, `steward` and `decision`, set by a script. An operation or event no decision settles gets `proposed: true` and a `proposed_note`. `open: true` keeps its meaning: the contract leaves the point open.
- **Assembled files** (`permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`) are regenerated from the accepted operations files and their status follows. The hand-written descriptions in the first two are reviewed by the home agents with their own files.
- **The template and method** stay a Technical Team proposal, not an approved standard.

**Scope:** 695 tool designs (`ontologies/<team>/tools/operations/*.yaml`), 3,010 operations and 752 events. Your list is `lists/<your-agent-name>.md`. It carries a pre-check a script made from the accepted contracts and error vocabularies; use it, and read the contract where you need to.

## Decided or proposed

An **operation** is **decided** when all of this holds:

- every precondition and guarantee number it cites is a decided term of the accepted contract (round 6: not marked *Proposed*), and the number still means what the operation needs (round 6 renumbered some);
- its inputs and outputs are decided rows of the contract's tables;
- what it does follows from a recorded decision, an accepted policy, the accepted entry (other than "How it is done"), a decided scenario or a decided contract term;
- it does not exist only because of the mode, the provider or the realization.

An operation is **proposed** when it rests on anything else: a *Proposed* term, an open question (`open: true`), an `undecided` error code, a figure still to be set, the mode, or nothing in the record. An operation that cites one proposed term among decided ones is still proposed; say which term in the note.

An approval block, the `ai_agent` value and the callers follow the mode where no decision names them. Where a recorded decision or a decided term names the approver or says a person must decide, that part is decided; say so. Otherwise it is proposed with the mode, and you need not list it: the script notes on every file that mode, provider and realization are proposals.

An **event** is decided when the contract between domains it cites exists, is accepted, and carries the fact in a decided row. Otherwise it is proposed.

## What to flag

1. **Proposed:** an operation or event that is not decided. Give its id and why in one short line (the term, code or open question it rests on). The pre-check columns give most of these: confirm them, and add those the script cannot see.
2. **Contradiction or stale reference:** an operation contradicts a recorded decision, the accepted contract or a decided scenario; or it cites a precondition or guarantee number, an error code, an event id or a contract that round 6 changed, retired or renumbered. Give the fix (exact old -> new text), citing the source. A retired or missing error code must be replaced or removed.
3. **Header:** `capability`, `contract`, the comment block, `open_questions`, an `open_note` a decision has since settled, or a hand-written description in `permissions.yaml` or `access-capabilities.yaml` are wrong or out of date.
4. **Wording:** a subdomain or domain acts, a person is named, a vendor, product or technology is named, a field name or example value is given, or one country's law is stated as universal.

For an event where you are the **other side**, flag only what misstates your side: what you send or receive, the contract, your roles, your decisions; and whether your own tool design mirrors it.

**Data Management & Security, flag review** (`lists/flags-*.md`): for each operation, flag (kind 5) a fact that is personal data and is not marked, or is marked and is not; and (kind 6) an `ai_agent` value that breaks a recorded decision, an accepted policy (for example on personal data, masking, security or privacy) or a decided contract term. Cite the source. Where no decision covers the case, do not flag it: the value stays a proposal with the mode.

Leave status, version, steward, decision and the `proposed` fields to the script. Every operation and event you do not list is taken as decided, so list every proposed one. Do not change mode, provider or realization. Cite the file and the row for every finding. Invent nothing. Where a fix is not plain from the record, say "open" and give no text.

## Findings file

Write `findings/<your-list-name>.md` as you go, in this format:

```
# Round 7 findings: <list name>

Tool designs reviewed: N. Operations: O (proposed P). Events: E (proposed Q; other side S). Other findings: F.

## Findings
| Operation, event or file id | Kind (1-6) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
```
