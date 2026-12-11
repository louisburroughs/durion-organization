---
id: mgmt:review/open-register-3-apply-3/tech-architecture-standards
status: draft
owner: Technical Team
---

# Apply 3: tech-architecture-standards (Architecture & Standards)

Sources: `FINAL-SET.md` sections 2 to 8, `REVISIT.md`, `BOARD-ANSWERS.md`. Items that touch this domain: tech3-025, tech3-026, tech3-032, tech3-043, tech3-046, tech3-047, tech3-048, mgmt3-035 / A2, mgmt3-063, pt3-043.11, pt3-045 (rule-classification oq 6), tech3-001, tech3-008, tech3-010, R-28, R-46, R-49, R-50, P-79, R2-4.4, R2-4.7, R2-4.9 and the escalation path E-0 to E-3.

**Escalation path (E-0 to E-3).** Nothing in this domain's catalog entries, specifications, contracts or tool designs sends a team's dispute to Governance or The Board, or treats the Management Team's outcome as direction. The only mentions of The Board are citations ("confirmed by The Board on ..."). No change.

## Changed

All files are under `/home/user/durion-organization/ontologies/technical/`. Every change cites the third open register.

**tech3-046 (resubmission after a return).** A returned proposal may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit. The retired code is replaced by `tech.declined.resubmission-without-response-to-reasons`.
- `knowledge-catalog/capabilities/standards-proposal-drafting.md`: source added; new "Starts when" bullet; new Exceptions bullet; open question 5 settled.
- `knowledge-catalog/contracts/standards-proposal-drafting.md`: new precondition 7 and guarantee 12; error row replaced; open question 5 settled; the "Not promised" line reworded.
- `knowledge-catalog/specifications/standards-proposal-drafting.feature`: two scenarios added, "A returned proposal is put forward again only as a new version that answers each reason" and "A new version that does not answer each reason is not submitted". The header was updated.
- `tools/operations/standards-proposal-drafting.yaml`: in `approve-standard-proposal`, a conditional input (Standards' reasons), precondition 7, guarantee 12, the new code in place of the retired one, and a new open note. `propose-standard-draft` when-to-use now names a redraft after a return.
- `knowledge-catalog/capabilities/ai-agent-standards-proposal.md` open question 6 settled; `knowledge-catalog/contracts/ai-agent-standards-proposal.md`: precondition 6, guarantee 7, error row replaced, open question 6 settled; `tools/operations/ai-agent-standards-proposal.yaml` (`approve-agent-requirements-proposal`): precondition 6, guarantee 7, code replaced, open note.
- `knowledge-catalog/contracts/backup-and-recovery-requirements-proposal.md`: precondition 6, guarantee 8, error row replaced; `tools/operations/backup-and-recovery-requirements-proposal.yaml` (`approve-backup-requirements-proposal`): precondition 6, guarantee 8, code replaced, open note.
- Cross-domain contracts `knowledge-catalog/contracts/technical-standards-to-standards-proposed-and-approved-standards.md` (error row; open question 4 settled) and `technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md` (error row).

**tech3-026 and tech3-048 (the intake, and its mode).**
- `standards-proposal-drafting` entry ("Starts when", open question 2) and contract (open question 2): the capability is the intake at stage 1 of `tech:journey/technical-standard-proposal` and `mgmt:journey/standard-retirement`.
- `record-standard-request` keeps its mode (AI-led, human-approved, approved by the Standards proposer) and is now `open: false`.

**tech3-032 (the rows a request travels on).** A request from another team now travels on the existing standards rows, widened to two-way. They are the Product Team row (Product engineering, "technical standards"), the Business Support row ("security policies") and the Management Team row ("proposed ⇄ approved standards (Standards)"). Each stays a request channel, never an approval gate.
- `standards-proposal-drafting` entry (Exceptions bullet; open question 2), contract (input row; open question 2) and tool design (input note, open questions).
- `technical-standards-to-standards-proposed-and-approved-standards.md`: new Required row "A request for a standard, a revision or a retirement".
- `technical-standards-to-product-engineering-technical-standards.md`: new Required table row for the request; Permitted interactions widened for Product engineering.

**tech3-047 (when a proposal may be shown).** A proposal may be shown, marked "proposed, not approved", from its submission to Standards until Standards decides.
- `capabilities/standards-publication-and-guidance.md`: "Starts when" updated; a new Exceptions bullet; the "not settled" bullet removed; open question 3 closed.
- `contracts/standards-publication-and-guidance.md`: precondition 2 rewritten; input row updated; open question 3 closed.
- `specifications/standards-publication-and-guidance.feature`: scenario "A proposal may be shown from its submission until Standards decides" added; header updated.
- `tools/operations/standards-publication-and-guidance.yaml`: `publish-proposal-as-advice` is set to `open: false`, with a new note and when-to-use.
- `contracts/technical-standards-to-product-engineering-technical-standards.md`: the Exposed row's "When" updated.

**R-49 (The Board's choice): the Reference architect always writes the "no business decision" reason, from what the team tells it.**
- `capabilities/business-decision-traceability.md`: Roles, Exceptions and open question 3.
- `contracts/business-decision-traceability.md`: new input row, precondition 4 and open question 1.
- `specifications/business-decision-traceability.feature`: scenario "The Reference architect writes the \"no business decision\" reason" added.
- `tools/operations/business-decision-traceability.yaml`: in `record-decision-link`, a new conditional input from `tech:role/reference-architect`, plus a when-to-use and open note. The operation stays unattended for links; an AI agent never writes the reason.

**R-46: the role that owns each stage's capability is accountable.** For stage 3 of `tech:journey/architecture-decision-recording` that is the Reference architect, which the graph already has, so the graph is unchanged. Noted in the `business-decision-traceability` entry, Roles.

**R-50: the Reference architect decides between revising and withdrawing a pattern; the Observability tooling engineer and the Component maintainer contribute.**
- `capabilities/observability-pattern-design.md` (Roles, open question 6, sources), its contract (the "Not promised" line, open question 6), specification (new scenario "The Reference architect decides between revising and withdrawing the pattern"; header) and tool design (`withdraw-observability-pattern` input note, open note, open questions).
- `capabilities/pattern-catalog-curation.md` open question 5; `contracts/pattern-catalog-curation.md` guarantee 9.
- `capabilities/reference-architecture-publication.md` (Exceptions bullet, "not settled" list, open question 3), its contract (open question 3) and tool design (`withdraw-reference-architecture` open note; open questions). The approver of that operation is unchanged.

**R-28: the adopting team records an adoption (the Product engineer in a Product Team; the Workplace technology administrator for corporate adoptions).**
- `capabilities/recommendation-and-adoption-register.md`: Roles bullet, new open question 9, source.
- `contracts/recommendation-and-adoption-register.md`: the shipped-component input row is annotated; a new input row "A corporate adoption of a recommended item"; precondition 3 reworded.
- `tools/operations/recommendation-and-adoption-register.yaml`: `record-adoption` callers are now `pt:role/product-engineer` and `mgmt:role/workplace-technology-administrator` (the Component maintainer and Innovation disseminator are removed). A conditional input comes from `mgmt:subdomain/workplace-technology-support`, and the open note is updated.

**P-79 (tech3-062): the content of the permission-mapping standard proposal is the six rules.**
- Recorded in `capabilities/security-policy-incorporation.md`, open question 1, and its sources, as a Technical Team proposal that has not yet been drafted or submitted and binds nobody.

## Graph changes needed

Technical graph (`ontologies/technical/knowledge-graph/graph.yaml`):
1. **tech3-026:** `tech:journey/technical-standard-proposal`, stage 1 ("Intake of the request or candidate pattern"): remove the `gap`; add the edge `tech:journey/technical-standard-proposal` `uses` `tech:capability/standards-proposal-drafting` with `props.stage: 1`. The journey already uses it at stage 2; if `validate_graphs.py` rejects a second `uses` edge between the same pair, record stage 1 in a stage note instead (the same fallback as tech3-024).
2. **tech3-025** (owner `tech-ai-agent-engineering`; this domain consented): `tech:journey/mcp-generator-release`, stage 3: remove `tech:role/standards-proposer` from the roles; the roles become `tech:role/mcp-generator-maintainer` and `bss:role/security-risk-architect` (contributor). Keep the stage name (option A). The Board confirms the role change (FINAL-SET section 9, point 11).
3. **R-50:** optional, for the steward: add contributing `relates_to` edges from `tech:role/observability-tooling-engineer` and `tech:role/component-maintainer` to `tech:capability/pattern-catalog-curation` and `tech:capability/observability-pattern-design`, if the graph records contributors that way. The accountable owner (`tech:role/reference-architect`) is unchanged.
4. **R-28:** contributing `relates_to` from `pt:role/product-engineer` and `mgmt:role/workplace-technology-administrator` to `tech:capability/recommendation-and-adoption-register` (both roles exist). The owner stays `tech:role/component-maintainer`, which R-28 does not change.
5. **R-46, R-49:** no change (stage 3 of `tech:journey/architecture-decision-recording` already has the Reference architect, and it owns `business-decision-traceability`).

Management graph (`ontologies/management/knowledge-graph/graph.yaml`):
6. **tech3-026:** `mgmt:journey/standard-retirement`, stage 1 ("Receipt of the retirement request"): remove the `gap` "No intake capability for retirement requests from other teams."; add `mgmt:journey/standard-retirement` `uses` `tech:capability/standards-proposal-drafting` with `props.stage: 1`. The journey already uses it at stage 3; the same fallback applies.

No new role nodes are needed.

## Error codes needed

Technical `knowledge-catalog/contracts/errors.md`:
- **Retire** `tech.undecided.standard-proposal-resubmission-after-decline`. Replacement: `tech.declined.resubmission-without-response-to-reasons`. Reason: third open register, tech3-046, 10 December 2026. It is still cited by other domains' files (see below), so retire it only once those are changed.
- **Add** `tech.declined.resubmission-without-response-to-reasons`. Meaning: a proposal (or requirements) Standards returned is put forward again as a new version that does not answer each of Standards' recorded reasons; nothing is submitted, and the returned proposal stays as returned. Raised by:
  - `tech:catalog/contract/standards-proposal-drafting`
  - `tech:catalog/contract/ai-agent-standards-proposal`
  - `tech:catalog/contract/backup-and-recovery-requirements-proposal`
  - `tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards`
  - `tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements`

  What the caller does next: redraft to answer each reason, then put the new version forward again. Retry: after change.
- **tech3-010 (not this domain's files):** `tech.undecided.approved-backup-requirements-route-to-practice` is cited only by `backup-and-recovery-practice` (Delivery Practices & Tooling: contract line 100, tool design line 62). Retire it once `tech-delivery-practices-tooling` replaces the citation.
- No code of this domain is widened or narrowed.

## Context-map links implied

1. **tech3-032** (already a FINAL-SET section 3 row for the cartographer): widen to two-way, adding "a request for a standard, a revision or a retirement, into the one intake (Q-123)". On both maps of each row:
   - Technical standards ⇄ Product engineering (Product Team; Product Team map line 373; Technical map line 198).
   - Technical standards ⇄ Security policy & risk (Business Support; Technical map line 225, "security policies").
   - Technical standards ⇄ Standards (Management Team; Technical map line 265).
2. **R-28 (needs confirmation from `mgmt-shared-operations`; R-28 names roles, not subdomains):** Workplace technology & support (Management Team) → Reusable frameworks & components (Technical Team), "A corporate adoption of a recommended item, recorded in the register by the Workplace technology administrator", one way into the Technical Team. Draw it only if the steward accepts that R-28 implies it. Otherwise it stays an open point in the register's entry (open question 9).

## Other domains' files

- **Management (`mgmt-shared-operations`), tech3-046:** replace the citation of `tech.undecided.standard-proposal-resubmission-after-decline` with `tech.declined.resubmission-without-response-to-reasons`, and settle the open question, in:
  - `ontologies/management/knowledge-catalog/contracts/technical-standards-approval.md` (line 91)
  - `ontologies/management/knowledge-catalog/contracts/ai-agent-standards-approval.md` (line 67)
  - `ontologies/management/knowledge-catalog/contracts/backup-and-recovery-requirements-approval.md` (line 68)
  - `ontologies/management/knowledge-catalog/capabilities/technical-standards-approval.md` (open question 5, line 123)
  - `ontologies/management/tools/operations/technical-standards-approval.yaml` (line 62)
- **Technical, `tech-knowledge-engineering`, tech3-046:** the same replacement in:
  - `ontologies/technical/knowledge-catalog/capabilities/product-ontology-guideline-drafting.md` (open question 3, line 107)
  - `ontologies/technical/knowledge-catalog/contracts/product-ontology-guideline-drafting.md` (line 85)
  - `ontologies/technical/tools/operations/product-ontology-guideline-drafting.yaml` (line 67)
- **Technical, `tech-experimentation-innovation`, tech3-043:** narrow `tech.undecided.migration-method-route-not-agreed` and drop the declared-change clause in:
  - `ontologies/technical/knowledge-catalog/contracts/cross-team-migration-method.md` (line 89)
  - `ontologies/technical/knowledge-catalog/contracts/technology-transfer-experiments.md` (line 84)
  - `ontologies/technical/knowledge-catalog/capabilities/technology-transfer-experiments.md` (open question 4)

  "The replacement vendor is to come from Component sourcing" stays open until a row carries it, as this domain agreed in round 2.
- **Technical, `tech-delivery-practices-tooling`, tech3-010:** replace the citation in `ontologies/technical/knowledge-catalog/contracts/backup-and-recovery-practice.md` (line 100) and `ontologies/technical/tools/operations/backup-and-recovery-practice.yaml` (line 62).
- **Business Support (`bss-data-management-security`), tech3-032:** `bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies` gains the request a Business Support team sends into the one intake (two-way). The exact row wording is the cartographer's.
- **Management (`mgmt-shared-operations`), tech3-032:** the Management side of the Standards row (`mgmt:capability/technical-standards-approval`, or the Standards contracts) should expose the request into the one intake.
- **Product Team (`pt-product-development`), tech3-032:** which Product engineering capability or operation sends a request for a standard is not named; `pt:catalog/contract/architecture-and-framework-selection` is the nearest.
- **Technical competency questions** (`ontologies/technical/domain-models/competency-questions.md`, lines 979, 1120, 1849, 2493, 2664 and 2694) cite the retired resubmission code. Retest them under tech3-018 (owning agents).

## Collisions with points to confirm

1. **R-28 against Architecture & Standards 9.** The record says adoption is "read, not reported" from each product's shipped-component record, and that the register "asks nothing of any team" (register contract summary). R-28 has the adopting team's role record the adoption. I applied R-28 to the callers and read the two together: the adopting team's role records the adoption from its shipped-component record. If The Board meant the team to report, Architecture & Standards 9 and the register contract's summary need revising. A corporate adoption has no shipped-component record and no row.
2. **R-49 and the capability's mode.** `business-decision-traceability` is AI-autonomous. The Board's choice means a person (the Reference architect) always writes the "no business decision" reason, so that part is no longer autonomous. I kept the link operation unattended and made the reason a conditional input from the Reference architect. Confirm that this is intended, or say whether the mode or `props.mode_secondary` should change.
3. **R-50** settles the parked role question tech-095 for the pattern. The withdrawal of the reference architecture itself is still approved by the Reference architect in `withdraw-reference-architecture`; R-50 does not speak to it.
4. **mgmt3-035 / A2** (FINAL-SET section 9, point 12): either option has every consent. This domain prefers B (`mcp-tool-catalog-generation` `requires` `mgmt:capability/standards-publication-and-versioning`). Under A, the generator's contract must still record which standard version a release was tested against. No file of this domain changes either way.

## Open points

1. **mgmt3-063:** the three proposals (contract template, error scheme, the 11 node and 11 edge types without the `props` conventions) are to go as three separate proposals through `standards-proposal-drafting`. None is drafted. Each needs Business Support's security check, Compliance's check and `durion-cto`'s agreement (not yet given).
2. **P-79:** the permission-mapping standard proposal (six rules) is not drafted or submitted. `tech.not-ready.permission-mapping-standard-not-approved` stays until Standards approves one.
3. **R2-4.4, R2-4.9 and pt3-043.11:** these are Technical Team proposals for Standards, to be carried through `standards-proposal-drafting`:
   - guide 8, step 2: name a steward as a role id;
   - registry statuses: `current`, `superseded`, `faulty`, `withdrawn`;
   - a three-part versioning convention.

   None is drafted. The codes in pt3-043.10 and pt3-043.11 stay until Standards approves.
4. **R2-4.7:** the record correction in `round-1/tech-architecture-standards.md` (`mgmt-shared-operations`' own position is "no edge"; `standards-publication-and-versioning` is a Management capability). Review notes are records, so I did not edit them. The correction stands in my round-2 file and in FINAL-SET A2.
5. **Pattern catalog curation** has no operation for revising or withdrawing a pattern on notice (its contract guarantee 9). This is a tool-design gap, not created here.
6. **R-28:** no context-map row carries a corporate adoption into the register (see Context-map links implied, 2).
7. **Checks not run:** this session had no shell, so neither `validate_catalog.py` nor `validate_tools.py` was run on these edits.
   - `validate_tools.py` will report `tech.declined.resubmission-without-response-to-reasons` as undefined until the Technical steward adds it to `errors.md`.
   - The removed and added callers on `record-adoption` will need `generate_tools.py` rerun (permissions and access capabilities).
