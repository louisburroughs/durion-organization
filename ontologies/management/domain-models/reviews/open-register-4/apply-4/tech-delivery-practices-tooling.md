---
id: mgmt:review/open-register-4-apply-4/tech-delivery-practices-tooling
status: draft
owner: Technical Team
---

# Apply 4: tech-delivery-practices-tooling (Delivery Practices & Tooling)

Sources:
- `FINAL-SET.md`: tech4-053, tech4-055 to tech4-062, tech4-073 (link 3), pt4-061, mgmt4-055.
- `BOARD-ANSWERS.md`: R-09 (tech4-087).
- `ROUND-2.md`: the candidate wording that `ROUND-2-OUTCOME.md` 2.1 adopts "as written".
- `ROUND-2-OUTCOME.md` section 6: C23, and tech4-052, tech4-057 and tech4-061.
- The README W rows that name this agent: tech4-017, tech4-018, tech4-038, tech4-040 and pt4-021. tech4-011, tech4-014 and tech4-015 are kind S, already settled.

Everything written here is `status: draft` and cites the fourth open register. No figure was added. No generator or check was run.

## Changed

All paths are under `/home/user/durion-organization/ontologies/technical/`.

**tech4-055 and tech4-056 (API contract tooling warns adopters of a fault).**

R-45 is the decision; no separate stage confirmation is needed.

- `tools/operations/contract-compatibility-checking.yaml` and `tools/operations/openapi-specification-generation.yaml` each get a new operation `tech:operation/<capability>/issue-fault-warning`:
  - Kind: command.
  - Input: "An offered version of the tooling", from `tech:subdomain/api-documentation-contract-tooling`.
  - Output: "A warning of a fault in delivery tooling", to `pt:subdomain/devops`. No personal data.
  - Guarantee 7.
  - Errors: `tech.not-found.api-contract-tooling-version-not-found` (new) and `tech.declined.outside-api-contract-tooling`.
  - Caller: `tech:role/api-contract-steward`, `ai_agent: with_person`.
  - No approval block, because the capability is deterministic: the steward's own call is the act, as the Proposal says.
- The open question "No operation withdraws a faulty release or warns teams…" is replaced in both files, and a note on the new permission is added.
- `knowledge-catalog/contracts/contract-compatibility-checking.md` and `openapi-specification-generation.md`:
  - A new output, "A warning of a fault in delivery tooling". DevOps reads it as advice and decides whether to roll back or keep the version, as `pt-product-development` reads it.
  - A new guarantee 7.
  - A new error row.
  - A closed open question (7 and 6 respectively).
  - Source added.
- `knowledge-catalog/specifications/contract-compatibility-checking.feature` and `openapi-specification-generation.feature`: a new scenario in each, "Adopters named in the register are warned of a faulty release of …".

**tech4-057 (Agent action observability).** In `tools/operations/agent-action-observability.yaml`, the `open_note` on `hand-over-security-relevant-finding` is cleared and `open` is set to false. The operation was `refer-security-relevant-finding`; it was renamed under tech4-011. A comment points to the graph edge. An open question records that the finding is still an output fact, with no cross-domain contract or event of its own.

**tech4-058, option B (Backup and recovery practice).** The check definitions come back from `tech:capability/standards-check-definition` on the Technical-internal row "drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back".
- `knowledge-catalog/contracts/backup-and-recovery-practice.md`:
  - The check-definitions input names the row and its sender, and is needed "when the practice is offered as meeting approved requirements".
  - Open question 4 is closed.
- `knowledge-catalog/capabilities/backup-and-recovery-practice.md`: "Where it sits", the "Not settled" list and open question 4 are closed or updated.
- `tools/operations/backup-and-recovery-practice.yaml`: the input becomes `required: conditional` with a note naming the row, and the open note and an open question are updated.
- `knowledge-catalog/specifications/backup-and-recovery-practice.feature`: the header comment is updated. No scenario's outcome changes.

