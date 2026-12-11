---
id: mgmt:review/open-register-3-apply-3-tech-ai-agent-engineering
status: draft
owner: tech-ai-agent-engineering
---

# Apply 3, step 1: tech-ai-agent-engineering

Scope: the Technical Team's AI & Agent Engineering domain (Domain agent methods, MCP tool generation, Automation & agent tooling). Sources: `FINAL-SET.md` sections 2 to 8, `REVISIT.md`, `BOARD-ANSWERS.md`. Items that touch this domain: tech3-025, tech3-039, tech3-042, mgmt3-035 / A2 / tech3-031, mgmt3-050, pt3-043.13, A6, P-14 (bss3-061, with tech3-051), P-77 (tech3-060), P-78 (tech3-061), P-79 (tech3-062), P-84 (tech3-067), R-46 (tech3-069), R-52 (tech3-075), R-26 (mgmt3-103), P-07 and E-0 to E-3.

Nothing was invented. No graph, `errors.md`, context map, glossary, competency question, decisions file or generated file was edited. No other domain's file was touched. I could not run the checks (no shell in this pass).

**Escalation (E-0 to E-3):** no file of this domain sends a matter to Governance or The Board, or calls a Management outcome "direction". Nothing to change here.

## Changed

**P-84 (tech3-067): ambiguity kinds and the missed-ambiguity test**

- `ontologies/technical/knowledge-catalog/contracts/ambiguity-detection.md`:
  - The criteria and test-result inputs now name the six kinds and the seeded-passage test.
  - New guarantee 8 states the six kinds and the pass mark: every seeded case of three kinds, and at least 80% of the rest.
  - The `tech.undecided.ambiguity-detection-check-not-defined` row is narrowed to "which three kinds" (see Error codes).
  - Open questions 1 and 2 are updated, and the source is added.
- `ontologies/technical/knowledge-catalog/capabilities/ambiguity-detection.md`:
  - A new Exceptions bullet covers the six kinds and the pass mark.
  - The "Not settled" bullets and open questions 1 and 2 are reworded, and the source is added.
- `ontologies/technical/knowledge-catalog/specifications/ambiguity-detection.feature`: two new scenarios, "A domain agent flags the six kinds of ambiguity" and "The missed-ambiguity test is run on seeded passages". The header is updated.
- `ontologies/technical/tools/operations/ambiguity-detection.yaml`:
  - `approve-ambiguity-detection-method` now has guarantees `[5, 6, 7, 8]`.
  - Its open_note now says only the three kinds are open.
  - The criteria input note and the closing open question are updated.

**P-78 (tech3-061): data in a tools-development sandbox.** The new text is "only synthetic or made-up data and the Technical Team's own test accounts; no customer or personal data". In the eight capabilities of this domain that raised `tech.undecided.sandbox-data-rules-not-stated`, the code is replaced by `tech.declined.data-not-allowed-in-sandbox`, the code `tech-experimentation-innovation` proposes in this apply. I used its id so that the team has one code, not two.

- Contracts:
  - The Test data input row in `agent-action-trail-tooling.md`, `agent-evaluation-tooling.md`, `agent-confirmation-and-halt-controls.md`, `pipeline-automation.md` and `agent-tooling-from-methods.md`.
  - In `agent-tooling-fault-notification.md`, the input is renamed "Data to reproduce the fault".
  - The error row and the error intro in every one of them, plus `agent-framework-evaluation.md` and `customer-off-boarding-automation-tooling.md`.
  - The matching open question in each contract that had one.
  - New guarantee 10 in `agent-framework-evaluation.md`, new guarantee 11 in `agent-tooling-fault-notification.md`, and reworded guarantees 10 in `agent-tooling-from-methods.md` and 7 in `customer-off-boarding-automation-tooling.md`.
