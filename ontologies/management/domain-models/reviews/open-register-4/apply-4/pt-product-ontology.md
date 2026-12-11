---
agent: pt-product-ontology
register: open-register-4
step: APPLY-4 Step 1
status: draft
date: 2026-12-11
---

# Apply 4: Product Ontology (Product Team)

All changes are `status: draft` and nothing was committed. No check or generator was run: this pass had no shell. The steward must run `validate_catalog.py`, `generate_catalog_index.py` (three new contracts), `validate_tools.py` and `generate_tools.py --check`.

Paths are under `ontologies/product-team/` unless they say otherwise. "Contract", "entry", "spec" and "tool" mean `knowledge-catalog/contracts/<slug>.md`, `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.feature` and `tools/operations/<slug>.yaml`. "Row 130" is Consensus decisions & escalation to Catalog stewardship & change control. "Row 134" is Customer support to Catalog stewardship & change control (Product Ontology 11).

## Changed

| Slug | Source | Change |
| --- | --- | --- |
| `research-privacy-safeguards` | pt4-065 (option B), C-03, P-42 | **Contract:** guarantee 4 now cites the periods for the restricted research store, as cited and not set here. Session recordings and masked notes follow P-52: recordings 90 days after findings are written, masked notes and transcripts 2 years. Other raw material follows P-12: 12 months after the study ends. A consent record is kept as long as the material it covers plus 12 months (C-03; P-52 follows P-12). The retention input row cites the periods. `pt.undecided.research-records-retention-period` is narrowed to "a record kind neither P-12 nor P-52 covers". Open question 3 is decided as draft. New guarantee 15 (P-42): no use of research material beyond the safeguards without the participant's fresh, separate consent and the team's consensus, recorded by the Consensus facilitator. New error row `pt.not-permitted.research-use-beyond-safeguards` (*new*, Proposal). Rules enforced and sources updated. **Spec:** header updated; 2 new scenarios ("The restricted research store applies the periods of the retention schedule" and "Research material is not used beyond the safeguards without fresh consent and the team's consensus"). **Tool:** notes on `list-research-records` and `dispose-research-records` cite the periods; one open question added: no operation records a use beyond the safeguards. **Entry:** retention and further use marked decided as draft; open question 1 (form of consent, P-60) and open question 3 updated. All "needs evidence" flags kept. |
| `rule-correctness-review` | pt4-062 (b), pt4-021 | **Contract:** the "Why the rule is reviewed" input names row 134, widened, for a suspected catalog error from Customer support. Guarantee 9 names such an error as a signal. The error row with `pt.undecided.support-patterns-to-catalog-handover-not-agreed` is removed. Open question 4 is decided for Customer support and stays open for Product engineering. The Related capabilities row is updated. Open questions 2 and 3 now say that the two `rule-review-*` codes are cited only by Technical files (pt4-021). **Tool:** the code is removed from `request-rule-review`; its notes are updated. **Entry:** open question 4 and the not-settled list are updated. |
| `approved-knowledge-publishing` | pt4-063 (b) | **Contract:** the `pt.undecided.publication-outside-the-team` row is replaced by two rows. `pt.not-ready.publication-not-decided-by-team` applies when no team consensus decision is recorded; the next step is row 130. `pt.not-permitted.catalog-licensing-reserved` covers licensing, which stays reserved outside the team. Both codes are *new* Proposals. Guarantee 5 names the route. Open question 2 is decided. **Tool:** codes swapped on `publish-approved-catalog`; open question updated. **Entry:** open question 2 and the not-settled list updated. |
| `catalog-stewardship-change-control-to-marketing-accurate-positioning` (cross-domain) | pt4-063 | The error row is replaced by the same two new codes. Open question 1: who decides is now settled. Where describing ends and publishing begins stays open, and Marketing's own files keep the narrowed old code. Decisions are cited. |
| `ontology-bundle-setup` | pt4-064 (a, label A), R-15, pt4-035 | **Contract:** the "prefix check" input and the "new prefix entry" output name the new two-way row with the Technical Team's Shared semantic model registry. The note "no row" is dropped. The allocation input names the drawn row and its new cross-domain contract. New guarantee 12 (R-15): the Catalog steward prepares and records, and the team approves by consensus, recorded as "the team" with the decision record id (R-39). New open question 8 records R-15; open questions 4 and 6 are updated; the Links are updated. **Spec:** new scenario "The setup is approved by the team's consensus and recorded as the team"; header updated. **Tool:** notes name the prefix row and the allocation contract; `record-bundle-setup` gets guarantee 12; open questions updated. **Entry:** open questions 4, 6 and 8 and the decided list updated. |
| `shared-model-registration` | tech4-063 (a), P-33 | **Contract:** new input "The notice of a proposed version", from Shared semantic model registry (event `tech:event/shared-model-fault-notification/proposed-version-notice`), when the team is an adopter. Open question 2 notes tech4-063. Open question 5 records P-33 (minor adds meaning, patch changes none) as draft; the convention as a whole still waits on Standards, so `pt.undecided.shared-model-versioning-convention` stays. Links now name the Technical Team's cross-domain contract, which exists. **Tool:** a `consumes` entry for the proposed-version notice on `propose-model-adoption` (ROUND-2-OUTCOME section 6); matching conditional input; notes updated. |
| `catalog-change-control` | tech4-062 (A) | **Contract:** guarantee 8 adds that a stale permission entry flagged by the Technical Team's tool catalog refresh is named as a finding in the pre-release report. No tool is made from it, the entry is neither edited nor deleted, and it blocks only under an approved standard or an adopted check. The pre-release findings input names it. **Spec:** new scenario "A stale permission entry is a finding in the pre-release report". **Tool:** note on `issue-pre-release-report`. |
| `mcp-catalog-generation`, `capability-and-specification-writing` | pt4-035 | Contracts and the `mcp-catalog-generation` tool now point to the new cross-domain contracts; the "no contract yet" notes are replaced. |
| **New** `devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration` (cross-domain) | pt4-035, pt3-043.8 | Written for the two-way DevOps and Contracts & MCP tool catalog row. Required: "That an operation has changed". Exposed: "The generation result". Codes: existing only. No event id named. |
| **New** `catalog-stewardship-change-control-to-product-engineering-specifications-for-stories` (cross-domain) | pt4-035, pt3-043.12 | Written for the two-way row. Exposed: approved Gherkin specifications for tests. Required: the stories, which come back as evidence (Product Ontology 17). Codes: existing only. No event id named. |
| **New** `responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation` (cross-domain) | pt4-035, pt3-045 oq 4, R-15 | Written for the one-way row. Exposed: the stewardship of each domain as a role id; who holds the role never crosses. Codes: `pt.not-ready.domain-stewards-not-allocated`, `pt.declined.steward-named-as-person` (both exist). No event id named. |
| `architecture-and-framework-selection` (contract only) | pt4-034, pt3-033, R3-W7 | New optional input "Links to the Domain Decision Records the choice rests on", from Domain modeling & context mapping (Model decision record), on the "Links between Domain Decision Records and ADRs" row. Needed only when the choice rests on a business rule. **This file sits in Product engineering.** It was written because the W row and R3-W7 name this agent. `pt-product-development` should confirm it and add the matching tool-design input; if it also wrote the row, keep one. |
| `tools/permissions.yaml` | pt4-033 | Descriptions written and `described: true` for this domain's 12 TODO permissions: `bundle-indexing-and-competency-testing/hand-over-quality-results`, `catalog-change-control/issue-pre-release-report` and `/record-rollback`, `catalog-error-correction/hand-over-scope-change`, `catalog-version-history/record-source-withdrawal-note`, `permissions-catalog-maintenance/record-access-capability`, `practitioner-interviews-and-observation/record-practitioner-recruitment`, `research-privacy-safeguards/record-practitioner-consent` and `/record-practitioner-withdrawal`, `shared-asset-dependency-tracking/record-dependency-risk`, `shared-model-registration/record-reuse-authorization` and `/record-adoption-decline`. |
| `tools/access-capabilities.yaml` | pt4-033 | Labels and descriptions written and `described: true` for this domain's 9 TODO access capabilities: `bundle-indexing-and-competency-testing`, `catalog-change-control`, `catalog-error-correction`, `catalog-version-history`, `permissions-catalog-maintenance`, `practitioner-interviews-and-observation`, `research-privacy-safeguards`, `shared-asset-dependency-tracking`, `shared-model-registration`. |
| `domain-models/competency-questions.md` | pt4-017 | Retested `pt-catfix-02` (still partly) and `pt-prerelease-01` (still no). These are the two questions asked by `pt:role/catalog-steward` that cite the retired code 82. A retest line was added to each. |

