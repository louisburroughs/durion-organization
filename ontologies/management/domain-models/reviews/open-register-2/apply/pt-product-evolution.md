---
id: mgmt:domain-model/review/open-register-2/apply/pt-product-evolution
status: draft
owner: Product Team (Durion Product Team)
---

# Apply notes: pt-product-evolution

Items: FINAL-SET pt2-054 and pt2-055 (named first); tech2-044 (Board choice C, carrying this agent's condition, changes the Innovation sharing files); pt2-050 (closes an open question in the Roadmap prioritization contract and tool design). No W row in the four `register-<team>.md` files names `pt-product-evolution` first (pt2-009 names `pt-product-ontology` first; pt2-012 is S, settled). pt2-053 (R) and pt2-056 (P) stay open and were not answered. No file of this domain says "Governance team" or treats a founder as hired; none of the other "Points this register adds" touches this domain.

## Changed

| Item | File | Change |
| --- | --- | --- |
| pt2-054 | `ontologies/product-team/knowledge-catalog/capabilities/innovation-sharing.md` | "Ends when" states the decided outcome of `pt:journey/local-innovation-sharing` ("The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey"); source line added. |
| pt2-054 | `ontologies/product-team/knowledge-catalog/contracts/innovation-sharing.md` | New guarantee 10: the journey's outcome is decided, with the report back sent by `tech:capability/product-team-innovation-intake` at stage 5 of `tech:journey/innovation-generalization-and-validation`; source line added. |
| pt2-055 | `ontologies/product-team/knowledge-catalog/capabilities/innovation-sharing.md` | "Starts when": the offer is shown by `props.note` and `props.basis` on the `triggers` edge to `tech:capability/semantic-model-registration`; no new field, schema change or stage gap; source line added. |
| pt2-055 | `ontologies/product-team/knowledge-catalog/contracts/innovation-sharing.md` | Guarantee 9 extended the same way; Related capabilities row for `semantic-model-registration` no longer says "to be applied in the graph" (the edge exists with note and basis); source line added. |
| tech2-044 | `ontologies/product-team/knowledge-catalog/contracts/innovation-sharing.md` | Inputs: "The experiment's findings" and "The meaning query" from `tech:capability/product-team-innovation-intake` on the row from Generalization & validation to Local innovation. Output: "The origin team's answer on meaning" (recorded by the Technical Team as advice). Guarantees 11 (findings recorded, nothing waits) and 12 (the answer is advice, the approval does not wait, and "The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation)"). Open question 5 now says `innovation-generalization` open question 2 is closed. New open question 9: which operation here gives the answer, and who answers for the team (role, parked). Source line added. |
| tech2-044 | `ontologies/product-team/knowledge-catalog/capabilities/innovation-sharing.md` | "Ends when" carries the findings, the meaning query and the non-binding advice; open question 6 notes the settlement and points to contract open question 9. |
| tech2-044, pt2-054, pt2-055 | `ontologies/product-team/knowledge-catalog/specifications/innovation-sharing.feature` | Header sources extended; two scenarios added: "The experiment's findings come back from the Technical Team's innovation intake and are recorded" and "The origin team's advice on meaning does not bind it to adopt the generalized result". |
| tech2-044, pt2-054 | `ontologies/product-team/tools/operations/innovation-sharing.yaml` | `record-innovation-outcome-and-adoption-report` widened: new conditional input "The experiment's findings" from `tech:subdomain/generalization-validation`, output and purpose name the findings, `when_to_use` cites tech2-044, guarantees now [4, 7, 8, 11]. `open_questions` gains a line on the meaning query (no operation gives the answer yet; contract open question 9) and the decided outcome. No operation, permission or error code added. |
| pt2-050 | `ontologies/product-team/knowledge-catalog/contracts/roadmap-prioritization.md` | Input "The assessment of an imposed change": carried on the existing row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change"; no new row. Related capabilities row for `imposed-change-assessment` `precedes` `roadmap-prioritization` no longer says "to be applied in the graph" (the edge exists with basis pt-053). Open question 9: the row part is settled. Source line added. The entry set of `imposed-change-assessment` is `pt-product-development`'s and was not touched. |
| pt2-050 | `ontologies/product-team/tools/operations/roadmap-prioritization.yaml` | Note on the input "The assessment of an imposed change": names `pt:capability/imposed-change-assessment` and the existing row in place of "no context-map row carries it". |

## Graph changes needed

None. The outcome wording of `pt:journey/local-innovation-sharing` adopted by pt2-054 is already in the Product Team graph; the `triggers` edge of pt2-055 already carries `props.note` and `props.basis` (pt-076); the edges pt2-050 names (owner `pt:role/product-engineer`, stage 2 use in `pt:journey/external-change-into-roadmap`, `imposed-change-assessment` `precedes` `roadmap-prioritization`) are already in the graph. The Technical stage 6 `uses` of `tech:journey/innovation-intake-and-experiment` (tech2-044) is the Technical Team's to give.

## Error codes needed

None. (`tech.undecided.meaning-check-with-origin-team-route` is retired by tech2-044 on the Technical side; not a code of this domain.)

## Context-map links implied

| Item | Map | Row | Change |
| --- | --- | --- | --- |
| tech2-044, pt2-054 | Product Team context map, Technical Team table (line 312) | Local innovation, "innovations discovered locally ⇄ adoption report, outcome and credit of a shared innovation", Two-way | Reword the return direction to name all three messages from Generalization & validation: the outcome and credit, the experiment's findings, and the meaning query (with the origin team's answer, advice, back). |
| tech2-044, pt2-054 | Technical context map (line 144 area) | Generalization & validation to Local innovation | Draw or reword the row so it names the same three messages (mirror of the Product Team row); `.dot` in both maps. |
| pt2-050 | Product Team context map (line 95) | Product engineering -> Product roadmap & improvement, "Assessment of an imposed change" | Add "open register pt-053" to the source column; no new row. |