- Tool designs (`errors` lists, input notes, open_notes): `agent-action-trail-tooling.yaml`, `agent-evaluation-tooling.yaml`, `agent-confirmation-and-halt-controls.yaml`, `pipeline-automation.yaml`, `agent-framework-evaluation.yaml`, `agent-tooling-from-methods.yaml`, `customer-off-boarding-automation-tooling.yaml` and `agent-tooling-fault-notification.yaml`.
  - In `agent-tooling-from-methods.yaml` and `agent-tooling-fault-notification.yaml`, the test-data input now comes from `tech:subdomain/tools-development-sandboxes` and is `required: conditional`.
- Entries: `agent-action-trail-tooling.md`, `agent-evaluation-tooling.md`, `agent-framework-evaluation.md`, `agent-tooling-from-methods.md`, `customer-off-boarding-automation-tooling.md` and `agent-tooling-fault-notification.md`. Their personal-data paragraphs, exceptions and open questions now give the P-78 text.
- Specifications:
  - `customer-off-boarding-automation-tooling.feature`: the conditional scenario is reworded to the P-78 rule.
  - New scenarios in `agent-tooling-from-methods.feature`, `agent-framework-evaluation.feature` and `agent-tooling-fault-notification.feature`.

**P-77 (tech3-060): use beyond the origin.** It means at least one Product Team other than the origin team.

- `contracts/agent-tooling-from-methods.md`: the selection input, precondition 2, open question 1, and the `tech.undecided.method-tooling-selection-not-defined` row (narrowed to the deciding role).
- `capabilities/agent-tooling-from-methods.md`: Exceptions, "Not settled" and open question 1.
- `specifications/agent-tooling-from-methods.feature`: new scenario "Use by one Product Team besides the origin team counts as use beyond the origin". The header is updated.
- `tools/operations/agent-tooling-from-methods.yaml`: the `record-method-selection` open_note.

