---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/apply/bss-legal
status: draft
owner: Management Team (Governance)
---

# Open points applied: Legal (Business Support), points 2 and 5

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 2 | `ontologies/business-support/knowledge-catalog/capabilities/signature-routing.md` | Source line added. The "Management Team's own purchases" bullet no longer says team-vendor coverage and producer stay open: the condition covers own purchases and vendors every product depends on, Procurement produces the result, a team's own vendor contract within its limits needs none, and the check neither asks for nor stops on one for it. |
| 2 | `ontologies/business-support/knowledge-catalog/specifications/signature-routing.feature` | Source line added. New scenario "A Product Team's own vendor contract within its limits needs no Procurement supplier risk result". |
| 2 | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | Source line added. Guarantee 11 states the decision; open question 10 closed. |
| 5 | `ontologies/business-support/knowledge-catalog/capabilities/outside-counsel-engagement.md` | Source line added. New exception "Counsel for a financing is not instructed here": one named Finance & Investor Relations subdomain instructs through Corporate purchasing; Legal advises on request and does not instruct; dispute handover to Disputes & claims; regulator inquiry led by Compliance. |
| 5 | `ontologies/business-support/knowledge-catalog/specifications/outside-counsel-engagement.feature` | Source line added. New scenario "Counsel for a financing is not instructed here". |
| 5 | `ontologies/business-support/knowledge-catalog/contracts/outside-counsel-engagement.md` | Source line added. New guarantee 9 and an error-behaviour row with a "Code needed" placeholder. |

## Graph changes needed

None.

## Error codes needed

| Point | Team | Code | Meaning |
| --- | --- | --- | --- |
| 5 | Business Support | `bss.declined.financing-counsel-instructed-from-finance-investor-relations` | Outside counsel engagement was asked to instruct counsel for a financing; nobody is instructed here and the need goes to the named instructing subdomain of Finance & Investor Relations. Same class and shape as `bss.declined.dispute-counsel-instructed-from-disputes-claims`. Then replace the placeholder in `contracts/outside-counsel-engagement.md`. |

## Context-map links implied

| Point | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 5 | Business Support, Regulatory & compliance advisory and Contract support | Management Team, Finance & Investor Relations (the instructing subdomain: New investor relations, Capital planning or Existing investor relations) | Advice on financing documents, on request; Legal does not instruct financing counsel | Customer-supplier (advice). Check first whether a Legal to Finance & Investor Relations row exists; add or reword it on both teams' sides only if not. |
| 2 | Management Team, Enterprise risk and Procurement | (reword) | The line "a team vendor's risk back" (Management context map, about line 102) is to read: a team vendor's risk reaches Enterprise risk through the team's own risk report. This is the decision's own note; the Management cartographer owns the edit. | None (rewording) |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 2 | Business Support | Any open question in the Business Support domain map on whether supplier risk covers team vendors or who produces it: closed by point 2. I found none open in the catalog beyond the entries above; the knowledge-steward should check the domain map. |
| 5 | Business Support | Any open question on who instructs financing counsel: closed by point 5 (Finance & Investor Relations instructs; Legal advises). |

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 2 | `bss-procurement-advisory` | Vendor security and vendor-dependency guidance entries | Say that on request it gives a team supplier-risk guidance and a checklist, and that the team makes and keeps its own result. Its own point; listed so the two sides match. |
| 2 | `mgmt-shared-operations` | `mgmt:capability/supplier-risk-and-exit-planning` entry | Produces the result for own purchases and vendors every product depends on, not for team vendors. |
| 5 | `mgmt-finance-investor-relations` | Financing counsel and capital-raise entries (`contract-counsel` use) | Name the one instructing subdomain by matter; Legal advises only. |
| 5 | `mgmt-risk-compliance` | Disputes & claims and Compliance entries | Handover of a financing that becomes a dispute; Compliance leads a regulator inquiry. |

## Open points

| Point | Why it could not be carried through |
| --- | --- |
| 5 | `tools/operations/outside-counsel-engagement.yaml`: the `hand-over-counsel-brief` operation's `when_not_to_use` should add "or counsel for a financing", and the new error code should be listed once defined. Not edited, because the assembled `permissions.yaml` and `lexicon.yaml` would then need regenerating (`python3 scripts/generate_tools.py`), and I have no shell. |
| 5 | Financing documents as a drafting or negotiation scope (`bss.undecided.transaction-contract-support-scope`, contract drafting and negotiation support) stay open: the decision settles who instructs counsel, not whether Contract support drafts financing documents. |
| 2 | Which results "apply to that route" for a team vendor contract is still the list per contract type (signature-routing open question 9). |
