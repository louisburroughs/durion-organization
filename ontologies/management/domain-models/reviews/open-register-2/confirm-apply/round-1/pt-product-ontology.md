---
id: mgmt:review/open-register-2-confirm-round-1-pt-product-ontology
status: draft
owner: pt-product-ontology
---

# Round 1: `pt-product-ontology` (Product Team, Product Ontology)

These are my answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name me, and to Q-014, Q-047, Q-126 and Q-130 as the brief asks ([`../ROUND-1.md`](../ROUND-1.md)). I checked the recorded decisions first: `ontologies/product-team/domain-models/decisions-steward-survey.md` (Product Ontology 3, 8, 10 and 15), `../../CONFIRMATIONS.md` (point 15) and my step 2 notes ([`../pt-product-ontology.md`](../pt-product-ontology.md)). This file contains no policy content. Anything I invented is labelled **Proposal**.

## Q-006: point 15(e), `pt.undecided.ci-rejection-of-stale-documentation`

**Answer:** retire it and add no replacement code. Confirmation 15 (B) already retires the code; what it leaves open is whether a replacement is wanted, and the answer is that none is.

- **Why no replacement:** under Product Ontology 8, "stale" means out of step with the capability contract or the OpenAPI document. Under Product Ontology 10 as amended, tooling reports and ontology findings go to the team's release decision, and a check blocks only where an approved standard says so or where the team adopted it into its own pipeline as blocking. So stale documentation is a finding in the pre-release report (Catalog stewardship & change control to DevOps, Product Team `context-map.md` line 133). Where the check blocks, the existing `pt.declined.blocking-check-failed` already applies.
- **Product Team side:** nothing more to do. `errors.md` line 812 already shows the code as retired with "no replacement named". The steward may change that text to "none: decided (Product Ontology 8 and 10)" once this round is confirmed.
- **What I need from `tech-delivery-practices-tooling`:** reword open question 2 of `ontologies/technical/knowledge-catalog/capabilities/documentation-and-permissions-checks.md` (line 111), and the matching open question in its tool design, to the decided position above.
- **What I need from the owner of `tool-catalog-refresh-in-pipelines`** (I take it to be `tech-ai-agent-engineering`; the owner should confirm): `ontologies/technical/knowledge-catalog/contracts/tool-catalog-refresh-in-pipelines.md` (line 110, open question 3) and its capability entry (line 112) also cite the code. Neither citation is listed in Q-006, and both need the same rewording.
- **`tech.undecided.documentation-check-rejection-effect-not-defined`:** this is a Technical code, so retiring it is `tech-delivery-practices-tooling`'s call. My side has no objection: the same reading (Product Ontology 10, with Knowledge Engineering 2 cited by that agent) settles both codes. This agrees with `tech-delivery-practices-tooling`'s view in its notes, line 89.

## Q-055: three Technical method events with no Product Team consumer

**Answer (Proposal, unchanged from my step 2 notes; needs agreement from `tech-ai-agent-engineering`):** add a `consumes` mirror on these operations, each with the emitter's id and fact:

| Event | Consuming capability (subdomain) | Operation |
| --- | --- | --- |
| `tech:event/agent-led-domain-research/domain-research-method-approved` | `rag-source-curation` (Knowledge acquisition & practitioner research) | `propose-source` |
| `tech:event/ambiguity-detection/ambiguity-detection-method-approved` | `evidence-handoff` (Knowledge acquisition & practitioner research) | the operation that hands evidence on; the exact operation name is to be checked in `evidence-handoff.yaml` when this is applied |
| `tech:event/rule-proposal-for-stewards/rule-proposal-method-approved` | `rule-classification-and-state-modeling` (Catalog stewardship & change control) | the operation that drafts candidate rules |

All three mirrors use `cross_domain_contract: tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`, with counterpart `tech:subdomain/domain-agent-methods`.

- **Receiving subdomain (open question 1 of that Technical cross-domain contract, which asks for my agreement):** the row lands in Knowledge acquisition & practitioner research, and I agree with that. The rule-proposal method reaches Rule classification and state modeling inside the Product Ontology domain, where subdomains may share a model (`CLAUDE.md`, context-map design rules). No new row is needed.
- **What would change my mind:** if `tech-ai-agent-engineering` settles `tech.undecided.rule-proposal-method-receiver-not-agreed` by wanting a row direct to Catalog stewardship & change control, I would accept it. The consumer would stay the same, and the cartographer would draw that row in both maps.
- **To adopt:** `tech-ai-agent-engineering` settles the receiver code and writes the two missing capability contracts (`agent-led-domain-research` and `ambiguity-detection`).
- **Not part of this item:** `agent-conducted-practitioner-interviews/agent-interview-method-published` is already consumed by `practitioner-interviews-and-observation` (`record-session`), as recorded in my step 2 notes.

