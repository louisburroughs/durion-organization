# Round 7 apply notes: tech-experimentation-innovation

Files: 23, of which 15 changed. Operations: 95 (94 proposed, 1 decided: `product-team-innovation-intake/list-received-innovations`). Events: 10 (5 proposed, 5 decided).

Against the findings, two more events are proposed (5, not 3), under A6 and A7 as CHANGES.md states them: `innovation-packaging/packaged-innovation-handed-over` (the Exposed row "A packaged innovation" is *Proposed* in part: what a package holds; worklist row `tech-architecture-standards-a:75`) and `pt:event/innovation-sharing/innovation-shared` (the Exposed row "The shared innovation" is *Proposed* in part: what the write-up must contain; worklist row `pt-product-evolution:38`). `portability-pattern-approved` was "proposed in part" in the findings and is proposed. The five decided events: `adoption-help-given`, `method-for-mandatory-change-supplied`, `partnership-agreement-requested`, `research-partnership-decided` (consumes) and `transfer-guidance-given`; each one's row in its contract between domains carries no *Proposed* mark.

A6 re-read: the findings already used the strict reading for operations ("whole or in part"), so no operation changes. No removal of a cause makes an operation decided: `cross-context-validation/propose-validation-result` lost one draft code and keeps two.

A9: every operation with `ai_agent: unattended` in the 23 files already has `on_behalf_of: required`. No change.

## (a) Changes other files need

- **Technical error vocabulary** (`ontologies/technical/knowledge-catalog/contracts/errors.md`), row `tech.undecided.agent-tooling-to-validation-route`: no tool design cites it now (removed from `cross-context-validation/propose-validation-result`; the route is settled, AI & Agent Engineering 11; the code is in no row of the contract's Error behaviour). Status cell: `draft` -> `retired`. For the vocabulary's steward; `ontologies/technical/domain-models/competency-questions.md` and `reviews/domain-agent-tooling-release.md` still cite the code.
- **`ontologies/technical/tools/permissions.yaml` and `access-capabilities.yaml`:** no hand-written description in this domain's part was found wrong. They were not read in full (consent, B38). The three rows on the assembled files in the worklist (`adr-and-ddr-practice`, `ontology-practice-assessment`) belong to Knowledge Engineering, not this domain. `tech:permission/research-partnership-coordination/request-research-agreement` already says `personal_data: true`, so the flag change below alters nothing there.
- **Lexicon, glossary, graph, context map:** nothing needed. No fact was renamed and no operation or event was added or removed.

## (b) Stale text met in accepted contracts or entries (later work, not changed)

- `ontologies/technical/knowledge-catalog/contracts/practical-experimentation.md`, Inputs, "The researcher's agreement to host a learning member": Personal data "no"; `experiment-based-learning.md`, Inputs, "The researcher's agreement to host": "yes". The two cells disagree and no decision says which is right (B33; `flags-tech-b:11`). Needs agreement from `tech-talent-development` and an answer from `bss-data-management-security`.
- `ontologies/technical/knowledge-catalog/contracts/research-partnership-coordination.md`, Outputs, "Request for a research agreement with a named partner": Personal data "no", while the contract between domains (`technology-research-experiments-to-contract-support-research-agreement.md`, Exposed) has a conditional cell (a counterpart at the partner passes if Contract support needs a signatory). See (e).
- The tool-design notes corrected in this apply said "no context-map row" where a row now exists. The same wording still stands in these contracts and was not checked line by line against the context map: `adopter-fault-notification.md`, `adoption-documentation.md`, `cross-context-validation.md`, `innovation-adoption-register.md`, `non-production-isolation.md`, `research-agenda-setting.md`, `sandbox-provisioning.md`, `sandbox-upkeep.md`.

## (c) Rows not applied, and why

- Findings, `adopter-fault-notification` `open_questions` 3 (no event for the security-relevant finding): "open" in the row; unchanged. Whether a contract between domains exists for the row is for `bss-data-management-security`.
- Findings, whether an event is added for the fault warning and for the adoption report back (B28): open; no event added. Needs agreement from `pt-product-development` (fault warning) and `pt-product-evolution` (adoption report).
- `flags-tech-b:11`, `practical-experimentation/propose-experiment`, the host-agreement fact (B33): no change; the operation follows its own accepted contract cell. Listed in (b).
- Findings, the row on nine files' flag-review sentence said "remove the sentence". CHANGES.md B35 gives a replacement, so the sentence was replaced, not removed, in all nine. In `adopter-fault-notification` and `sandbox-provisioning` the item's other clause is kept (in `sandbox-provisioning` as the findings row corrects it).
- B15: no realization note in these 23 files is named by a row; none changed. The mandatory-change tooling note is in a Delivery Practices & Tooling file.
- Worklist rows `tech-architecture-standards-a:75`, `pt-product-evolution:38`, `bss-legal:172`: no file text to change; they set the marks only.

## (d) `open: true` set to `false`

Each stays proposed for another reason (see the marks file).

- `cross-team-migration-method/propose-migration-method` (A4): the note names only settled points: the declaration's row (tech3-043), the rows for the replacement vendor and the tooling (tech4-073 links 2 and 3), the retired code (tech5-014) and that the method does not wait for the replacement (The Board, P-22). Note text unchanged; it already cites them.
- `research-agenda-setting/hand-over-topic-to-experiment` (A4): once the findings row replaced "no context-map row carries the work plan here" with the row from Project management (tech5-048), the note names only settled points (Experimentation & Innovation 12; The Board, P-75 and P-25; tech5-048; tech2-035). The findings left this "open"; A4 settles it.
- `research-partnership-coordination/record-partner-exchange` (A4): the note names only settled points (Talent Development 11; The Board, P-14; Experimentation & Innovation 11). Note text unchanged.

No point was moved to `open_questions` under A3: every other `open: true` names a point that is the operation's own, a figure still to be set or evidence still needed.

## (e) One flag change beyond the findings, for confirmation

`research-partnership-coordination.yaml`: `personal_data: false` -> `true` on the event `tech:event/research-partnership-coordination/research-agreement-requested` and on the output "Request for a research agreement with a named partner" of `request-research-agreement`.

- Source: B23; Data Management & Security's consent ("marked `true` on both sides", A8, conditional cell), which asked for this domain's agreement; `apply/notes/bss-legal.md` records the same change on the consuming side. This domain agrees.
- The output was changed with the event because A8 says the same fact marked two ways in one file is `true`.
- It stays a proposal: the event and the operation are both proposed. The capability contract's cell says "no" (see (b)). If the main session reads A8's last case ("a decided 'no' that a neighbouring contract contradicts: change nothing") as the one that applies, revert both lines to `false`.
