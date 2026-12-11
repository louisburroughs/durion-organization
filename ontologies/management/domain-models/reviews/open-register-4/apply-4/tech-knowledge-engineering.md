---
id: mgmt:review/open-register-4-apply-4/tech-knowledge-engineering
status: draft
owner: Technical Team
---

# Apply 4: tech-knowledge-engineering (Knowledge Engineering)

Sources used:
- `BOARD-ANSWERS.md`: C-05 (masking), P-33 (versions), and P-26 (this agent's agreement was asked).
- `FINAL-SET.md` and `ROUND-2-OUTCOME.md` section 2.1: tech4-053, tech4-054, tech4-063, tech4-064, tech4-065 and pt4-064.
- `ROUND-2-OUTCOME.md` section 6: the tech4-063 and tech4-065 notes.
- `ROUND-3-OUTCOME.md`: tech4-074 pair 3.
- The README W rows that name this agent: tech4-010, tech4-014, tech4-017, tech4-018, tech4-025, tech4-027, tech4-034, pt4-021 and mgmt4-026.

All edits are `status: draft` and cite the fourth open register. No figure was added. No check or generator was run.

## Changed

All paths are under `/home/user/durion-organization/ontologies/technical/` unless marked otherwise.

**C-05 (The Board: mask personal data before product material is used for reverse engineering).** This was the evidence row tech4-090 and conflicts C3 and C42. As agreed in C42, precondition 3, guarantee 8 and the two P-69 scenarios of Reverse engineer existing product change. The masking rule is cited as a rule of Business Support's privacy policy and is not restated as this capability's own (tech4-064 b). P-69 A stands alongside it. No masking method is named.
- `knowledge-catalog/contracts/reverse-engineer-existing-product.md`:
  - Precondition 3 now requires masking before use, as well as reading only inside the Product Team's environment.
  - Guarantee 8 now reads "anything that still looks like personal data after masking". Masking does not replace the guarantee.
  - The personal-data cell of the artifacts input row is updated.
  - New error row: artifacts whose personal data is not recorded as masked, `tech.not-ready.product-artifacts-not-masked` (new). Nothing is drafted from them.
  - Open question 2 is rewritten. What is still open: the method; who masks and how the masking is recorded (the `not-ready` row assumes a record, marked *Proposed*); the evidence note (E-01); state and provincial law (E-02).
  - Source added.
- `knowledge-catalog/specifications/reverse-engineer-existing-product.feature`:
  - "Drafts carry structure and wording, never values ..." and "The tooling reads no artifact outside ..." gain a masked-data Given.
  - New scenario: "Artifacts are used only once their personal data is masked".
  - Header sources and decisions updated.
- `knowledge-catalog/capabilities/reverse-engineer-existing-product.md`:
  - New Exceptions bullet: "Masked first" (C-05).
  - "Clean first" now notes that it stands alongside C-05.
  - The Personal data section and open question 2 are updated.
  - Source added.
- `tools/operations/reverse-engineer-existing-product.yaml`:
  - `propose-method-revision`: `when_not_to_use` names C-05.
  - `propose-ontology-drafts`:
    - `when_not_to_use` and the artifacts input note name C-05.
    - New error `tech.not-ready.product-artifacts-not-masked`.
    - `open: true`, with an open note on the method, who masks and the record.

**tech4-063 (a): Shared model fault notification widened with a notice of a proposed version (pt3-043.9).**
- `tools/operations/shared-model-fault-notification.yaml`: new command `tech:operation/shared-model-fault-notification/issue-proposed-version-notice`, as worded in the round-1 answer:
  - Mode: deterministic. Caller: `tech:role/semantic-registry-curator`. AI agent: unattended.
  - Preconditions 1 to 3; guarantees 3, 4 and 8.
  - `open: true`, for contract open question 4 (an adopter that can no longer be reached).
  - New event `tech:event/shared-model-fault-notification/proposed-version-notice` (emits), on `tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`, counterpart `pt:subdomain/domain-modeling-context-mapping`.
  - Header and `open_questions` updated.
- `knowledge-catalog/contracts/shared-model-fault-notification.md`:
  - Summary sentence.
  - New input "The governing team's notice of a proposed version".
  - New output "The notice of a proposed version".
  - The record of warnings sent now covers notices.
  - New guarantee 8: notice before publication to every recorded adopter, recorded. Comments are advice; nothing waits and nothing is approved.
  - Two error rows widened in meaning.
  - Open question 5 updated, and new open question 7 (a possible later label "Shared model notification"; not decided).
  - Sources added.
- `knowledge-catalog/specifications/shared-model-fault-notification.feature`: new scenario "Adopters are told of a proposed version before it is published"; sources updated.
- `knowledge-catalog/capabilities/shared-model-fault-notification.md`: new Exceptions bullet; open question 3 updated; sources added.
- `knowledge-catalog/contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md`:
  - New Exposed row: the notice of a proposed version, with its event.
  - New Required row: the governing team's notice.
  - Open question 5 now carries P-33.
  - New open question 6: the fault warning itself is still not listed in Exposed.
  - Sources added.

**P-33 (tech4-082): where the line between a minor version and a patch falls.** It is written as policy content, draft, in the capability it governs. The three-part convention and the statuses stay *Proposed* until Standards approves them (pt3-043.10 and .11; tech4-027).
- `knowledge-catalog/contracts/semantic-model-registration.md`: the version input row and open question 4; source added.
- `knowledge-catalog/capabilities/semantic-model-registration.md`:
  - Open question 4 carries P-33.
  - The "Adopters hear of a new version" exception says the notice is sent by Shared model fault notification (tech4-063).
  - The prefix exception names the agreed pt4-064 row (label A).
  - New open question 8: no source names where a prefix entry is received.
  - Sources added.

**tech4-054 (a) and tech4-053 B: template comment.** In `/home/user/durion-organization/ontologies/_templates/tool-operations.yaml`, the event-id comment ("prefix of the team that emits it") is replaced with the agreed wording, marked as a template Proposal:
- the prefix is that of the team that first emits the event, and the id never changes;
- if more than one team emits it, each tool design lists itself as an emitter;
- who emits an event is read from the operations files, never from the prefix.

No neutral id format is introduced (mgmt3-050). The template header names AI & Agent Engineering as its proposer. This agent applied the change because tech4-054 names it as the deciding agent, and `tech-ai-agent-engineering` consented to tech4-053 B.

**P-26 (tech4-078; this agent's agreement was asked, as the Ontology methodologist writes the criteria).** I have no objection. In `knowledge-catalog/capabilities/ambiguity-criteria-writing.md`, open question 1 and its "Not settled" line were stale: they still named only three kinds. They now point to the six kinds of P-84 and the three always-found kinds of P-26, so the criteria must cover at least those six. Whether "two maps that disagree" is a seventh kind or a case of a contradiction is left open. Sources added. The P-26 text itself is in `tech-ai-agent-engineering`'s `ambiguity-detection` contract (guarantee 8).

**tech4-018 (W): retests of this agent's competency questions.** The questions are in `domain-models/competency-questions.md`, in the sections this agent proposed. Eleven flags were replaced by a dated "Retested" line:
- `tech-technology-transfer-02` and `-03`;
- `tech-method-pilot-01`, `-02`, and `-03` (two flags);
- `tech-data-asset-onboarding-01`;
- `tech-correction-03`;
- `tech-guideline-adoption-01` (two flags) and `-03`.

One result changed: `tech-technology-transfer-03` goes from yes to partly. Reading a product ontology's consistency report as "intact" is not promised, and no error row covers it now that the preservation code is retired. Its section result now reads 0 answered, 3 partly. Every other result is unchanged; two gaps lose a sentence that no longer holds. The total counts in CLAUDE.md ("Known gaps") shift by one answered to partly, for the main session.

## Graph changes needed

None is required by this apply. Operations, events and permissions are not graph nodes, and no role, journey stage or typed edge changes.

Not applied, for the steward to decide; no source gives the wording:
- The `props.description` of `tech:capability/shared-model-fault-notification` still names only faults and withdrawals. Earlier entries already ask for it to be widened to new and proposed versions (label change only; the id stays).

## Error codes needed

Technical `knowledge-catalog/contracts/errors.md`:
- **Add** `tech.not-ready.product-artifacts-not-masked`:
  - Meaning: "Artifacts are named for reverse engineering and the personal data in them is not recorded as masked (C-05, fourth open register); nothing is drafted from them."
  - Raised by: `tech:catalog/contract/reverse-engineer-existing-product`.
  - What next: the Product Team masks the personal data under Business Support's privacy policy, then runs again.
  - Status: draft.
- **Widen** `tech.not-permitted.model-fault-raised-by-non-governing-team`: also when a team that does not govern a model raises a proposed version or asks for a notice (tech4-063).
- **Widen** `tech.declined.outside-shared-model-fault-notification`: also when asked to make publication of a proposed version wait on adopters' comments (tech4-063; pt3-043.9).
- **Widen** `tech.undecided.shared-model-warning-recipient-not-defined`: also covers a notice of a proposed version. It is now cited by `issue-proposed-version-notice`.
- **Keep** `tech.undecided.registered-model-versioning-not-defined` (Technical) and `pt.undecided.shared-model-versioning-convention` (Product Team) until Standards approves the convention (pt3-043.11). The meaning may be narrowed: the line between minor and patch is set by P-33.
- **pt4-021:** no contract error table or tool design of this domain cites `pt.undecided.rule-review-selection-not-defined` or `pt.undecided.rule-review-outcome-record-not-defined`. The `rule-correctness-review-method` entry and contract name them only in open-question text, as "no longer raised". As far as this domain is concerned, the Product Team steward may retire them. The two other pt4-021 codes are `tech-delivery-practices-tooling`'s.

## Context-map links implied

1. **pt4-064 (consent, label A).** A two-way row between Catalog stewardship & change control (Product Team) and Shared semantic model registry (Technical Team): "The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing". It goes in both teams' maps, for `context-map-cartographer`.
2. **tech4-063.** No new row. The notice travels on the existing row "shared model registry; originating team governs" (Technical: Shared semantic model registry; Product Team: Domain modeling & context mapping).
3. **tech4-074 pair 3** (Knowledge Engineering to Experimentation & Innovation, customer-supplier, "Registered shared models are packaged for reuse"). It is not agreed and is not to be drawn in this apply. This domain can live with it as worded, as input to the next round. It still needs `tech-experimentation-innovation`.

## Other domains' files

- **`pt-product-ontology`, tech4-063:** `/home/user/durion-organization/ontologies/product-team/tools/operations/shared-model-registration.yaml`. Add the `consumes` entry for `tech:event/shared-model-fault-notification/proposed-version-notice`, counterpart `tech:subdomain/shared-semantic-model-registry`, on the cross-domain contract named above (ROUND-2-OUTCOME section 6). Until then, `validate_tools.py` will warn that no tool design consumes the new event.
- **`pt-product-ontology`, pt4-064 follow-up:** `/home/user/durion-organization/ontologies/product-team/knowledge-catalog/contracts/ontology-bundle-setup.md`. Name the new row on the input "The prefix check" and the output "The new prefix entry", and remove the "no context-map row" note (outputs table and open question 6).
- **`bss-data-management-security`, C-05:** `/home/user/durion-organization/ontologies/business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md` (or whichever Business Support privacy-policy entry that agent chooses). Add the rule: personal data is masked before any product material goes to a Technical Team sandbox or is used for reverse engineering. No method is named. This domain's files cite the rule and do not restate it.
- **`tech-experimentation-innovation`, C-05 (sandbox half):** its sandbox entries and contracts carry the same masking rule for material entering a Technical sandbox, alongside P-21 and K-21. Nothing of it is in this domain's files.
- **Script, tech4-053 B second half:** a check rule in `/home/user/durion-organization/scripts/validate_tools.py`, "read event emitters from the operations files, never from the id prefix". It is not a domain file. `tech-delivery-practices-tooling` decided it; the main session or that agent writes it.
- **Technical steward, permissions:** after `python3 scripts/generate_tools.py`, the new permission `tech:permission/shared-model-fault-notification/issue-proposed-version-notice` will read TODO. Text to use, with `described: true`: "Before a governing team publishes a new version of a registered shared model, send that team's notice of the proposed version to every team recorded as having adopted it, and record what was sent; comments are advice and nothing waits on them." If the access capability for Shared model fault notification is regenerated, its existing description still fits.

## W rows done and not done

- **tech4-018: done** for this agent's questions (11 flags; see Changed).
- **tech4-017: nothing to do for this domain.** None of the 20 TODO entries in `permissions.yaml` or `access-capabilities.yaml` belongs to a Knowledge Engineering capability. The text for the one new permission is given above.
- **tech4-025 and tech4-027: not done.** Both are runs of `tech:capability/standards-proposal-drafting` (Architecture & Standards) with this domain contributing. No source names a file or folder for a Standards proposal (the same open point as `tech-architecture-standards`).
  - This domain's content for tech4-027:
    - guide 8 step 2 and its front-matter and checklist lines: the steward becomes a role id, and verification stays `human:<id>`, with one added sentence (tech4-065, wording in `round-1/tech-knowledge-engineering.md`);
    - registry statuses `current`, `superseded`, `faulty` and `withdrawn` (pt3-043.10, *Proposed*);
    - three-part versions, where a major step is a change of meaning (pt3-043.11, *Proposed*), with the minor and patch line of P-33 (decided by The Board).
  - Guide 8 is not edited until Standards approves it with the CTO's agreement (tech4-065).
  - For tech4-025, this agent's input stands: three separate proposals (mgmt4-059).
- **tech4-034: not this domain's work.** The row names `tech-experimentation-innovation` to add the P-83 scenario to the transfer journey's capabilities.
- **pt4-021:** see Error codes; nothing to change in this domain's files.
- **mgmt4-026, tech4-010, tech4-014:** kind S, already settled; nothing to do.

## Open points

1. **Who masks, by what method, and how masking is recorded (C-05).**
   - The method is a policy item for Data Management & Security.
   - No source says whether the Product Team masks before naming the artifacts or a tool masks inside its environment, nor how "masked" is recorded. The `not-ready` row and the new scenario rest on a *Proposed* record.
   - The evidence note for tech4-090 waits on a licence check (E-01). State and provincial law is parked (E-02), so the rule rests on US federal law and Canada federal law only, and is said to be so.
2. **Where a prefix entry is received (pt4-064 follow-up).** The agreed work asks for "an operation to receive and list a prefix entry" in Shared semantic model registry. No source names the capability or the operation (a new operation of Semantic model registration, or something else), so none was designed. This domain can propose one in the next round.
3. **Description and label of Shared model fault notification.** The graph description and a possible label "Shared model notification" are not decided (see Graph changes needed).
4. **tech4-063 counterpart.** The new event's receiver on the Product Team side is for `pt-product-ontology` (Other domains' files).
5. **Checks not run.** After the steward's error-code and permission work, run `validate_tools.py` (the new operation, guarantee 8 and the new code must resolve), `generate_tools.py`, `validate_catalog.py` and `generate_catalog_index.py`.
6. **Cross-team conflicts.** None new. C3 and C42 are closed by C-05. C43 stays parked for `mgmt-strategy-governance`'s wording sweep.