**R-52 (tech3-075, The Board's choice): who judges that a licence allows evaluation use.** The trial owner judges, here the Agent tooling engineer. Unclear terms go to Contract counsel, and the trial waits.

- `contracts/agent-framework-evaluation.md`:
  - The licence input names the judge.
  - New guarantee 9.
  - Guarantee 5 gains the exception "except the trial owner's judgement that a licence allows evaluation use".
  - A new error row for unclear terms reuses `tech.not-ready.trial-awaits-licence-clearance` (a widening is proposed; see Error codes).
  - Open question 2 is updated.
- `tools/operations/agent-framework-evaluation.yaml`, operation `record-framework-trial-results`:
  - New conditional input "Contract counsel's answer on unclear licence terms" from `bss:role/contract-counsel`.
  - Guarantees are now `[1, 2, 6, 9, 10]`, and the open_note is updated.
- `capabilities/agent-framework-evaluation.md`: Exceptions and open questions 2 and 3.
- `specifications/agent-framework-evaluation.feature`: new scenario "The trial owner judges whether the licence allows evaluation use".

**tech3-039 and P-14 (bss3-061): the security-relevant finding from agent tooling**

- New cross-domain contract `ontologies/technical/knowledge-catalog/contracts/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md` (draft, proposed):
  - It realizes the Technical context-map row in section 5 ("A security-relevant finding about recommended agent tooling, once, to Security operations & incident response...").
  - It exposes the event `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred`, with the P-14 tests.
- `tools/operations/agent-tooling-fault-notification.yaml`:
  - New `events:` entry, `direction: emits`, from `approve-agent-tooling-fault-notice`, with that contract and `counterpart: bss:subdomain/security-operations-incident-response`.
  - The open_notes and open questions are updated.
- `contracts/agent-tooling-fault-notification.md`:
  - The output row names the event and the contract.
  - Guarantee 10 now holds the P-14 tests ("when in doubt, it is sent").
  - Links and open question 8 are updated.
- `capabilities/agent-tooling-fault-notification.md`: Exceptions, "Not settled", Contract and open questions 8 and 9.
- `specifications/agent-tooling-fault-notification.feature`: new scenarios "A security-relevant fault is referred once to Vulnerability tracking", "A fault in doubt is referred" and "Only synthetic data is used to reproduce a fault". The header is updated.
- P-14 also applies to generator faults (tech3-051, a duplicate of bss3-061):
  - `contracts/generator-fault-notification.md`: guarantee 9 names the drawn row, and new guarantee 10 holds the P-14 tests. The `tech.undecided.generator-fault-security-referral` row is narrowed (see Error codes), and open question 1 is updated.
  - `tools/operations/generator-fault-notification.yaml`: the referral output now goes to `bss:subdomain/security-operations-incident-response`, the subdomain the drawn row names (it was `bss:domain/data-management-security`). Guarantees gain 10, and the open_note is updated.
  - `capabilities/generator-fault-notification.md`: open question 1 and sources.

**tech3-042: stale permission entries**

- `contracts/tool-catalog-refresh-in-pipelines.md`: the row for `tech.undecided.catalog-refresh-stale-input-handling-not-defined` is narrowed to stale permission entries, and open question 3 is updated.
- `capabilities/tool-catalog-refresh-in-pipelines.md`: open question 3.
- `tools/operations/tool-catalog-refresh-in-pipelines.yaml`: the open_note.

**P-79 (tech3-062), mgmt3-035 / A2 and tech3-025: MCP tool catalog generation**

- `contracts/mcp-tool-catalog-generation.md`:
  - The permission-mapping input gives P-79's six rules as the content proposed to Standards.
  - Precondition 4 and open question 2 now say the standard is still not approved.
  - mgmt3-035 / A2 is recorded as unchosen, with option A's condition.
  - The sources are updated.
- `capabilities/mcp-tool-catalog-generation.md`: "Not settled" and open question 2 now hold the same, and the tech3-025 stage 3 role change (for The Board to confirm). The sources are updated.

## Graph changes needed

Technical graph, `ontologies/technical/knowledge-graph/graph.yaml`:

1. **tech3-025** (The Board to confirm). In journey `tech:journey/mcp-generator-release`, stage 3:
   - Set roles to `["tech:role/mcp-generator-maintainer", "bss:role/security-risk-architect"]` (the second is a contributor).
   - Remove `tech:role/standards-proposer`. Keep the stage name.
2. **R-46 (tech3-069)**: journey `tech:journey/off-boarding-automation-release`. The role that owns each stage's capability is accountable, and the Off-boarding automation engineer contributes.
   - Stage 5, "Validation beyond the originating team" (uses `cross-context-validation`): roles `["tech:role/innovation-generalizer", "tech:role/off-boarding-automation-engineer"]`.
   - Stage 6, "Reuse readiness, licence check and component intake" (uses `reuse-readiness-assessment`, `vendor-and-licence-assessment` and `component-intake`): roles `["tech:role/innovation-generalizer", "tech:role/sourcing-analyst", "tech:role/component-maintainer", "tech:role/off-boarding-automation-engineer"]`.
   - Stage 8, "Documentation and adoption support" (uses `adoption-documentation` and `component-adoption-support`): roles `["tech:role/innovation-disseminator", "tech:role/component-maintainer", "tech:role/off-boarding-automation-engineer"]`.
   - The other two stages R-46 covers are not this domain's (see Other domains' files).
3. **mgmt3-035 / A2**: no edge change until the option is confirmed. Under B, add `tech:capability/mcp-tool-catalog-generation` `requires` `mgmt:capability/standards-publication-and-versioning` (Technical graph, cross-team edge).
4. No new role is needed. `bss:role/contract-counsel` already exists in the Business Support graph. R-52 changes no `owned_by` edge: the Agent tooling engineer already owns `agent-framework-evaluation`.

## Error codes needed

In `ontologies/technical/knowledge-catalog/contracts/errors.md`:

- **Add** `tech.declined.data-not-allowed-in-sandbox`, if `tech-experimentation-innovation`'s notes have not already added it. Same code, same meaning (P-78).
  - Add to "Raised by": `agent-action-trail-tooling`, `agent-evaluation-tooling`, `agent-confirmation-and-halt-controls`, `pipeline-automation`, `agent-framework-evaluation`, `agent-tooling-from-methods`, `customer-off-boarding-automation-tooling` and `agent-tooling-fault-notification` (all `tech:catalog/contract/...`).
  - Meaning, as this domain uses it: "Data other than synthetic or made-up data and the Technical Team's own test accounts (for example customer or personal data, including data from an incident) is to go into a tools-development sandbox; it does not go in and nothing is tested with it."
