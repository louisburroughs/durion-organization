---
id: mgmt:review/open-register-2-confirm-apply-2-tech-ai-agent-engineering
status: draft
owner: tech-ai-agent-engineering
---

# Apply 2, step 1: tech-ai-agent-engineering

Scope: the Technical Team's AI & Agent Engineering domain (Domain agent methods, MCP tool generation, Automation & agent tooling). Sources: `../BOARD-ANSWERS.md` (C-10, C-30), `../ROUND-3-OUTCOME.md` (Q-119), `../ROUND-2-OUTCOME.md` (Q-006, Q-055, Q-082, Q-118, Q-119, Q-120, Q-124, Q-126; section 2 b J4; section 3 W-08, W-36, W-56, W-57, W-58, W-67). Nothing was invented. No graph, `errors.md`, context map, glossary, competency question, decisions file or generated file was edited, and no other domain's file was touched. I did not run the checks.

Items that touch this domain and need no change in its files: Q-052 (`off-boarding-tools-approved` already has its mirror), Q-082 (context-map rows only, W-08), Q-118 / C-10 (`agent-framework-evaluation` raises `tech.not-ready.trial-awaits-licence-clearance` and `tech.declined.customer-data-in-early-trial` as before; only their meaning in `errors.md` widens from agent frameworks to every technology trial), and Q-126 (`agent-activity-route-to-security-monitoring` belongs to `tech-delivery-practices-tooling`; this domain's other doubtful codes stay open).

## Changed

**Q-055 (W-67): the domain-agent-methods cross-domain contract and the retired receiver code**

- `ontologies/technical/knowledge-catalog/contracts/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`. This brings the stale contract up to date:
  - Source capabilities now name `rule-proposal-for-stewards`, `agent-led-domain-research` and `ambiguity-detection`. `agent-conducted-practitioner-interviews` is named too, because its tool design already emits `agent-interview-method-published` on this contract.
  - A list of the four events on the link is added.
  - The Exposed table gets a row for each method, with its availability: research method guarantee 4; ambiguity method guarantee 5; interview method guarantees 2 and 7.
  - Error rows are added for `tech.not-ready.domain-research-method-not-approved` and `tech.not-ready.ambiguity-detection-method-not-approved`, and the `tech.undecided.rule-proposal-method-receiver-not-agreed` row is removed.
  - Links and `sources` now name all four capability contracts and three specifications.
  - The receiver paragraph and open question 1 are restated as decided.
- `ontologies/technical/knowledge-catalog/contracts/rule-proposal-for-stewards.md`:
  - The `rule-proposal-method-receiver-not-agreed` error row is removed.
  - The intro to Error behaviour records the retirement.
  - Open question 3 is marked decided.
- `ontologies/technical/knowledge-catalog/capabilities/rule-proposal-for-stewards.md`: "Where it sits" is reworded (the graph edge to Catalog stewardship says where proposals are used), and open question 3 is marked decided.
- `ontologies/technical/tools/operations/rule-proposal-for-stewards.yaml`:
  - `approve-rule-proposal-method` no longer cites the retired code, and its `open_note` is updated.
  - `read-rule-proposal-method` is now `open: false`: its only open point was the receiver.
- `ontologies/technical/tools/operations/agent-led-domain-research.yaml`: the open question saying the cross-domain contract lists the research method as open is removed.

**Q-120 (W-57): `tech.not-ready.method-version-not-trialled`**

The code is added to the two capabilities whose trial is the stage 4 sandbox trial (open-register tech-041). Each gets a precondition, a guarantee, an error row, a scenario and the approve operation's error list:

- `contracts/rule-proposal-for-stewards.md`: new precondition 4 (the trial has run, to approve), guarantee 7 extended, new error row, and open question 1 updated.
- `specifications/rule-proposal-for-stewards.feature`: new last scenario, "A version is not approved before its trial has run". The header notes it.
- `tools/operations/rule-proposal-for-stewards.yaml`: `approve-rule-proposal-method` now has preconditions `[2, 4]` and the error `tech.not-ready.method-version-not-trialled`.
- `capabilities/rule-proposal-for-stewards.md`: "Trial and test" names the code.
- `contracts/agent-led-domain-research.md`:
  - New precondition 5 and new guarantee 6 (no approval before the sandbox trial; no separate test).
  - "Not promised" is narrowed and a new error row is added.
  - Open question 2 is marked decided for the trial, and `sources` gain tech-041 and this cycle.
- `specifications/agent-led-domain-research.feature`: new last scenario, "A version of the research method is not approved before its trial has run". The header is updated.
- `tools/operations/agent-led-domain-research.yaml`: `approve-domain-research-method` now has preconditions `[2, 5]`, guarantees `[4, 5, 6]` and the new error. `when_not_to_use`, `open_note` and the open questions are updated.
- `capabilities/agent-led-domain-research.md`: open question 2 and the "Not settled" bullet are updated.

**Q-006 (W-36): stale documentation and the catalog refresh step**

- `contracts/tool-catalog-refresh-in-pipelines.md`: open question 3 now records the decided answer, and `sources` cite this cycle. The answer: the refresh step does not reject stale entries itself. Stale documentation is a finding in the pre-release report, and it blocks only where an approved standard or a check the team adopted makes it blocking (`pt.declined.blocking-check-failed`, raised by that check). No new code is added. The retired `pt.undecided.ci-rejection-of-stale-documentation` is no longer cited as open.
- `capabilities/tool-catalog-refresh-in-pipelines.md`: open question 3 and the "Not settled" bullet are reworded the same way.

**Q-124 (W-58)**

- `contracts/agent-tooling-fault-notification.md`: the "When" column of the `tech.undecided.agent-tooling-notice-without-corrected-version` row now matches the narrowed meaning ("... and no rule says when withdrawal replaces correction").

**Q-119 (J4; C-30; ROUND-3 Q-119)**

- `capabilities/mcp-tool-catalog-generation.md`:
  - Open question 2 now records option B. The `precedes` edge is removed and not redrawn, and no `requires` edge is added. The dependency stays in precondition 4 and `permission-mapping-standard-not-approved`.
  - It also records the stage 3 change and that `bss:capability/security-policy-and-standards` stays as the supplier of published policies only.
  - "Used by" names stage 3.
- `contracts/mcp-tool-catalog-generation.md`: open question 2 updated the same way.

## Graph changes needed

Technical graph, `ontologies/technical/knowledge-graph/graph.yaml`:

1. **Remove** the edge `tech:capability/mcp-tool-catalog-generation` `precedes` `tech:capability/security-policy-incorporation` (line about 24145). Do not redraw it, and draw no `requires` edge (Q-119 B; ROUND-3 Q-119).
2. **Journey `tech:journey/mcp-generator-release`, stage 3** ("Check of the permission mapping against security policy"; C-30 item 3):
   - Add the edge `tech:journey/mcp-generator-release` `uses` `tech:capability/mcp-tool-catalog-generation`, `props: {stage: 3}`.
   - Remove the stage 3 `uses` edge to `tech:capability/security-policy-incorporation` (line about 14514).
   - Keep the stage 3 `uses` edge to `bss:capability/security-policy-and-standards`, and keep `bss:role/security-risk-architect` in the stage roles as a contributor.
   - Add no new `requires` or `precedes` edge to `security-policy-and-standards`.
   - Not named by any source (see Open points): whether `tech:role/standards-proposer` leaves the stage roles with Security policy incorporation; whether the stage name changes (`bss-data-management-security` asks for a rename only in the alternative where its capability leaves, which is not the case); and whether a stage 3 gap prop exists to reword.
3. No new capability, owner or mode change in this domain.

## Error codes needed

In the Technical `ontologies/technical/knowledge-catalog/contracts/errors.md`:

- **Retire** `tech.undecided.rule-proposal-method-receiver-not-agreed` (line about 709). There is no replacement: the method goes to Knowledge acquisition & practitioner research (Q-055). No contract table or tool-design `errors` list cites it now. It is still cited in `ontologies/technical/domain-models/competency-questions.md` line 1773 (see Other domains' files).
- **Add** `tech.not-ready.method-version-not-trialled`, with the meaning agreed in Q-120 (round-1 file of this agent):
  - Meaning: "A version of a domain agent method is to be approved before its trial has run (the stage 4 sandbox trial of `tech:journey/domain-agent-method-release`, or for agent-conducted interviews its pilot); it is not approved, and a version approved earlier is unchanged."
  - Next step: "Have the version trialled in a tools-development sandbox (or piloted), then put it to the Agent methods engineer."
  - Retry: after change.
  - Source: open-register tech-041; second confirmation cycle Q-120.
  - Raised by: `tech:catalog/contract/rule-proposal-for-stewards` and `tech:catalog/contract/agent-led-domain-research` (see Open points on the third raiser).
  - Until this row exists, `validate_catalog.py` and `validate_tools.py` will report the code as undefined in those two contracts and tool designs.
- **Narrow** `tech.undecided.agent-tooling-notice-without-corrected-version` (line about 899). New meaning (Q-124): "A fault notice is to be sent and withdrawing the recommendation is proposed instead of a corrected version, and no rule says when withdrawal replaces correction; the notice goes under AI & Agent Engineering 2 and nothing is withdrawn on an assumed rule." "Raised by" is unchanged.
- `tech.undecided.catalog-refresh-stale-input-handling-not-defined` (line about 791): Q-006 settles stale documentation but does not name this code. **Not changed;** see Open points.
- **No change** here for `tech.not-ready.method-version-not-trialled-and-tested`. It stays for ambiguity detection only.

## Context-map links implied

None new from this domain.

- W-08 (Q-082) removes "to be confirmed by `bss-data-management-security`" from Business Support `context-map.md` lines 137 and 313. Line 313 is Automation & agent tooling (Technical) to Security operations & incident response (Business Support); it is already drawn on the Technical side at line 248. That work is the cartographer's.
- Q-055 confirms that no new row to Catalog stewardship & change control is needed.

## Other domains' files

- `ontologies/technical/domain-models/competency-questions.md` line 1773 (the Technical steward): the Gap text still cites `tech.undecided.rule-proposal-method-receiver-not-agreed` and says "No Product Team tools file takes in the method or mirrors the event". Reword it to the Q-055 answer: receiver Knowledge acquisition & practitioner research; the three mirrors on `rag-source-curation`, `evidence-handoff` and `rule-classification-and-state-modeling`. Flag the question for a retest.
- `ontologies/technical/knowledge-catalog/contracts/security-policy-incorporation.md` (`tech-architecture-standards`):
  - The Related capabilities row (line 95) for `mcp-tool-catalog-generation` `precedes` this capability should go, because the edge is removed (Q-119 B).
  - Open question 1 (line 109) should record that stage 3 of `mcp-generator-release` no longer names this capability.
  - The matching entry text (`capabilities/security-policy-incorporation.md` lines 39, 49 and 80), the specification header (`specifications/security-policy-incorporation.feature` line 12) and the tool-design open question (`tools/operations/security-policy-incorporation.yaml` line 199) should be updated the same way.
- Product Team tool designs (`pt-product-ontology`, Q-055, W-67): `consumes` mirrors are needed for `tech:event/agent-led-domain-research/domain-research-method-approved` (in `rag-source-curation.yaml`, operation `propose-source`), `tech:event/ambiguity-detection/ambiguity-detection-method-approved` (in `evidence-handoff.yaml`) and `tech:event/rule-proposal-for-stewards/rule-proposal-method-approved` (in `rule-classification-and-state-modeling.yaml`, operation `propose-rule-classification`). Each uses `cross_domain_contract: tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods` and `counterpart: tech:subdomain/domain-agent-methods`. Check them if they are not already in place.
- `tech-delivery-practices-tooling` (Q-006, W-36): retiring `tech.undecided.documentation-check-rejection-effect-not-defined` and rewording open question 2 of `documentation-and-permissions-checks.md` are its work, not this domain's.

## Open points

1. **Third raiser of `method-version-not-trialled`.** The agreed meaning also covers the pilot of agent-conducted interviews, and the round-1 Proposal named `agent-conducted-practitioner-interviews` as a raiser. That capability already raises `tech.not-ready.agent-interview-method-not-piloted` for the same case (contract row at line 87; `publish-agent-interview-method`). No source retires that code or says which of the two applies, so `agent-conducted-practitioner-interviews` was left unchanged. Before the steward sets "raised by", one of these is needed: keep both codes, and narrow the new code's meaning to the sandbox trial; or retire `agent-interview-method-not-piloted` in favour of the shared code.
2. **Stale permission entries.** Q-006 decides stale documentation only. The contract row for `tech.undecided.catalog-refresh-stale-input-handling-not-defined` (contract line 77; tool design `tool-catalog-refresh-in-pipelines.yaml` line 64) still reads "stale documentation or permission entries". Whether that code narrows to stale permission entries or retires is not named by any source. Until it is, the row reads wider than what is still open.
3. **Stage 3 of `mcp-generator-release`.** No source says whether `tech:role/standards-proposer` (contributing through Security policy incorporation) stays in the stage roles, or whether the stage name changes. It is listed for the steward rather than chosen.
4. **The optional `requires` edge (Q-119).** This domain would welcome `mcp-tool-catalog-generation` `requires` the Standards capability that approves the permission-mapping standard. It stays parked (CHOICES "Parked"), because `mgmt-shared-operations` and `tech-architecture-standards` have not agreed which capability: `technical-standards-approval` or `standards-publication-and-versioning`.
5. **Q-082 follow-on.** The round-1 file of this agent said this domain, as provider, would write the cross-domain contract for the row Automation & agent tooling to Security operations & incident response. It would then decide whether the referral output in `agent-tooling-fault-notification.yaml` becomes an `emits` event. The consented wording of Q-082 asks only for the row to be agreed, so neither was done. When a fault counts as security-relevant stays policy content (P), as do `method-tooling-selection-not-defined` and `generator-fault-security-referral` (Q-126).