## Domain map

None.

## Other domains' files

| Item | File | Change |
| --- | --- | --- |
| pt2-050 | `ontologies/product-team/knowledge-catalog/capabilities/imposed-change-assessment.md` and `contracts/imposed-change-assessment.md` (`pt-product-development`) | Close open question 1 by naming the existing row (Product Team context map line 95), as FINAL-SET pt2-050 says; `pt-product-development` writes it. |
| tech2-044 | `ontologies/technical/knowledge-catalog/contracts/innovation-generalization.md` and its entry (`tech-experimentation-innovation`) | Close open question 2 with the meaning check through `product-team-innovation-intake`, answer recorded as advice, approval does not wait, with the sentence "The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation)"; retire `tech.undecided.meaning-check-with-origin-team-route` by the mgmt-099 rule. |
| tech2-044 | `ontologies/technical/knowledge-catalog/capabilities/product-team-innovation-intake.md`, its contract and `tools/operations/product-team-innovation-intake.yaml` (`tech-experimentation-innovation`) | Name the experiment's findings and the meaning query as outputs to `pt:subdomain/local-innovation`, matching the inputs now in `pt:catalog/contract/innovation-sharing`. |

## Open points

| Item | Point |
| --- | --- |
| tech2-044 | Which operation in Local innovation gives the origin team's answer to a meaning query is not named by the decision; none was added (contract open question 9). Who answers for the origin team is a role question (`pt:role/innovation-liaison` is a candidate only), parked under Management open question 13. |
| tech2-044 | How long experiment records are kept stays open (P), on the Technical side. |
| pt2-053 | Which role confirms receivers are ready in a product hand-over, and whether receivers must agree: role question (R), parked; not applied. |
| pt2-056 | On-call and access overlap length, form of a measurable intended result, incubation and failure criteria, safeguard text for customer discovery research: policy content (P), not applied. |