**tech4-059 and W row tech4-040 (late-notice contract).**
- New file `knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice.md` (cross-domain, draft):
  - Exposed: the notice, as an output fact (which tooling is late, for which declared change, by how much).
  - Required: "What gives way", as an input fact (the three outcomes of C-16).
  - No event ids.
  - It is kept separate from the contract for the tooling row.
- `knowledge-catalog/contracts/mandatory-change-tooling.md`, `capabilities/mandatory-change-tooling.md` and `tools/operations/mandatory-change-tooling.yaml` (the "What gives way" input note, a comment on `issue-late-tooling-notice` and an open question) now name it.

**tech4-060 (parts 1 to 3) and tech4-073 link 3 (route for mandatory change tooling).**
- `knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md`:
  - The sender, CI/CD practices & pipeline tooling, is confirmed.
  - `carries` is widened to the two-way label.
  - The declared change is a Required fact "from Shared services management".
  - Open question 2 is closed and open question 5 points to the new late-notice contract.
- `knowledge-catalog/contracts/mandatory-change-tooling.md`:
  - The declared-change input names the two-way tooling row.
  - The method input names the Technical-internal row "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready".
  - Precondition 1 is reworded.
  - The `tech.undecided.mandatory-change-tooling-route` error row is removed.
  - The Related-capabilities "why" is updated.
  - Open questions 4 and 9 are closed or updated.
- `knowledge-catalog/capabilities/mandatory-change-tooling.md`: "Starts when" and open questions 4 and 9 are updated.
- `tools/operations/mandatory-change-tooling.yaml`:
  - In `propose-change-tooling`, the notes on both inputs name their rows. The two inputs were already present, so nothing was added.
  - The retired code is removed from its errors, `open` is set to false, and an open question is reworded.
- `knowledge-catalog/specifications/mandatory-change-tooling.feature`: the header comment is updated. No scenario's outcome changes.

**tech4-061 (the observability tooling split).**
- `knowledge-catalog/contracts/observability-pattern-adoption.md`:
  - The output "Tooling for an offered practice" becomes "A pointer to the version in Monitoring tooling provision".
  - The security-relevant-finding output is removed.
  - New guarantee 6.
  - The `observability-tooling-split` error row is removed.
  - Open question 2 is closed.
- `knowledge-catalog/capabilities/observability-pattern-adoption.md`: a new Exceptions bullet ("Practices only"), and open question 2 is closed.
- `knowledge-catalog/specifications/observability-pattern-adoption.feature`: a new scenario, "A practice that needs tooling points to a released version and supplies none".
- `tools/operations/observability-pattern-adoption.yaml`:
  - The code is removed from `propose-observability-practice`, and its open note is updated.
  - `approve-observability-practice` gets a conditional input "An offered version of the monitoring tooling", the output "A pointer to the version in Monitoring tooling provision" to SRE, and guarantee 6.
  - The two open questions on findings and tooling are merged into a settled one.
- `knowledge-catalog/contracts/monitoring-tooling-provision.md`: a new guarantee 11 (all observability and monitoring tooling is supplied here); the error row is removed; open question 1 is closed.
- `knowledge-catalog/capabilities/monitoring-tooling-provision.md`: a new Exceptions bullet, and open question 1 is closed.
- `tools/operations/monitoring-tooling-provision.yaml`: the code is removed from `propose-monitoring-tooling-version`, and its open note is updated.
- `knowledge-catalog/contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md` (this domain is the sending side):
  - The tooling half is settled, and the Exposed row is now "An offered version of the monitoring tooling".
  - The error row is removed.
  - Open question 1 is closed.
- `backup-and-recovery-practice` (contract, entry and tool design): the code is removed, and open question 6 (entry) and open question 5 (contract) are closed. **Reading to confirm:** the split names observability and monitoring tooling. Backup and restore tooling is neither, so it stays in this capability, as its graph description says.

