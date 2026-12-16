# Round 7 consent, round 1: tech-ai-agent-engineering

## 1. Own findings

Consent to `findings/tech-ai-agent-engineering.md` as written: 20 tool designs, 95 operations (94 proposed), 16 events (all decided), 37 other findings. No row is withdrawn or changed. The record gives no new evidence against any of them.

One note on the three operations named under "For the team's consent" point 2 (`agent-tooling-from-methods/record-method-selection`, `pipeline-automation/propose-pipeline-automation`, `rule-proposal-for-stewards/propose-rule-proposal-method`): they stay proposed under the reading held on A3 below.

## 2. Part A

- **A1: strict.** A draft code is one no decided contract row uses (round 6 accepted only the codes decided rows use, as this round's findings header restates). An operation that cites it rests on an error row that is not decided, and the brief says an operation is proposed when it rests on "nothing in the record" or on "one proposed term among decided ones" (BRIEF.md, "Decided or proposed", paragraph 2). Putting the codes forward for acceptance is a separate choice for Governance, not made in this review.
- **A2: strict.** The row is a contract term marked *Proposed*; the brief's "one proposed term among decided ones is still proposed" covers it. An accepted code does not decide the row that cites it.
- **A3: strict.** The brief lists `open: true` itself among what makes an operation proposed (same paragraph). Where the open point is truly beside the operation, the remedy is A4, not a second meaning of the field.
- **A4: consent.** This review proposes it once already (`agent-led-domain-research/approve-domain-research-method`, findings row on its `open_note`).
- **A5: strict.** The brief asks for "decided rows of the contract's tables" and, for an event, "a decided row". A row with a *Proposed* cell is not a decided row. The flag itself is left to Data Management & Security.
- **A6: strict.** Same sentence of the brief. This review marked every operation citing a part-*Proposed* term as proposed and named the term. Would change on evidence that round 6 recorded the parts as separate terms.
- **A7: literal.** The brief defines a decided event by its contract row alone ("Decided or proposed", last paragraph). The 16 events here were taken as decided on that test while their operations are proposed.
- **A8: leave unflagged.** An open cell is no decision, and the brief says "Where no decision covers the case, do not flag it" ("What to flag", flag review). Data Management & Security answers.
- **A9: the wide reading, with one limit.** Rule 8 of *Access to a published ontology at run time* (`ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md`) says "An operation with no person behind it at the time acts for a named accountable person"; its only exceptions are automated system processes, each listed under rule 9. Rule 6(b) applies the policy when a runtime "runs a tool", so the rule is not limited to reading. `ai_agent: unattended` is an AI agent with no person behind it, so `not_applicable` contradicts rule 8 unless a rule 9 exception is recorded for that operation. Whether any exception is recorded is for Data Management & Security to say. All 24 unattended operations in this domain's 20 files already carry `on_behalf_of: required`. Limit: the template defines `on_behalf_of` as "whether the call must carry the role it acts for" (`ontologies/_templates/tool-operations.yaml`), a role, while rule 8 names a person; the field cannot show the named person. That gap is open and belongs in the Technical domain map's open questions, not in this round.

## 3. Part B

- **B4 (the check): the tool check does not forbid the removal.** Shape F11 (`ontologies/_schemas/shapes/tool-checks.ttl`, "an AI-led, human-approved command needs approval before effect") tests each operation of kind `command` whose mode, its own or else the design's, is `ai-led-human-approved`: that command must carry `approval.required: true` and `approval.moment: before_effect`. It is a test of each command's own approval block. No shape from F1 to F22 requires a design to hold an operation named approve, and none links an approval block to an approving operation. The Python part of `scripts/validate_tools.py` adds only that an approve or decline operation is never unattended.
  - So both operations can be removed without an F11 finding, as long as every command left in the file keeps its approval block. Both files do: `propose-takeover` and `decline-takeover`; `propose-health-and-safety-content`.
  - The line in `escalated-chargeback-takeover.yaml` `open_questions` ("The graph's candidate mode still requires an approval before effect on every command, so approve-takeover stays") misreads the check and goes with the removal.
  - What the removal does need: `permissions.yaml` and `access-capabilities.yaml` reassembled (`generate_tools.py`; F18 to F22 and the seventh check), and no event naming the removed operation (F16). A search of every operations file finds no event that names either one.
  - Left open, not for this domain: with the approve operation gone, the remaining commands still say an approval comes before effect, and no operation records it. Those blocks follow the mode, so they stay proposals (BRIEF.md, "Decided or proposed", paragraph 3). Whether to remove is for mgmt-risk-compliance and the Management agents.
- **B10, B16, B28:** this domain is not a named side. `agent-observability-tooling-offered` (B16) is not an event of this domain's 20 files; no position.
- **B35:** consent that the line goes stale (findings, last row). What replaces it: open, for Data Management & Security.
- **B37:** consent to listing for later work.
- **B38:** the descriptions were not read in this domain's pass (findings, "For the team's consent" 3). They should stay as they are, not counted as reviewed, with the wrong ones found fixed. Approval of text nobody read would go beyond "decided parts only".

## 4. Other agents' findings

Nothing read in the Part B points that name this domain misstates it. Other findings files were not read.

## Round 2

No new evidence changes a round 1 position. On each reading as the one reading for every domain:

- **A3-M: no objection.** It keeps the strict meaning of the field (`open: true` always means proposed), which is the round 1 position here. Moving a point that is not the operation's own to the file's `open_questions` is the same kind of remedy as A4. The home agent names each operation it moves, as A4 requires.
- **A5-D: no objection.** I hold strict (BRIEF.md, "decided rows of the contract's tables") but round 1 already left the flag to Data Management & Security, and the flag review covers the personal-data cell. Retention and "when available" following A6 is consistent with that.
- **A6-S: no objection.** It is the round 1 position here.
- **A6-N: no objection; I hold A6-S.** Round 6 marked "terms or parts of terms" *Proposed* where they stand (CLAUDE.md, "Round 6 is done"), so a part can be decided apart from its neighbour, and I have no source that forbids reading it so. The limit matters: the finding must name the decided part the operation uses. This domain's findings name the *Proposed* term, not a decided part in use, so under A6-N its 94 proposed operations stay proposed unless a finding is rewritten.
- **B17:** not asked of this domain; no position.