- **`tech.undecided.sandbox-data-rules-not-stated`**: none of this domain's files cites it now. Retire it only if the other domains' citations go; Experimentation & Innovation narrowed it instead.
- **Narrow** `tech.undecided.ambiguity-detection-check-not-defined` (line about 802). New meaning: "The missed-ambiguity test is to be scored and it is not named which three of the six kinds of ambiguity (P-84) must be found in every seeded case; no version is described as passed on an invented choice, and none is approved." Source: P-84 (tech3-067).
- **Narrow** `tech.undecided.method-tooling-selection-not-defined` (line about 633). New meaning: "A method is to be selected for tooling and no deciding role is recorded; use beyond the origin means at least one Product Team other than the origin team (P-77)." Source: P-77 (tech3-060).
- **Narrow** `tech.undecided.catalog-refresh-stale-input-handling-not-defined` (line about 793). New meaning: "A step is to be packaged and it is not decided what it does with stale permission entries; stale documentation is a pre-release report finding (Q-006)." Source: tech3-042, option A.
- **Narrow** `tech.undecided.generator-fault-security-referral` (line about 1039). New meaning: "A confirmed generator fault other than an over-granting mapping meets a test of P-14, and no context-map row carries it to Security operations & incident response; nothing passes on an assumed link and the warning is not held back."
  - The over-granting mapping travels on the drawn row (Technical context map, section 5), and P-14 sets "security-relevant".
  - Source: P-14 (bss3-061), tech3-051.
- **Widen** `tech.not-ready.trial-awaits-licence-clearance` (line about 1176). Add: "or the trial owner finds the licence terms unclear and Contract counsel has not answered (R-52)". Its next step adds: "send the terms to Contract counsel and wait".
- **"Raised by"** of `tech.declined.vulnerability-handling-sits-in-security-operations`: add the new cross-domain contract `tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding`.

## Context-map links implied

- **tech3-039**: the row Automation & agent tooling (Technical) to Security operations & incident response (Business Support) already exists (Technical context map, section 5, line about 250; Business Support mirror per Q-082). No new row. The cartographer may add the contract id to both rows.
- **R-52**: Automation & agent tooling (Technical, AI & Agent Engineering) to Contract support (Business Support, Legal; holder of `bss:role/contract-counsel`). Label: "unclear licence terms for an evaluation trial; Contract counsel's answer back", two-way.
  - R-52 names a role, not the subdomain. The subdomain is `bss:subdomain/contract-support`, the role's home subdomain in the Business Support graph. The graph also relates Contract counsel to `bss:capability/open-source-licence-advice` for "Reading of the licence terms as contract terms". Needs `bss-legal`'s confirmation.
  - No such row exists. The existing licence route runs through Component sourcing (Technical context map, line about 92).

## Other domains' files

- `ontologies/business-support/tools/operations/vulnerability-tracking.yaml` (`bss-data-management-security`): `record-advisory` should add a `consumes` entry for `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred`, with `cross_domain_contract: tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding` and `counterpart: tech:subdomain/automation-agent-tooling` (tech3-039).
- `ontologies/product-team/knowledge-catalog/capabilities/agent-tool-exposure.md`, its contract and its tool design (`pt-product-ontology`), pt3-043.13. Write the rule that a person's confirmation is needed for:
  - capabilities that are AI-led and human-approved, or human-only;
  - changes to recorded data or personal data;
  - actions outside the product.

  The rule is checked against Business Support's security and privacy policies. Then retire the code. This domain consented. The file is not this domain's.
- **R-46 (tech3-069)**, the parts outside this domain:
  - The stage "Advice on the technical effect of a standards exception" (stage 5) of `mgmt:journey/certification-and-external-audit` uses `tech:capability/standards-exception-advice`, owned by `tech:role/standards-proposer`. By R-46, that role is accountable (Management steward, with `tech-architecture-standards`). Whether the Off-boarding automation engineer "contributes" there too is doubtful; see Collisions.
  - Stage 3 of `architecture-decision-recording`: `tech-architecture-standards` (see also R-49).