**R-09 and tech4-087 (Release and roll-back practice).**
- `knowledge-catalog/contracts/release-and-roll-back-practice.md`:
  - The Reliability practice engineer's judgement and criteria become an input needed "always, before acceptance: a required input, not an approval".
  - The accepting role is decided.
  - Precondition 2 and guarantee 1 are reworded.
  - The `tech.undecided.release-practice-checks-before-acceptance` row is removed.
  - Open question 1 is closed.
- `knowledge-catalog/capabilities/release-and-roll-back-practice.md`: "How it is done", Exceptions, "Not settled" and open question 1 are updated.
- `knowledge-catalog/specifications/release-and-roll-back-practice.feature`: new scenario "The Reliability practice engineer's judgement is a required input before acceptance", and the header is updated.
- `tools/operations/release-and-roll-back-practice.yaml`:
  - The input becomes `required: always` in `propose-release-practice`, whose `open` is now false.
  - The same input is added to `publish-release-practice`.
  - The retired code is removed, and the open note names the code gap (see Error codes needed).

**W row pt4-021 (Product Team codes cited only by Technical files).**
- `pt.undecided.shipped-component-inventory-handover-not-agreed` is removed from `knowledge-catalog/contracts/component-inventory-tooling.md` (error row; open question 3 closed), `capabilities/component-inventory-tooling.md` ("Where it sits", "Not settled", open question 3) and `tools/operations/component-inventory-tooling.yaml` (errors and open question). The rows it waited on are drawn: Product Team context map, "Dependency-watch findings and shipped-component inventory" and "Shipped-component records, read for adoption" (pt3-047).
- `pt.undecided.capacity-cost-tracking-source-undefined` is removed from `knowledge-catalog/contracts/capacity-planning-practice.md` (error row; open question 4), `capabilities/capacity-planning-practice.md` (open question 6) and `tools/operations/capacity-planning-practice.yaml` (errors). The pt3-047 answer is cited: DevOps reads the providers' figures, and reconciliation is Team budget & P&L's job.
- `rule-review-outcome-record-not-defined` and `rule-review-selection-not-defined` belong to `tech-knowledge-engineering` (`rule-correctness-review-method`). Its files already say "no longer raised".

