---
id: mgmt:domain-model/review/open-register-2/apply/pt-product-ontology
status: draft
owner: Management Team (Governance)
---

# Second open register apply: pt-product-ontology (Product Team, Product Ontology)

Items taken from `FINAL-SET.md`: pt2-006 and pt2-057 (this agent named first), tech2-049 (final answer names this agent first) and bss2-014 (changes `research-privacy-safeguards`, a file this domain owns). W rows of `register-product-team.md` naming this agent first: pt2-009, pt2-014, pt2-060. Rows naming "pt-* domain agents" (pt2-062, pt2-063) and rows naming another agent first (pt2-008, pt2-052) were not taken. P, R and E items (pt2-066, pt2-073; records already made on withdrawal and incentive rules under tech2-049) are not answered. Every file changed keeps `status: draft` and has `- ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (<item id>)` in its sources (`.feature` files in a header comment; tool designs in the operation's `open_note`). Paths are under `ontologies/product-team/`. No shell was available, so `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| pt2-006 | `knowledge-catalog/contracts/rule-correctness-review.md` | Related capabilities: added `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method` (stage 2 before stage 5; order only, the method optional); source line added |
| pt2-006 | `knowledge-catalog/contracts/catalog-error-correction.md` | Related capabilities: decided note that `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction`, both at stage 5 of `pt:journey/catalog-error-correction` (optional coaching during the correction); source line added |
| pt2-057 | `knowledge-catalog/contracts/evidence-handoff.md`, `knowledge-catalog/contracts/rag-source-curation.md` | Error rows for `pt.undecided.catalog-entries-on-withdrawn-source` now say the id is kept unchanged (decided); source lines added. `errors.md` row was already reworded (first register pt-006) |
| bss2-014 | `knowledge-catalog/contracts/research-privacy-safeguards.md` | Research-records input names the restricted research store's holder and says usability material is not held here; new guarantee 12 names both stores once with their holders (restricted research store in Knowledge acquisition & practitioner research; product research repository held by Product design & UX); open question 7 closed; rules-enforced line added |
| bss2-014 | `knowledge-catalog/capabilities/research-privacy-safeguards.md` | Decided paragraph on the two stores; open questions 7 (usability material settled) and 8 (two stores) restated as decided |
| bss2-014 | `knowledge-catalog/specifications/research-privacy-safeguards.feature` | New scenario "Practitioner research data and usability session material are kept in two stores, each with its holder"; header updated |
| bss2-014 | `tools/operations/research-privacy-safeguards.yaml` | Open question on where the store sits replaced by the two stores and their holders; stale line saying no operation records consent corrected |
| tech2-049 | `knowledge-catalog/contracts/research-privacy-safeguards.md` | New input "A practitioner's withdrawal", new output "The withdrawal record", new guarantee 13 (withdrawal recorded here, nothing more recorded; records already made follow Business Support's privacy policy, not decided; "pilot incomplete" recorded by `tech:capability/research-method-piloting`), new error row `pt.not-permitted.practitioner-withdrawn`; new open question 8 (partly decided) |
| tech2-049 | `knowledge-catalog/capabilities/research-privacy-safeguards.md` | Decided paragraph on withdrawal and hosted-pilot recruitment; the withdrawal open point narrowed to records already made |
| tech2-049 | `knowledge-catalog/specifications/research-privacy-safeguards.feature` | New scenario "A withdrawal is recorded and nothing more is recorded from the practitioner" |
| tech2-049 | `tools/operations/research-privacy-safeguards.yaml` | New command `pt:operation/research-privacy-safeguards/record-practitioner-withdrawal` (verb record; `ai_agent: with_person`; no approval, mode ai-assisted; guarantees 10, 13; permission `pt:permission/research-privacy-safeguards/record-practitioner-withdrawal`) |
| tech2-049 | `knowledge-catalog/contracts/practitioner-interviews-and-observation.md` | Recruitment input covers a hosted pilot; new input "The withdrawal record"; new guarantee 10 (team recruits for a hosted pilot here, Practitioner research methods recruits nobody; no further session recorded after a withdrawal; "pilot incomplete" is the Technical Team's record); error rows: new `pt.not-permitted.practitioner-withdrawn`, `pt.undecided.practitioner-participation-shortfall-or-withdrawal` narrowed to a shortfall outside a pilot (id kept); open question 4 partly decided |
| tech2-049 | `knowledge-catalog/capabilities/practitioner-interviews-and-observation.md` | Decided paragraph (hosted pilot recruitment; withdrawal); open question 4 and the not-settled list narrowed |
| tech2-049 | `knowledge-catalog/specifications/practitioner-interviews-and-observation.feature` | New scenarios "Practitioners for a hosted pilot are recruited here" and "Nothing more is recorded from a practitioner who has withdrawn"; header updated |
| tech2-049 | `tools/operations/practitioner-interviews-and-observation.yaml` | `record-session` reads the withdrawal record, cites guarantee 10, lists `pt.not-permitted.practitioner-withdrawn`; `record-practitioner-recruitment` cites guarantees 7 and 10 and covers a hosted pilot; stale open question ("no operation recruits practitioners yet") corrected |
| pt2-009 | `knowledge-catalog/capabilities/scope-change-modeling.md` | Stale sentences saying the graph description, the relation and the Venture proposer edge are still to change now say they were carried through (the Product Team graph already has the new description and neither edge); Venture proposer moved out of the contributing roles; source line added |
| pt2-014 | none | Already done: the Product Ontology operations the row lists (consent record, recruitment, access capability record, reuse authorization, adoption decline, pre-release report, rollback, dependency risk, scope change hand-over, quality results hand-over) exist in the tool designs (first register pt-102). The Finance part is `pt-finance`'s |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt2-006 | Product Team | Add edge `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method`, props `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-007); tech:catalog/contract/ontology-rule-correction-method; open-register-2 pt2-006"`, `note: "Stage 2 before stage 5 of pt:journey/catalog-error-correction; order only, the method is optional."` |
| pt2-006 | Product Team | Add edge `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction`, props `basis` as above, `note: "Both at stage 5 of pt:journey/catalog-error-correction; optional coaching during the correction."` |
| pt2-006 | Technical | Remove the stale edges `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/rule-correctness-review` (graph.yaml near line 24519, "Both used at stage 2") and `tech:capability/ontology-rule-correction-method` `precedes` `pt:capability/catalog-error-correction` (near line 24525, "stage 2 then stage 5"); `tech-knowledge-engineering`'s side, as the final answer says |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| tech2-049 | Product Team | `pt.not-permitted.practitioner-withdrawn` (new) | Something more is to be recorded from a practitioner whose withdrawal has been recorded in Research privacy safeguards. Nothing more is recorded. Next step: stop; records already made are handled under Business Support's privacy policy. Retry: no. Used by `research-privacy-safeguards` and `practitioner-interviews-and-observation` (contracts; `record-session`) |
| tech2-049 | Product Team | `pt.undecided.practitioner-participation-shortfall-or-withdrawal` | Keep the id; narrow the row's meaning to "too few practitioners take part in a round that is not a pilot". A withdrawal now has `pt.not-permitted.practitioner-withdrawn`; a pilot's shortfall is recorded as "pilot incomplete" by `tech:capability/research-method-piloting` |
| pt2-009 | Product Team | `pt.not-ready.proposed-ontology-not-approved` | Not retired: still used by `pt:catalog/contract/proposed-ontology-drafting`, `pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology` and `tools/operations/proposed-ontology-drafting.yaml` (files of `pt-product-evolution`). Retire under the mgmt-099 rule once those stop citing it. The register row names it `pt.undecided.…`; the code in `errors.md` is `pt.not-ready.…` |
| pt2-057 | Product Team | `pt.undecided.catalog-entries-on-withdrawn-source` | No change: id kept; the row already points to the route of FINAL-SET pt-006. Optionally cite "open-register-2 pt2-057 (id kept)" in its source column |

## Context-map links implied

None. (bss2-014, tech2-049, pt2-006 and pt2-057 all sit inside one subdomain or ride existing rows; the store held by Product design & UX is inside the Product Team.)

## Domain map

None.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt2-009 | pt-product-evolution | `knowledge-catalog/contracts/proposed-ontology-drafting.md`, `knowledge-catalog/contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md`, `tools/operations/proposed-ontology-drafting.yaml` | Stop citing `pt.not-ready.proposed-ontology-not-approved` where Product Evolution 2 makes it obsolete, so the steward can retire it; and check the cross-domain contract still says the proposed ontology reaches Scope change modeling (under PE 2 it reaches Strategic domain modeling) |
| bss2-014 | pt-product-development | Product Team `glossary.md` (steward) | Drop the sentence on whether the restricted store is the repository from the term "Product research repository" (the final answer's knock-on) |
| tech2-049 | tech-knowledge-engineering | `ontologies/technical/knowledge-catalog/contracts/research-method-piloting.md` and its tool design | Close open question 3 citing the Product Team's operations (`record-practitioner-recruitment`, `record-practitioner-withdrawal`); retire `tech.undecided.pilot-practitioner-recruitment-not-defined`; reword `tech.undecided.pilot-participation-shortfall-or-withdrawal` to the "pilot incomplete" outcome |
| pt2-060 | bss-data-management-security | `tools/operations/research-privacy-safeguards.yaml` (`record-practitioner-consent`, `record-practitioner-withdrawal`), `tools/operations/practitioner-interviews-and-observation.yaml` (`record-practitioner-recruitment`, `record-session`) | Review the personal-data flags (all marked `personal_data: true`); the review is the work item, no decision needed |
| tech2-049, pt2-014 | knowledge-steward (Product Team) | `tools/permissions.yaml`, `tools/access-capabilities.yaml`, `tools/lexicon.yaml` | Run `generate_tools.py`: new operation `record-practitioner-withdrawal` has no permission yet |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| tech2-049 | What happens to records already made when a practitioner withdraws, and any rule for incentives, are policy content (P); stated as open in both contracts |
| tech2-049 | A shortfall of practitioners in a round that is not a pilot is not decided; the undecided code stays for it |
| bss2-014 | Who holds each of the two stores is a role question (R), parked; retention periods for each store are policy content (pt2-044) |
| pt2-009 | The code cannot be retired until `pt-product-evolution`'s files stop citing it (mgmt-099 rule) |
| pt2-060 | The personal-data flag review is `bss-data-management-security`'s; not done here |
| pt2-062, pt2-063 | Named to "pt-* domain agents", not this agent first: TODO permission descriptions and unconsumed events of this domain's operations were not handled in this pass |
| all | No shell: `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` not run; new operation id, error code and guarantee numbers unchecked |