- `ontologies/technical/knowledge-catalog/capabilities/agent-action-observability.md` and its contract (`tech-delivery-practices-tooling`), tech3-035: it sends on the Q-085 row only, in the shape of tech3-039. That file is not this domain's.
- `ontologies/technical/domain-models/competency-questions.md` (Technical steward): flag for retest the questions that cite `sandbox-data-rules-not-stated`, `method-tooling-selection-not-defined`, `ambiguity-detection-check-not-defined`, `catalog-refresh-stale-input-handling-not-defined` or `generator-fault-security-referral` for this domain's capabilities.

## Collisions with points to confirm

1. **P-78 against A6 (tech3-061).** P-78's text allows "synthetic or made-up data and the Technical Team's own test accounts". Conflict A6, in the same register, allows "synthetic data, public data and Durion's own non-personal artifacts". This domain's files apply P-78 as given. Whether public data and Durion's own non-personal artifacts are also allowed is for The Board to confirm. Experimentation & Innovation kept the narrowed `sandbox-data-rules-not-stated` for exactly that point.
2. **R-52 against the record that evaluation makes no licence judgement.** `agent-framework-evaluation` guarantee 5 and the `outside-agent-framework-evaluation` row say evaluation makes no licence judgement; the stage 2 checks are Vendor and licence assessment's, with Business Support's Open-source licence advice (AI & Agent Engineering 9). R-52 has the trial owner judge whether a licence allows evaluation use. I added the exception to guarantee 5 and left the declined row's "judge a licence" in place for every other licence judgement.
   - R-52 also routes unclear terms to Contract counsel, not to Open-source licence advice. Whether both apply is to confirm.
3. **R-46 wording outside off-boarding.** R-46 answers tech3-069, whose rows include a stage of `mgmt:journey/certification-and-external-audit` and stage 3 of `architecture-decision-recording`. The "Off-boarding automation engineer contributes" half makes sense only in `off-boarding-automation-release`. I applied it only there.
4. **mgmt3-035 / A2 (FINAL-SET section 9, point 12).** Both options have every consent and none is recorded as chosen. This domain prefers B (the `requires` edge). Under A, the generator's contract must record which standard version a release was tested against. That guarantee is not written until the choice is made.
5. **tech3-025 (section 9, point 11).** The stage 3 role change needs The Board's confirmation. The entry records it as decided with that condition.

## Open points

1. **P-84 does not name the "three kinds"** that must be found in every seeded case. The code stays, narrowed.
2. **P-79 is content proposed to Standards, not an approved standard.** Precondition 4 and `tech.not-ready.permission-mapping-standard-not-approved` stand. The proposal still has to go through `standards-proposal-drafting` (`tech-architecture-standards`). FINAL-SET marks it "needs evidence (tech-ai-agent-engineering)": no outside source was added in this pass.
3. **Deciding role for selecting a method for tooling** (`method-tooling-selection-not-defined`). P-77 sets only the number.
4. **Generator faults beyond over-granting mappings.** No row carries other security-relevant generator faults. Whether MCP tool generation gets its own cross-domain contract and event, as agent tooling now has (tech3-039), is not decided.
5. **mgmt3-050**: contract tooling must read emitters from operations files, never from id prefixes. No file of this domain reads event emitters, so nothing changed. The condition binds `tech-delivery-practices-tooling`'s contract tooling.
6. **R-26 (mgmt3-103)**: model-provider notices reach a Product Team contact "by task". It names no role, so the notice's receiver in `model-provider-watch` (Product engineering, `pt:role/product-engineer`) is unchanged.
7. **P-07**: a Product Team's own AI model provider account falls under its outside-buying limit. That is Procurement and Product Team content. `model-integration` holds no limit, so nothing changed.
8. **Not run:** `validate_catalog.py`, `validate_tools.py` and `generate_tools.py`.
   - The new code and the new `events:` entry will warn until `errors.md` and Business Support's `consumes` exist.
   - The new input from `bss:role/contract-counsel` should be checked by the tool validator.
