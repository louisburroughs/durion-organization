---
id: mgmt:catalog/contract/equipment-disposal
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/equipment-disposal
graph_nodes: [mgmt:capability/equipment-disposal]
sources:
  - mgmt:catalog/capability/equipment-disposal
  - mgmt:catalog/specification/equipment-disposal
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/legal-hold-handling
  - mgmt:catalog/contract/workplace-asset-register
  - mgmt:catalog/contract/fixed-asset-accounting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Equipment disposal: capability contract

Promises the corporation, and Records management & retention as the setter of the retention and hold rules, that old workplace equipment leaves use only with company data removed, a role holder's confirmation of that removal and of the disposal, and a record of it; that data a legal hold covers is not removed while the hold applies; and that an outside disposal vendor is one arranged through Procurement.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The equipment to be taken out of use | Which piece of workplace equipment is due to leave use | Workplace technology planner (retirement schedule from the workplace technology plan); Workplace technology & support | no | always |
| The equipment as the register holds it | That the equipment is in the workplace asset register, and its state | Workplace asset register (Workplace technology & support) | no: the equipment, not its last holder | always |
| Whether a legal hold covers company data on the equipment | That a hold covers it, or that none does; never the matter behind the hold | Records management & retention (Business Support Team; `bss:capability/legal-hold-handling`), on the Management context-map row from the Business Support Team to Workplace technology & support ("Notice to suspend disposal and a hold check at disposal"; Data Management & Security 14, open register bss-059) | yes where it names the person whose data is covered | always |
| The security policies data removal works within | Published policies | Security policy & risk (Business Support Team), on the context-map row "Security and access policies" into Workplace technology & support. Open: their content is not in the repository | no | always |
| The outside disposal vendor | That a vendor is arranged for the disposal | Procurement (Corporate buyer) | no | when an outside vendor is used |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The confirmation that company data is removed | That a role holder has confirmed the removal for the equipment | Workplace technology & support | no |
| The disposal record | That the equipment was disposed of, when and by which route | Workplace technology & support; the workplace asset register | no |
| *Proposed.* The report of the disposal for the books | That the equipment was disposed of | Accounting & financial reporting. Open: no context-map row carries it (entry, open question 4) | no |
| *Proposed.* Evidence of disposal | That the equipment and the data on it were disposed of | Records management & retention (Business Support Team). Open: what it is, and no context-map row carries it (entry, open question 3) | no |

## Preconditions

