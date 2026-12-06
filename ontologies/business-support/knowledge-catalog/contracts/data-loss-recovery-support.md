---
id: bss:catalog/contract/data-loss-recovery-support
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/data-loss-recovery-support
graph_nodes: [bss:capability/data-loss-recovery-support]
sources:
  - bss:catalog/capability/data-loss-recovery-support
  - bss:catalog/specification/data-loss-recovery-support
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Data loss recovery support: capability contract

Promises a Product Team that finds customer data lost or corrupted inside its product without a security breach that Data governance & stewardship will help it establish what was lost, who owns it and the state to restore it to, and help it prepare its account of actions taken; that the Privacy officer joins when personal data is involved; and that a security cause moves the case to Security operations & incident response. The team keeps the loss, the restoration and the report. Written for *Preparing a team for the loss of a critical vendor* (`bss:journey/vendor-dependency-preparation`, stage 4), where **what the capability does is not recorded**: no input, output, precondition or guarantee below is specific to that stage (open question 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The report of the loss | That customer data inside the product is lost or corrupted, and what the team knows of it | SRE (Product Team), Site reliability engineer (context-map row "Help when customer data is lost or corrupted without a security breach", out to the team; graph edge) | Open: no, as far as it describes data by kind; the lost data itself stays in the product | always |
| The confirmation of the cause | That no security incident lies behind the loss, or that one does | Security operations & incident response, Security incident responder (graph edge, same domain) | no | always, before restoration is worked on |
| What the catalog records | The data assets involved and their owners as recorded | Data governance & stewardship (data catalog; Business data ownership assignment) (same subdomain) | no | when the assets are catalogued |
| The Privacy officer's participation | The check whether the loss triggers a notification duty | Privacy & data protection (same domain; decision from review) | no | when personal data is involved |
| What the vendor holds and the data-return terms sought | Open: not recorded for this journey (open question 1) | Open | Open | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| What was lost, whose it is and the state to restore | The established extent of the loss, the owner of the data and the state to restore it to | SRE (Product Team), Site reliability engineer | no (kinds and owners, not the data) |
| The case, when a security cause is found | The loss and what is known of it | Security operations & incident response, Security incident responder | Open |
| The draft account of actions taken | A draft of the Product Team's report of what happened and what was done | SRE (Product Team). Open: whether it also goes to Enterprise risk from here (open question 2) | no |

## Preconditions

1. The Product Team has reported the loss and asked for help (scenario "A Product Team is helped to establish what was lost, whose it is and the state to restore", Given and When; context-map row, a service out to the team).
2. To work on restoration: no security incident has been found behind the loss (scenario "A security cause moves the case to security incident response"; graph edge).
3. To prepare the account: the loss has been handled (scenario "The account of actions taken is the Product Team's report", Given).

## Guarantees

1. The Data steward works with the team to establish what was lost, who owns it and the state to restore it to; AI may help reconstruct and draft, and no step is taken without a person ("A Product Team is helped to establish what was lost, whose it is and the state to restore"; graph mode reason).
2. The Product Team restores the data and owns the incident in its product; Data governance & stewardship restores nothing ("The Product Team owns the loss and restores the data"; decision from review; graph edge).
3. When personal data is involved, the Privacy officer joins and checks whether the loss triggers a notification duty ("Privacy & data protection joins when personal data is involved"; decision from review).
4. When a security incident is found behind the loss, Security operations & incident response takes the case over ("A security cause moves the case to security incident response"; graph edge).
5. The account of actions taken is the Product Team's report to the Management Team's Enterprise risk; this capability helps draft it ("The account of actions taken is the Product Team's report"; graph description and edge).
6. Nothing is done at stage 4 of `bss:journey/vendor-dependency-preparation` on an assumed reading of the capability: the question is raised (*Proposed* shape; open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Help is asked for and the team has reported no loss | `bss.not-ready.data-loss-not-reported` (*new*) | Nothing is established on an assumption | The team reports the loss, then asks again |
| The capability is asked to restore the data or to own the incident | `bss.declined.data-loss-restoration-stays-with-team` (*new*) | Nothing is restored here (guarantee 2) | The team's SRE restores the data |
| A security incident is found behind the loss | `bss.withdrawn.data-loss-security-cause-found` (*new*) | The case passes to Security operations & incident response (guarantee 4) | Security incident response handles it as a security incident |
| The account of actions taken is to go to Enterprise risk from Data governance & stewardship and no context-map row carries it | `bss.undecided.data-loss-account-route` (*new*) | The draft goes to the Product Team only | Stops and raises the open question (open question 2) |
| The capability is asked to help secure exit and data-return terms with a vendor | `bss.undecided.data-loss-support-in-vendor-preparation` (*new*) | Nothing is done on an assumed reading (guarantee 6) | Stops and raises the open question (open question 1); Contract drafting and Vendor dependency advice continue |
| The assets involved are not in the data catalog | `bss.not-found.data-asset-not-in-catalog` | Nothing is guessed about their owner | Establishes the owner with the team |
| A record of help asked about does not exist | `bss.not-found.no-data-loss-recorded` (*new*) | Nothing is changed | Checks which loss is meant |

## Rules enforced

- Business Support domain map, Decisions from review ("Who owns customer data that is lost or corrupted inside a product without a security breach?" and "Which Business Support subdomain helps ...?"): guarantees 2, 3 and 5. Not yet a catalog policy.
- `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`: what was lost is established from the catalog, without taking over the product ontology (*Proposed* reading).
- The graph's mode (AI-assisted, candidate): guarantee 1.

## Related capabilities

Edges to capabilities of `bss:journey/vendor-dependency-preparation` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Data loss recovery support | parallel_with | Contract drafting (`bss:capability/contract-drafting`) | Both at stage 4, "Securing of exit and data-return terms"; no source orders them or says what passes between them (open question 1) |

Not reported: any `requires` or `triggers` with Contract drafting, Vendor dependency advice or the Product Team's Team vendor exit planning, because the capability's part in the stage is not recorded.

## Links

- Capability entry: [`../capabilities/data-loss-recovery-support.md`](../capabilities/data-loss-recovery-support.md)
- Specification: [`../specifications/data-loss-recovery-support.feature`](../specifications/data-loss-recovery-support.feature)
- Rules: [`../policies/data-catalog-leaves-product-ontologies-with-their-teams.md`](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md)
- Decisions: Business Support domain map, Decisions from review, the two rows on customer data lost or corrupted without a security breach.
- Cross-domain contracts it relies on: none written. The row "Data governance & stewardship | Help when customer data is lost or corrupted without a security breach | Out to the team" (Business Support map; "SRE | ... | Into the Product Team" in the Product Team map) has no cross-domain contract; it is owned on this side, but this journey does not use it, so none was written here.

## Open questions

1. What the capability does at stage 4 of `bss:journey/vendor-dependency-preparation`, or whether another capability belongs there (entry, open question 1). Needs agreement from `bss-procurement-vendors` and `bss-legal`.
2. How the account of actions taken reaches Enterprise risk (entry, open question 2). Needs agreement from `mgmt-risk-compliance`.
3. What "who owns it" means for customer data (entry, open question 3).
4. What starts the help (entry, open question 4).
5. Who approves a restore (entry, open question 5; `pt.undecided.restore-approver-in-incident`).
6. Whether the capability helps draft the notice to affected customers (entry, open question 6).
7. The record of the help (entry, open question 7).