**W row tech4-017 (TODO descriptions, this domain's entries).** In `tools/permissions.yaml`, `tech:permission/agent-action-observability/hand-over-security-relevant-finding` now has a description. In `tools/access-capabilities.yaml`, `tech:access/agent-action-observability` now has a label and a description. Both are marked `described: true`.

## Graph changes needed

Technical graph (`ontologies/technical/knowledge-graph/graph.yaml`):
1. **tech4-056:** two edges, both `type: uses`, `props.stage: 3`:
   - `tech:journey/delivery-tooling-fault-response` → `tech:capability/contract-compatibility-checking`;
   - `tech:journey/delivery-tooling-fault-response` → `tech:capability/openapi-specification-generation`.
2. **tech4-057:** `tech:capability/agent-action-observability` `relates_to` `bss:subdomain/security-operations-incident-response`, with:
   - `props.role: "destination of a security-relevant finding about recommended observability tooling built on the agent action trail, once, for vulnerability tracking"`;
   - `props.basis: "open-register-2 ROUND-2-OUTCOME Q-085; open-register-3 tech3-035"`.
3. **tech4-055:** none. R-45 already set the stage 3 roles.
4. **R-09:** no role node and no `owned_by` change. `tech:role/pipeline-tooling-engineer` already owns the capability, and `tech:role/reliability-practice-engineer` already `relates_to` it ("Deployment-risk judgement and roll-back criteria from reliability practice"). Optional, the steward's choice: append "; a required input before acceptance (R-09)" to that edge's `props.role`.
5. **tech4-061 (optional):** the description of `tech:capability/observability-pattern-adoption` still says "practices and tooling". Rewording it to practices only would match the decision, but no source gives the wording. See Open points.

No new role node and no journey-stage removal.

## Error codes needed

Technical `knowledge-catalog/contracts/errors.md`:
- **Add** `tech.not-found.api-contract-tooling-version-not-found`. Meaning: "A fault warning is to be issued for a version of the contract compatibility check or the OpenAPI generation tooling that is not among the released versions; no warning is sent." Raised by `tech:catalog/contract/contract-compatibility-checking` and `tech:catalog/contract/openapi-specification-generation` (tech4-056). Until it is added, `validate_tools.py` will fail on the two new operations.
- **Retire** `tech.undecided.observability-tooling-split`, with no replacement (tech4-061). No Technical contract table or tool design `errors` list cites it any more. It is still named in the note of `ontologies/business-support/tools/operations/vulnerability-tracking.yaml` (input note; see Other domains' files) and in `ontologies/technical/domain-models/competency-questions.md` (historical).
- **Retire** `tech.undecided.mandatory-change-tooling-route`, with no replacement (tech4-060). It is no longer cited in any contract table or tool design.
- **Retire** `tech.undecided.release-practice-checks-before-acceptance`, with no replacement (R-09). It is no longer cited in a contract or tool design; only `competency-questions.md` line 2577 names it.
- **Product Team steward (pt4-021):** `pt.undecided.shipped-component-inventory-handover-not-agreed` and `pt.undecided.capacity-cost-tracking-source-undefined` are no longer cited by any Technical contract table or tool design. Retire them only once the Product Team's own files stop citing them: `shipped-component-inventory` and `capacity-and-cost-planning` (contract and entry), and `budget-tracking-and-variance.md`.
- **Not added (open):** no code exists for "the Pipeline tooling engineer is asked to accept a release and roll-back practice before the Reliability practice engineer's judgement and criteria are given" (R-09). No source names one.

## Context-map links implied

1. **tech4-058, Technical map, section 1:** widen "Reliability & observability practices → Technical standards: drafted backup and recovery requirements, for submission" (line 90) to two-way, adding "the check definitions of the approved requirements back". The sender on the back direction is `tech:capability/standards-check-definition`. This is the same row `tech-architecture-standards` lists.
2. **tech4-060 part 2, both maps:** the Technical row CI/CD practices & pipeline tooling ⇄ Management Shared services management becomes two-way, label "The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back". The Management mirror changes the same way; `mgmt-shared-operations` accepted it. Part 1 confirms the Technical sending subdomain as CI/CD practices & pipeline tooling.
3. **tech4-060 part 3 and tech4-073 link 3, Technical map, section 1:** a new two-way row, Technology portability & migration methods ⇄ CI/CD practices & pipeline tooling, "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready". It is one row for both items.
4. **tech4-059:** no new row. The late-notice row (Technical line 302 and its Management mirror) now has a cross-domain contract.
5. **tech4-056 and tech4-057:** no new row. The warning rides on "pipeline tooling, CI checks and release practice" to DevOps; the finding rides on the existing Q-085 row.

## Other domains' files

- **`tech-knowledge-engineering` (tech4-053, option B):** `scripts/validate_tools.py` needs a check rule that "an event's emitter is the operations file that lists it under `emits`, whatever prefix its id carries". The template comment is tech4-054, in `ontologies/_templates/tool-operations.yaml`. This domain wrote neither, and writes nothing in `contract-compatibility-checking` for it.
- **`tech-ai-agent-engineering` (tech4-062, option A):** the sentence goes in guarantee 5 of `ontologies/technical/knowledge-catalog/contracts/tool-catalog-refresh-in-pipelines.md`, with a scenario, and `tech.undecided.catalog-refresh-stale-input-handling-not-defined` is retired. This domain's `mcp-catalog-refresh` already leaves stale inputs out and names them (guarantee 8, Product Ontology 8), which is consistent with option A. No change was made here.
- **`bss-data-management-security`:** in `ontologies/business-support/tools/operations/vulnerability-tracking.yaml`, the note on the input "A security-relevant finding about recommended observability or monitoring tooling" (around line 59) still says "While tech.undecided.observability-tooling-split is open…". Reword it to say the split is settled (tech4-061): findings come once from Monitoring tooling provision, or from Agent action observability for agent trails; Observability pattern adoption sends none.
- **`mgmt-shared-operations` (tech4-059, tech4-060):**
  - In `ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml`, `record-what-gives-way` and the operation that takes in the late notice should cite `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice`.
  - The operation that declares the change should name the two-way tooling row as the route of the declared change to CI/CD practices & pipeline tooling.
  - The mirror entries in `ontologies/management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md` should change to match.
- **`pt-product-development` (tech4-056):** confirm in the Product Team's DevOps files (for example `delivery-pipeline-operation`) that a warning of a fault in API contract tooling is read as advice (ROUND-2-OUTCOME section 6). Also, `pt.undecided.shipped-component-inventory-handover-not-agreed` and `pt.undecided.capacity-cost-tracking-source-undefined` are still cited in `shipped-component-inventory` and `capacity-and-cost-planning` (pt3-047; pt4-021). `pt-finance`: `budget-tracking-and-variance.md` also cites the second.
- **Technical steward (tech4-038):** make the journey `hands_to` wording in `tech:journey/delivery-tooling-fault-response` match Q-085 and P-14 ("Security operations & incident response", for vulnerability tracking). The register gives this to the steward; this domain did not edit the graph.
- **Register record (C23, mgmt4-055):** correct the "takes part" agent to `tech-architecture-standards` when the row is applied. This domain stands aside on mgmt4-055 and pt4-061.

## W rows done and not done

- **tech4-040: done**, through the tech4-059 contract.
- **pt4-021: done for this domain's files** (two codes; see Changed). The steward retires the codes once the Product Team's own files are changed.
- **tech4-017: done for this domain's entries** (1 permission, 1 access capability). Running `generate_tools.py` will create two new permissions with TODO descriptions, and possibly access-capability entries: `contract-compatibility-checking/issue-fault-warning` and `openapi-specification-generation/issue-fault-warning`. Suggested description for both: "Warn the adopters named in the one register that a released version of the <check / OpenAPI generation tooling> is faulty, through their DevOps; the warning is advice and repairs nothing in any team's pipeline."
- **tech4-038: not done here.** The register gives it to the Technical steward (see Other domains' files).
- **tech4-018: not done.** Retesting the flagged competency questions was not attempted in this pass. Candidate questions in this domain's journeys carry Retest flags at `competency-questions.md` lines 1126, 1136, 1145, 1295, 1976, 2578, 2908 and 3204. The answer at line 2577 is now out of date: R-09 removed `release-practice-checks-before-acceptance`, and Q-126 settled the route. Each question should be rerun against the current files.
- **tech4-011, tech4-014, tech4-015:** kind S, already settled; nothing to do.

## Open points

1. **Backup and restore tooling under tech4-061.** The decision says Monitoring tooling provision supplies "all observability and monitoring tooling". This apply reads backup and restore tooling as neither, so it stays in Backup and recovery practice, and the retired code is removed there. The steward should confirm this reading.
2. **Load and usage metrics tooling (`tech.undecided.capacity-usage-metrics-tooling-split`, `capacity-planning-practice`).** tech4-061's wording ("all observability and monitoring tooling") looks as if it settles whether this tooling is offered in Capacity planning practice or in Monitoring tooling provision. The decision does not name this code, so it was not retired or changed. Settle it in a later round, or have the steward confirm that tech4-061 covers it.
3. **No code for acceptance without the Reliability practice engineer's input (R-09).** The `publish-release-practice` operation stays `open` for this.
4. **Graph description of Observability pattern adoption** still says "practices and tooling". No source gives the new wording.
5. **No row for a security-relevant fault in API contract tooling** to Security operations & incident response. This was raised in round 1, and none is proposed. If one is wanted, it needs `bss-data-management-security`.
6. **No cross-domain contract** for the Technical-internal rows of tech4-058 and tech4-060 part 3. No source asks for one, and none was written.
7. **Checks not run.** After the steward adds the new code and the graph edges, run `validate_tools.py`, `generate_tools.py`, `validate_catalog.py` and `generate_catalog_index.py`. The new late-notice contract and the new scenarios change the catalog index.