1. The equipment is to be taken out of use (graph: Workplace technology planner contributes "Retirement schedule from the workplace technology plan"; scenario "Old equipment is disposed of with company data removed and the disposal recorded", Given).
2. *Proposed.* The equipment is in the workplace asset register (`mgmt:capability/workplace-asset-register`). Open: registration on purchase is not yet written (`mgmt:catalog/contract/workplace-asset-register`).
3. No legal hold covers company data on the equipment (`bss:capability/legal-hold-handling`, contract guarantee 5; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`; scenario "Company data under a legal hold is not removed").
4. The security policies data removal works within are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`). Not yet true: their content is not in the repository.
5. Where an outside vendor is used, Procurement has arranged it (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`; scenario "An outside disposal vendor is one arranged through Procurement").
6. The records on the equipment have been preserved; wiping it is then the disposal of copies, started by the retirement schedule (Data Management & Security 14; scenario "Equipment is wiped only once its records are preserved").

## Guarantees

1. Equipment disposed of is out of use, company data has been removed from it, and the disposal is recorded ("Old equipment is disposed of with company data removed and the disposal recorded").
2. *Proposed.* No equipment is disposed of until a role holder has confirmed that company data has been removed ("Nothing is disposed of before a role holder confirms that company data is removed"; graph mode reason, candidate).
3. Each disposal takes effect only once a role holder has confirmed it ("Old equipment is disposed of with company data removed and the disposal recorded"; graph mode reason, candidate).
4. Company data a legal hold covers is not removed while the hold applies, and the equipment that holds it is not disposed of ("Company data under a legal hold is not removed").
5. An outside disposal vendor is one arranged through Procurement; no vendor is engaged and nothing is bought from Workplace technology & support ("An outside disposal vendor is one arranged through Procurement").
6. It sets no retention period, places or lifts no legal hold and records nothing in the books (entry, Where it sits).
7. The check for legal holds is made again when the disposal takes effect; a hold found then stops it as under guarantee 4 (Data Management & Security 14; scenario "Holds are checked again when the disposal takes effect").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The equipment is not in the workplace asset register | `mgmt.not-found.asset-not-in-register` (existing) | Nothing is disposed of | Checks which equipment is meant; registration is outside this draft |
| A legal hold covers company data on the equipment | `bss.declined.records-under-legal-hold` (existing, Business Support) | The data is not removed and the equipment is kept (guarantee 4) | Waits for the hold to be lifted |
| *Proposed.* Disposal is asked for and no role holder has confirmed that company data is removed | `mgmt.not-ready.data-removal-not-confirmed` (new) | Nothing is disposed of (guarantee 2) | Takes the removal to the Workplace technology administrator |
| *Proposed.* The role holder does not accept that company data has been removed | `mgmt.declined.data-removal-not-accepted` (new) | Nothing is disposed of; the equipment stays out of use. Open: what follows (entry, open question 6) | Removes the data again and puts it forward |
| *Proposed.* The security policies for data removal are not published | `mgmt.undecided.security-and-access-policies-not-defined` (existing) | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The records on the equipment are not yet preserved | `mgmt.undecided.retention-of-data-on-equipment` (existing; decided by Data Management & Security 14 that preservation comes first, so to be reworded) | Nothing is wiped until the records are preserved (precondition 6) | Has the records preserved; how preservation is confirmed is open (entry, open question 1) |
| An outside vendor is to be used and Procurement has arranged none | `mgmt.not-ready.disposal-vendor-not-arranged` (new) | Nothing goes to a vendor (guarantee 5) | Asks Procurement to arrange one |
| *Proposed.* The outside vendor does not take the equipment or does not confirm the disposal | `mgmt.provider-unavailable.disposal-vendor-not-delivering` (new) | The disposal is not recorded as done. Open: what follows | Takes it to the Corporate buyer; handling is open |
| *Proposed.* Which disposal rules of the states involved apply is needed | `mgmt.undecided.equipment-disposal-rules-by-state` (new) | Open | Stops and raises the open question (entry, open question 8) |
| *Proposed.* The disposal is to be reported for the books and no agreed message carries it | `mgmt.undecided.asset-report-handover-not-agreed` (existing) | The disposal record stands in Workplace technology & support; nothing is reported to the books on an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* Evidence of disposal is to go to Records management & retention and no hand-over is defined | `bss.undecided.disposal-evidence-from-holder` (existing, Business Support) | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The state to record after disposal is one no rule names | `mgmt.undecided.asset-states-not-defined` (existing) | Open | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 4; data removal works within the policies.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: precondition 5 and guarantee 5.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3, guarantees 4 and 6.
- Graph mode reason ("a role holder should confirm data removal and each disposal"; candidate): guarantees 2 and 3. Not a catalog rule.

## Related capabilities

Edges to other capabilities in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Equipment disposal | requires | Legal hold handling (`bss:capability/legal-hold-handling`) | Precondition 3 holds only because legal hold handling says whether a hold covers the data (stage 4 before stage 5) |
| Equipment disposal | parallel_with | Records disposal (`bss:capability/records-disposal`) | Both in stage 5; each holder disposes of what it holds and no source orders them |
| Equipment disposal | requires | Security policy and standards (`bss:capability/security-policy-and-standards`) | Company data is removed within Business Support's published security policies (precondition 4) |

## Links

- Capability entry: [`../capabilities/equipment-disposal.md`](../capabilities/equipment-disposal.md)
- Specification: [`../specifications/equipment-disposal.feature`](../specifications/equipment-disposal.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Management domain map, Decisions from review, "Who plans the company's internal (non-product) systems and disposes of old equipment?" and "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none written. The hold notice and check cross on the context-map row from the Business Support Team to Workplace technology & support; no row carries the evidence of disposal or the disposal report for the books; Procurement is in the same domain.

## Open questions

1. Decided (Data Management & Security 14): wiping is the disposal of copies once the records are preserved; no retention period has to pass. How preservation is confirmed is open (entry, open question 1).
2. Decided (Data Management & Security 14; open register bss-059): the hold notice and the hold check at disposal reach Workplace technology & support on the context-map row from the Business Support Team, so `bss.undecided.legal-hold-notice-handover-message` is no longer used here (confirm-apply, 10 December 2026). Still open: no context-map row carries evidence of disposal to Records management & retention (entry, open question 3).
3. No context-map row carries the disposal report to Accounting & financial reporting (entry, open question 4).
4. The data-removal method and the security policies behind it (entry, open question 5).
5. What follows when data cannot be removed or a vendor fails (entry, open question 6).
6. Outside law on data removal and e-waste: US federal and the states involved (not listed), then Canada (entry, Evidence).