## Graph changes needed

Product Team graph (`ontologies/product-team/knowledge-graph/graph.yaml`):

- **R-15:** remove the `gap` on stage 4, "Setup of the bundle, its prefix and its stewards", of `pt:journey/existing-product-ontology-build`. Its roles already list the three roles.
- **R-15:** add `pt:role/consensus-facilitator` `relates_to` `pt:capability/ontology-bundle-setup` (runs the consensus).
- **R-15:** add `pt:role/tmlu-steward` `relates_to` `pt:capability/ontology-bundle-setup` (allocates each domain's stewardship). `owned_by` `pt:role/catalog-steward` already exists; no new role is needed.
- **pt4-064:** add `pt:capability/ontology-bundle-setup` `relates_to` `tech:subdomain/shared-semantic-model-registry`, role "the prefix check, and the new prefix entry the team records; the registry approves nothing". No such edge exists today.
- **pt4-035:** add a `Document` node for each new cross-domain contract, with the `documented_by` edges the steward uses for cross-domain contracts:
  - `pt:catalog/contract/devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration`, from `pt:subdomain/devops` and `pt:subdomain/contracts-mcp-tool-catalog`;
  - `pt:catalog/contract/catalog-stewardship-change-control-to-product-engineering-specifications-for-stories`, from `pt:subdomain/catalog-stewardship-change-control` and `pt:subdomain/product-engineering`;
  - `pt:catalog/contract/responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation`, from `pt:subdomain/responsibilities-tmlus` and `pt:subdomain/catalog-stewardship-change-control`.

No journey stage, typed capability edge or role node is added beyond these.

## Error codes needed

Product Team `errors.md`:

- **Retire:** `pt.undecided.support-patterns-to-catalog-handover-not-agreed` (pt4-062, no replacement). No file of this domain cites it now. Still cited by `pt-customer-experience`'s `ontology-grounded-answering` (contract line 83, tool line 98) and `support-issue-pattern-capture` (contract lines 63 and 71, tool line 117), and by competency questions `pt-prerelease-01` and `pt-catfix-02` (retest lines added).
- **Add** (all Proposals):
  - `pt.not-ready.publication-not-decided-by-team`: catalog content is to be published outside the team and no team consensus decision to publish it is recorded. Nothing is published; take it to the team's consensus on row 130. Raised by `approved-knowledge-publishing` and `catalog-stewardship-change-control-to-marketing-accurate-positioning` (pt4-063).
  - `pt.not-permitted.catalog-licensing-reserved`: catalog content is to be licensed to another party. Nothing is licensed; the matter stays reserved outside the team. Raised by the same two contracts (pt4-063; pt3-045 oq 7).
  - `pt.not-permitted.research-use-beyond-safeguards`: research material is to be used beyond the safeguards applied to it, and the participant's fresh, separate consent or the team's consensus is not recorded. The material is not used. Raised by `research-privacy-safeguards` (P-42).
- **Narrow:**
  - `pt.undecided.publication-outside-the-team` becomes: where describing the product with the published language ends and publishing catalog content outside the team begins. Drop `approved-knowledge-publishing` and `catalog-stewardship-change-control-to-marketing-accurate-positioning` from "Raised by". The citers that stay are `customer-training-delivery`, `help-content-currency`, `user-guide-and-help-content-authoring` and `marketing-materials-production` (pt4-063; ROUND-2-OUTCOME section 6).
  - `pt.undecided.research-records-retention-period` becomes: a record kind neither P-12 nor P-52 covers (pt4-065).
- **pt4-021:** this domain no longer cites `pt.undecided.rule-review-selection-not-defined` or `pt.undecided.rule-review-outcome-record-not-defined` as error rows; only its open-question prose names them. They retire once the Technical files stop citing them (`tech-knowledge-engineering`).

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Product Team, Catalog stewardship & change control | Technical Team, Shared semantic model registry (two-way) | The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing | pt4-064 (label A). Both teams' maps. |
| Product Team, Customer support | Product Team, Catalog stewardship & change control | Widen row 134 to: "Recurring questions the approved catalog does not answer, and suspected catalog errors" | pt4-062 (b). Product Team map only (both the Customer Experience and Product Ontology sections, if the row appears twice). |

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/product-team/knowledge-catalog/contracts/ontology-grounded-answering.md` (line 83) and `tools/operations/ontology-grounded-answering.yaml` (line 98) | Remove the error row and `errors` entry `pt.undecided.support-patterns-to-catalog-handover-not-agreed`. A suspected catalog error now travels on row 134, widened (pt4-062). | `pt-customer-experience` |
| `ontologies/product-team/knowledge-catalog/contracts/support-issue-pattern-capture.md` (lines 63 and 71) and `tools/operations/support-issue-pattern-capture.yaml` (line 117) | Same removal. Name row 134 as the route for a suspected catalog error (pt4-062). | `pt-customer-experience` |
| `ontologies/product-team/knowledge-catalog/contracts/customer-discovery-research.md` (guarantee 8 and line 80), `capabilities/customer-discovery-research.md` (open question 9) and `tools/operations/customer-discovery-research.yaml` (line 160) | "Consent records as long as the material" (P-52) becomes "as long as the material plus 12 months" (C-03: P-12 governs and P-52 follows it). | `pt-customer-experience` |
| `ontologies/product-team/knowledge-catalog/contracts/usability-testing.md` | State P-52 for recordings and masked notes, P-12 for other raw material, and consent records as long as the material plus 12 months (pt4-065 B; C-03). | `pt-product-development` |
| `ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml` | Add the optional input "Links to the Domain Decision Records the choice rests on", from `pt:subdomain/domain-modeling-context-mapping`, `required: conditional`, matching the contract row written here (pt4-034). Confirm the contract row. | `pt-product-development` |
| `ontologies/product-team/knowledge-catalog/contracts/responsibility-allocation.md` | Add the output "The stewardship allocation" (role ids, by domain) to Catalog stewardship & change control, citing the new cross-domain contract. | `pt-management` |
| `ontologies/product-team/knowledge-catalog/contracts/marketing-materials-production.md` (open question 7 and the error row) | Keep `pt.undecided.publication-outside-the-team`, narrowed to where describing ends and publication begins (pt4-063). | `pt-go-to-market` |
| `ontologies/technical/tools/operations/shared-model-fault-notification.yaml` (open_questions, line 217) | The matching `consumes` entry now exists on `pt:operation/shared-model-registration/propose-model-adoption`; drop the "until then" note. | `tech-knowledge-engineering` |
| Technical Team: a receiving operation and a cross-domain contract for the prefix row | Design the operation that receives and lists a prefix entry (follow-up work under pt4-064). Say which side owns the row's cross-domain contract. | `tech-knowledge-engineering` |
| `ontologies/technical/knowledge-catalog/contracts/tool-catalog-refresh-in-pipelines.md` | Guarantee 5 sentence and scenario for tech4-062 A. The Product Team side is done here (pre-release report). | `tech-ai-agent-engineering` |

## W rows done and not done

| Row | Status |
| --- | --- |
| pt4-033 | **Done** for this domain: 12 permissions and 9 access capabilities described. The other domains' TODO lines are theirs. |
| pt4-034 | **Done in the contract** (see the Changed table). The tool-design input is left to `pt-product-development`, whose file it is. |
| pt4-035 | **Done:** three cross-domain contracts written (DevOps, Product engineering, Responsibilities & TMLUs). The Technical row has the Technical Team's contract. |
| pt4-017 | **Partly:** the two catalog-steward questions that cite code 82 were retested. The other 15 "Retest" flags in the Product Team file were not checked for this domain. |
| pt4-021 | **Done on this side:** this domain cites none of the four codes in an error row or tool design. Retirement waits on the Technical files and on `budget-tracking-and-variance`, `capacity-and-cost-planning` and `shipped-component-inventory` (other domains). |
| pt4-008 (S) | **Not done:** no checks or generators were run (no shell in this pass). |

## Open points

- **New codes.** Three codes are proposed. The steward may accept them or fold them into existing codes. Until `errors.md` defines them, `validate_catalog.py` and `validate_tools.py` will report them.
- **P-42** is applied only as its first sentence, on this domain's safeguards. Its second part, on approaching non-customers, belongs to customer discovery research (Customer feedback & discovery). No operation records a use beyond the safeguards. P-42 does not say which capability holds the participant's fresh consent; it is not designed here.
- **C-03 and pt4-065.** All periods are draft policy content and "needs evidence" (E-01 parked). No catalog policy entry states P-12, P-52 or C-03 yet; which team writes one is not named in the sources. Records management & retention still reaches Knowledge acquisition & practitioner research by no context-map row (contract open question 5).
- **P-38** (cover hand-back lists catalog changes with version history and holds) needs no change in this domain's files. `catalog-version-history` already supplies them. The hand-back is `pt-product-evolution`'s.
- **tech4-065:** no change. Stewards are already role ids here. Guide 8 is not edited until Standards approves with the CTO's agreement.
- **C-05** (masking before a sandbox hand-over or reverse engineering) is a Business Support privacy-policy rule. No file of this domain was changed for it. Whether the Technical Team's labelled draft proposals, which enter Knowledge acquisition & practitioner research, must state that masking was done is not stated.
- **pt4-064:** the prefix row has no cross-domain contract, and the sources do not say which side owns it.
- **New cross-domain contracts** name no event ids. The DevOps and Product engineering capabilities that send and receive on those rows are for `pt-product-development` to confirm.
- **pt4-094** (consent and incentive law for practitioner research) stays evidence. E-01: notes are added only after a licence check; state and provincial law stays parked (E-02); ethics.gc.ca is kept listed (E-03).
- **Cross-team conflicts:** none found. Checked against `tech-knowledge-engineering`, `tech-ai-agent-engineering`, `mgmt-shared-operations` and `mgmt-strategy-governance` on this domain's topic. tech4-062, tech4-063, tech4-065 and pt4-064 are applied as those agents consented.
