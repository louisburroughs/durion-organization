# Round 7 apply notes: tech-ai-agent-engineering

Files changed: 19 of 20 (`mcp-specification-tracking.yaml` had no row). Operations: 95, of which 93 proposed and 2 decided (`mcp-tool-catalog-generation/propose-generator-version`, `agent-tooling-from-methods/propose-method-tooling`). Events: 16, all decided (A7: each cites an accepted contract between domains and a row not marked *Proposed*). No operation or event was removed or added. No Part B point changes one of these files except B35.

## (a) Changes other files need

- **Assembled files** (`ontologies/technical/tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`): to be reassembled after the apply. No fact, id, permission or caller was renamed in these 20 files, so no hand-written description needs a new text from this part.
- **The three description rows on the worklist** (`tech:permission/adr-and-ddr-practice/propose-decision-record-practice`, `.../read-decision-record-practice`, `tech:permission/ontology-practice-assessment/list-assessment-inputs`): none is in this domain. They belong to Knowledge Engineering's designs; not noted further here.
- **B38:** the hand-written descriptions of this domain's permissions and access capabilities were not read (findings, "For the team's consent" 3). No wrong description was found, so no fix is given; they are not reviewed.
- **Product Team context map** (`ontologies/product-team/domain-models/context-map.md`): the row for agent evaluation tooling to Product engineering and SRE (Product Development 5) is in the Technical context map but not in the Product Team's. Later work; no text given by the record.
- **Technical domain map, open questions** (`ontologies/technical/domain-models/domain-map.md`): the point parked by the consent outcome on A9: `on_behalf_of` names a role, while rule 8 of the runtime-access policy names a person. Not written by this part.
- **Error vocabulary, glossary, graph:** nothing needed.

## (b) Stale text met in accepted contracts or entries (not changed)

- None in the contracts read for the apply (`agent-tooling-from-methods.md`, `pipeline-automation.md`, `rule-proposal-for-stewards.md`, `ambiguity-detection.md`).
- The other way round: `ontologies/technical/knowledge-catalog/contracts/agent-tooling-from-methods.md` (Outputs, "The approved method tooling"; open question 5) records the row to Generalization & validation as drawn ("approved tooling for validation beyond its origin; failure back") and leaves only the hand-over to Packaging & dissemination without a row. The tool design still says "no context-map row carries the tooling to Generalization & validation" in three places (approve `open_note`, as the findings row rewrote it; read `open_note`; `open_questions` 1). No row gives the new text, so it stays; later work.

## (c) Rows not applied, and why

- **Every kind 1 row:** no edit; each is carried to `marks/tech-ai-agent-engineering.md`.
- **Findings line 58** (`agent-tooling-from-methods/record-method-selection`, "could be taken as decided"): not taken. The contract marks the input row "Teams' asks for tooling" *Proposed*, so the operation is proposed under A6. The same holds for `pipeline-automation/propose-pipeline-automation`, `rule-proposal-for-stewards/propose-rule-proposal-method` and `ambiguity-detection/propose-ambiguity-detection-method` (an input row *Proposed* in whole or in part). They stay `open: true`.
- **Findings line 129, second part** (`agent-conducted-practitioner-interviews.yaml`, `when_not_to_use` "Do not use it to say how consent is obtained" and `open_questions` 3 "how consent is recorded is not decided"): the row says the exact text is open. Not changed. The `open_note` part was applied.
- **Findings line 130, third place** (`agent-evaluation-tooling.yaml`, `open_questions` 1): the line does not hold the old text ("not yet in the context maps"); it says no contract between domains is written yet, which still holds. Not changed. The two `open_note` places were applied.
- **Findings line 106, last part** (`model-integration.yaml`, read `open_note`: "no context-map row carries the integration to Reusable frameworks & components, so the Component maintainer is not a caller"): out of date, but whether the Component maintainer becomes a caller is open. Not changed.
- **Findings line 139, last part** (`mcp-tool-catalog-generation.yaml`): whether the hand-over row to Identity & access management is drawn is open. Only the two given texts were applied.
- **Findings line 140** (comment line 1, "Draft.", all 20 files): left to the script that sets the status. If the script does not rewrite it, the line stays out of date.
- **Findings lines 19, 25, 35, 46, 57, 65, 114 and 140** (the line "No review of the personal-data flags by Data Management & Security has been done"): applied as B35 gives, not as the rows give (the rows said remove). In 14 files the sentence is replaced by the B35 text; where a second clause followed, it is kept as the row rewrote it (`agent-action-trail-tooling`, `agent-tooling-fault-notification`) or as it stood (`model-integration`), and "test data is open" is removed (P-78).
- **`pipeline-automation.yaml`, read `when_to_use`** ("Use it when CI/CD practices & pipeline tooling or the Agent tooling engineer needs to know"): a subdomain is written as acting, but no row gives a text. Not changed; later work.
- **A9:** all 24 unattended operations in these files already carry `on_behalf_of: required`. Nothing to fix.
- **A6 re-read:** this part read A6 strictly in its review, so no operation moves from decided to proposed.

## (d) `open: true` set to `false`

- `agent-led-domain-research/approve-domain-research-method` (A4): the note now names only settled points: the Agent methods engineer approves a version once its trial has run (AI & Agent Engineering 10; contract open question 3, decided), and the sandbox trial is the check (open-register tech-041; Q-120; precondition 5). The operation stays **proposed**: it cites the draft code `tech.not-found.domain-research-method-not-found` (A1).
- `agent-tooling-from-methods/propose-method-tooling` (A3): the open point was the routes into and out of the subdomain (contract open question 5), which are not this operation's own inputs or outputs. It is moved to the file's `open_questions`; the note keeps what is settled: test data (P-78, third open register) and the ready sandbox on the context-map row "a ready sandbox; notice of a breach that requires retesting" (AI & Agent Engineering 11 and 12). The operation is now **decided**: every input and output row it uses, preconditions 1 to 4 and guarantees 1, 2, 3, 4, 6 and 10 are decided, and it cites no draft code. One caution for the coordinator: the contract's opening paragraph marks the names "method selected for tooling" and "built method tooling" and the grouping of inputs and outputs as *Proposed*. This part did not count that remark against any operation in its review; if the one reading counts it, this operation is proposed.
