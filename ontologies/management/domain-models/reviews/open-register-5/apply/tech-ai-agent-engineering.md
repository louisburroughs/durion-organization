---
id: mgmt:review/open-register-5/apply/tech-ai-agent-engineering
status: draft
owner: tech-ai-agent-engineering
date: 2026-12-11
---

# Apply 5, step 1: AI & Agent Engineering (Technical Team)

Notes from the `tech-ai-agent-engineering` domain agent. Only this domain's files were changed (plus the competency questions the W row tech5-012 names this agent for). No script or check was run.

## Changed

All paths are under `ontologies/technical/` unless stated.

**tech5-061 (failed pipeline automation step).** Pipeline automation is `part_of` Automation & agent tooling in the graph, so all four of its files were changed here, not only the contract.
- `knowledge-catalog/contracts/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation.md`: the error row on a failing step now raises `tech.declined.outside-pipeline-automation`; a failed step is a result reported to the Product Team, which sets stop or continue.
- `knowledge-catalog/contracts/pipeline-automation.md`: new guarantee 6; error row moved to `tech.declined.outside-pipeline-automation`; "Not promised" and open question 3 updated (settled).
- `knowledge-catalog/capabilities/pipeline-automation.md`: new rule bullet; open question 4 settled; the "not settled" bullet removed.
- `knowledge-catalog/specifications/pipeline-automation.feature`: new scenario "A failed automation step is a result for the Product Team to act on"; header updated.
- `tools/operations/pipeline-automation.yaml`: `tech.undecided.pipeline-automation-failure-effect-not-defined` removed from `propose-pipeline-automation`.

**tech5-023 with bss5-042 (contract for the tech4-046 row).**
- New `knowledge-catalog/contracts/automation-agent-tooling-to-contract-support-unclear-licence-terms.md` (cross-domain, Automation & agent tooling to Contract support; receiving operation `bss:operation/contract-obligation-advice/hand-over-contract-question`; a needed change of terms is a separate request; no event invented).
- `knowledge-catalog/contracts/agent-framework-evaluation.md`: Related capabilities now names the new contract; the unclear-terms error row names Contract obligation advice and the separate request.
- `tools/operations/agent-framework-evaluation.yaml`: note on the Contract counsel input names the new contract and the receiving operation.

**P-21 (tech5-067; public data about a person stays out of a sandbox).** In the 24 catalog and tool files of this domain that repeat the P-78 list (agent-framework-evaluation, agent-tooling-from-methods, pipeline-automation, agent-evaluation-tooling, agent-confirmation-and-halt-controls, agent-action-trail-tooling, agent-tooling-fault-notification, customer-off-boarding-automation-tooling), "public data" now reads "public data that relates to no person". The policy text itself is `tech-experimentation-innovation`'s.

**tech5-012 (competency retests)**, `domain-models/competency-questions.md`:
- `tech-agent-framework-01`: second flag replaced by a "Retested (fifth open register)" line, still partly.
- `tech-mcp-change-uptake-01`: no flag stood there; retested, still partly, line added.
- `tech-feature-delivery-02` (about line 1569): flag replaced; now yes as to where it is decided.
- `tech-quality-tool-release-03` (about line 1919): the failed-check flag replaced; the stale-entry flag left.
- `tech-evaltool-04` (line 2391, flagged by tech5-061): retested, now yes.

**tech5-084 (two-boards sweep).** Grep of this domain's capability entries, contracts, specifications, tool designs, cross-domain contracts and policy: every "The Board" is a decision citation (for example "(The Board, K-27)", "R-52, The Board's choice"). Nothing to change.

## Graph changes needed

Technical graph (`ontologies/technical/knowledge-graph/graph.yaml`), following the pattern of `tech:contract/technology-research-experiments-to-contract-support-research-agreement`:
1. New `Document` node `tech:contract/automation-agent-tooling-to-contract-support-unclear-licence-terms`, label "Automation & agent tooling to Contract support, unclear licence terms: cross-domain contract", `props: {status: draft, kind: contract, contract_kind: cross-domain}`, sources `["tech:catalog/contract/automation-agent-tooling-to-contract-support-unclear-licence-terms"]`.
2. Edge `tech:subdomain/automation-agent-tooling` `documented_by` that node.
3. Nothing else: no role, journey stage or typed edge changes from this domain.

## Error codes needed

In `ontologies/technical/knowledge-catalog/contracts/errors.md`:
- **Retire** `tech.undecided.pipeline-automation-failure-effect-not-defined` (tech5-061; replacement `tech.declined.outside-pipeline-automation`). No contract or tool design of this domain cites it now. Still cited only in `domain-models/competency-questions.md` (the older answer line of `tech-evaltool-04`, kept as history) and in the review registers.
- **Widen** "Raised by" of `tech.declined.outside-pipeline-automation`: add the cross-domain contract `automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation` if it is not listed, and its meaning to cover "a failing step is to be made to stop or not stop a team's pipeline or release by a default the Technical Team sets".
- **Widen** "Raised by" of `tech.not-ready.trial-awaits-licence-clearance` and `tech.declined.outside-agent-framework-evaluation`: add `tech:catalog/contract/automation-agent-tooling-to-contract-support-unclear-licence-terms`.
- **Widen** the meaning of `tech.declined.data-not-allowed-in-sandbox` to say public data that relates to a person is not allowed (P-21). For the steward, with `tech-experimentation-innovation`.

## Context-map links implied