## Q-057: `pt.undecided.technical-choice-destination`

**Answer:** retire the code and add no replacement. Product Ontology 3 already names the destination (Product engineering's ADR set, linked both ways with the Domain Decision Records).

- **Product Ontology side:** when Rule classification and state modeling sets a technical choice apart, it passes the choice inside the domain to Model decision record (Domain modeling & context mapping). The choice then reaches Product engineering on the existing row "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways" (Product Team `context-map.md` line 137).
- **Files to change when this is applied:**
  - the error row at line 79 of `ontologies/product-team/knowledge-catalog/contracts/rule-classification-and-state-modeling.md`;
  - the error at line 186 of `tools/operations/rule-classification-and-state-modeling.yaml`;
  - the code at line 1009 of `errors.md` (retired, basis Product Ontology 3);
  - the "Where it is recorded is not defined" text of the glossary term "Architecture decision".
- **Proposal, for the cartographer:** widen the label of row 137 to "Links between Domain Decision Records and ADRs, both ways, and technical choices set apart for an ADR". This adds no new row. The alternative is to keep the label and treat the choice as covered by "links".
- **Needs agreement from:** `pt-product-development` (that Product engineering receives the choice there) and `context-map-cartographer` (the label).

## Q-129: `pt.undecided.bundle-licence-advice`

**Answer (Proposal; needs agreement from `bss-legal` and `context-map-cartographer`):** narrow the code, then retire it once the row below exists.

- **The half already decided:** the code covers two cases. The second, recording the ontology as an IP asset, is decided by Product Ontology 15. It travels on the existing two-way row "Catalog stewardship & change control | The approved inventory, for recording the bundle as Durion IP by notice" (Product Team `context-map.md` line 338; Business Support `context-map.md` line 270). Assigning the bundle or licensing it to others is already covered by `pt.not-permitted.matter-reserved-outside-team`.
- **The half still open:** licence advice that Ontology bundle setup (Catalog stewardship & change control) asks for at setup. I propose to widen that same two-way row in both maps to add "licence advice for the bundle, on the team's request". This does not add a new row: the graph already has `pt:capability/ontology-bundle-setup` `relates_to` `bss:subdomain/intellectual-property-support`. The advice is a service the team asks for, not an approval gate, and the licence stays proprietary by default (guarantee 4).
- **Once the row is widened:** remove the error row from `ontology-bundle-setup.md` (line 76) and from `ontology-bundle-setup.yaml` (line 108), mark open question 3 as decided, and retire the code with no replacement.
- **What I need from `bss-legal`:** agreement that Intellectual property support gives this advice on that row.
- **If `bss-legal` objects:** keep the code, narrowed to licence advice only.

## Q-014

**Stand aside.** `mgmt.undecided.personal-stake-in-decision` is not cited in any Product Ontology file.

## Q-047

**Stand aside.** None of the listed Management codes is cited in this domain.

## Q-126

**Stand aside.** None of the listed codes is in this domain. One related note: `pt.undecided.rule-review-selection-not-defined` is this domain's code but is cited only in Technical files. It stays open as policy content (criteria unwritten; Q-128, P).

## Q-130: doubtful codes (my share)

**Answer:** of the 16 doubtful codes this domain owns, one moves and 15 stay open.

- **Moves:** `technical-choice-destination`, answered under Q-057 above.
- **Stay open:** the other 15. At step 2, no recorded decision settled any of them, and I propose no answer for them in this round:
  - `proposal-model-agreement`
  - `approver-of-meaning-not-defined`
  - `published-language-in-product-transfer`
  - `api-documentation-differs-from-contract`
  - `change-of-meaning-or-fix`
  - `conflicting-rule-sources`
  - `permissions-record-route-to-product-engineering`
  - `pipeline-regeneration-handover-not-agreed`
  - `reusers-consultation-before-change`
  - `shared-asset-status-not-defined`
  - `shared-model-versioning-convention`
  - `stories-and-specifications-link`
  - `tool-confirmation-not-decided`
  - `personal-data-in-rule-review-evidence`
  - `rule-review-outcome-record-not-defined`
- **`approver-of-meaning-not-defined`:** this is a role question (R), so it belongs in Management open question 13.
- **`personal-data-in-rule-review-evidence`:** this one needs `bss-data-management-security`'s privacy requirements before it can settle.

## Items naming me that are not in this round

- **Q-127 (E):** `practitioner-consent-recording` turns on US state recording-consent law (which states is still open) and Canadian federal and provincial privacy law. The RAG holds no source for either.
- **Q-128 (P):** the rule-review criteria and the incentive rule are policy content.

I give no answer to either here.