1. tech5-050: **Experimentation & Innovation** and **AI & Agent Engineering** (both Technical Team), Partnership, a new row in the Technical context map, section 2 (domain coupling). This agent agrees.
2. tech5-053: none. The existing row "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards to Delivery Practices & Tooling" (line 136) covers it. This agent agrees.
3. tech5-056 pair 1: **AI & Agent Engineering** and **Architecture & Standards** (both Technical Team), Partnership, a new row in section 2, Why as in `ROUND-2.md` (tech5-056).
4. tech4-046 row, no change of label: **Automation & agent tooling** (Technical, AI & Agent Engineering) to **Contract support** (Business Support, Legal), two-way, "Unclear licence terms for an evaluation trial, to Contract support; Contract counsel's answer back". It already stands in both maps; its contract is now written.
5. pt5-038 (plain Why for the Automation & agent tooling row of tech4-046), for the cartographer: "A trial owner who finds a framework's licence terms unclear does not judge them alone. Contract counsel reads them, and the trial waits for the answer (R-52)." The Technology research & experiments row's Why is `tech-experimentation-innovation`'s.

## Other domains' files

- `scripts/generate_tools.py` (main session; this domain owns the generator's behaviour, mgmt5-039): in the access-capabilities step, when a capability's permission is not covered and a kept bundle with id `<prefix>:access/<capability-slug>` is marked `described: true`, add the permission to that bundle (keep its id and `described: true`) instead of drafting a second bundle with the same id, and print one line per permission added, naming the bundle. Today the loop after `kept` appends a new bundle with that id.
- `ontologies/business-support/knowledge-catalog/contracts/contract-obligation-advice.md` and `ontologies/business-support/tools/operations/contract-obligation-advice.yaml` (`bss-legal`, bss5-042): list the new cross-domain contract on the receiving side, and in `hand-over-contract-question` name `tech:subdomain/automation-agent-tooling` as a source of the question (the widened `when_to_use`).
- `ontologies/technical/knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md` (`tech-experimentation-innovation`, P-21): the rule text; this domain only changed its own references.
- `ontologies/technical/domain-models/standards-proposals/permission-mapping-standard.md` or the slug the steward confirms (`tech-architecture-standards`, tech5-021): this agent will contribute the six rules of P-79 when drafted.

## W rows done and not done

- **tech5-012:** done for this domain's four flags (see Changed), plus `tech-evaltool-04` after tech5-061.
- **tech5-023:** done for the Automation & agent tooling row. The Technology research & experiments row's contract is `tech-experimentation-innovation`'s; `bss-legal` mirrors.
- **tech5-061 (this domain's part):** done.
- **tech5-084:** done; nothing found.
- **pt5-038:** Why supplied above for this domain's row.
- **mgmt5-039:** not done here: the change is in a script (see Other domains' files).
- **tech5-021:** not done. The Standards proposal file is `tech-architecture-standards`' to draft, the new folder (tech5-052) waits for the steward's confirmation, and the evidence row tech5-076 is not researched yet. `tech.not-ready.permission-mapping-standard-not-approved` stays.
- **tech5-001, tech5-003, tech5-005:** settled; already in this domain's files (model-integration, model-provider-watch); nothing to apply.

## Open points

1. **tech5-076, E-05: the question for the research librarian**, stated jointly with `tech-architecture-standards` (needs its agreement). *Question:* which published security guidance supports each of the six rules of P-79 for tools generated from `OpenAPI.yaml` and `permissions.yaml`: (1) a tool exists only for an operation with a permission entry; (2) it carries exactly that permission (least privilege); (3) an approval the operation needs stays with the tool; (4) no agent-callable tool where the operation allows no AI agent; (5) the personal-data flag is carried; (6) any widening is a failed test. *Jurisdiction:* this is not a legal duty question. It asks for US federal guidance first (NIST, on `www.nist.gov`), then Canada federal guidance, and practitioner guidance (OWASP, on `owasp.org`, linked, not stored, until its terms are checked under E-01). No state or provincial law is asked. A Canadian federal host is not on this agent's allow-list; the librarian names one if needed.
2. tech5-061 settles automation steps; whether the guarantee 6 wording also needs a line on the Product Team's side (Delivery pipeline operation) is `pt-product-development`'s to say. Not touched.
3. P-21 needs evidence (whether public personal information is still personal data under US federal and Canadian federal law); this domain's wording follows the answer and keeps no figure.
4. No check was run; the main session runs `generate_tools.py`, `generate_catalog_index.py` (one new contract) and the eight checks.

## Stage 2

- **Rows applied:** none. The only row addressed to this domain's files that names a change is the main session's `scripts/generate_tools.py` change (mgmt5-039), already made by the main session (applied by the main session).
- **Rows not applied:**
  - `bss-legal.md`, row on `knowledge-catalog/contracts/automation-agent-tooling-to-contract-support-unclear-licence-terms.md` ("name an event if one is wanted"): (not applied: conditional, and no source names an event id; naming one would be invention. The contract's open question 1 stays.) If an event is wanted, it is a Proposal for The Board, after which `bss-legal` adds the `consumes` entry.
  - `tech-architecture-standards.md` open point 1 (E-05 / tech5-076 question for the research librarian): (not applied: no file change; this agent agrees with the question as stated in its Step 1 open point 1, subject to the hosts being confirmed in `.claude/research-sources.yaml`.)
- **Checks:** `python3 scripts/validate_tools.py` and `python3 scripts/validate_catalog.py` report no error in Technical Team files, so none in this domain's files.
- **Still needed from a steward:** the graph node and edge and the error-code changes listed in Step 1 (Graph changes needed; Error codes needed), if `steward-technical.md` has not already made them.
