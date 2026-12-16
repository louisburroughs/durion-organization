---
id: bss:catalog/contract/data-quality-management
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/data-quality-management
graph_nodes: [bss:capability/data-quality-management]
sources:
  - bss:catalog/capability/data-quality-management
  - bss:catalog/specification/data-quality-management
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - bss:catalog/contract/business-data-ownership-assignment
  - bss:catalog/contract/data-catalog-maintenance
  - bss:catalog/contract/data-loss-recovery-support
  - pt:catalog/contract/analytics-data-preparation
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-060)
---

# Data quality management: capability contract

Promises Durion's teams that quality expectations for a business data asset stand only once the Data steward has approved them, that a reported quality problem is assessed and put to the data's recorded owner to fix at source, never fixed or reassigned here, and that the problem is followed up once the owner has fixed it. Written for one journey: *Resolving a business data quality problem* (`bss:journey/data-quality-issue`, stages 1, 3 and 5).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The catalog entry of the asset | That the asset exists in the data catalog, what it means and where it lives | Data governance & stewardship, Data catalog maintenance (same subdomain) | no | always |
| *Proposed.* The drafted quality expectation | What the asset's data is expected to meet (*Proposed* kind; what an expectation consists of is open, entry open question 9) | Data governance & stewardship (AI draft in a session the Data steward drives) | no | to approve an expectation |
| *Proposed.* The reported quality problem | That data in an asset does not meet its expectations or what a user needs of it, with the evidence found | Open: no context-map row carries it from a Product Team (for example Business analytics, `pt:catalog/contract/analytics-data-preparation`), the Technical Team or the Management Team (entry, open question 3); a check run here | Open: may hold examples of affected records (entry, open question 8) | at stage 1 |
| The recorded owner of the asset | The owner and steward recorded for the asset, or that none is recorded | Data governance & stewardship, Business data ownership assignment (same subdomain) | Open (`bss:catalog/contract/business-data-ownership-assignment`, open question 2) | at stage 3 |
| *Proposed.* The owner's report of the fix | That the owner has fixed the problem at source | Open: no context-map row carries it back from a Product Team or the Management Team (entry, open question 3) | no | at stage 5 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved quality expectation | An expectation agreed with the data's owner, published as advice; it binds no team (Data Management & Security 16) | Data governance & stewardship (held there) and the data's owner. Open: no context-map row carries it to the owner (entry, open question 3) | no |
| The report of an unfixed problem | That a problem put to the owner is still not fixed at source | Held open and reported in Data governance & stewardship (Data Management & Security 16). Open: to whom it is reported | no |
| A request for facilitation | That the owner has asked for help reaching agreement on a problem | Consensus facilitation & escalation support (Coaching & Advice), only if the owner asks (Data Management & Security 16). Open: no context-map row | no |
| *Proposed.* The drafted assessment of impact and cause | What the problem affects and what caused it, drafted for the Data steward's approval | Data steward (same subdomain) | Open (entry, open question 8) |
| The approved assessment of impact and cause | What the problem affects and what caused it, approved by the Data steward | The data's recorded owner. Open: no context-map row carries it out of the domain (entry, open question 3) | Open (entry, open question 8) |
| The hand-on to non-breach data loss | That the problem is customer data lost or corrupted inside a product without a breach | Data loss recovery support, Data steward (same subdomain) | Open (entry, open question 8) |
| The follow-up record | That the problem is fixed at source, or still open | Data governance & stewardship (held there) | no |
| *Proposed.* The notice to users of the data | That the problem existed and has been fixed | Open: users not identified and no row (entry, open question 4) | no |

No data asset, data value, owner's identity or personal data is written into this ontology repository. This file names kinds of fact only.

## Preconditions

1. To approve an expectation, or to assess a problem: the asset is described in the data catalog (scenario "A quality expectation stands only once the Data steward approves it", Given; `bss:catalog/contract/data-catalog-maintenance`).
2. To assess a problem: a quality problem has been reported or found by a check (scenario "A reported quality problem is assessed ...", Given; journey trigger).
3. To put a problem to an owner: an owner is recorded for the asset (same scenario, And; `bss:catalog/contract/business-data-ownership-assignment`, guarantee 3).
4. To follow up: the problem has been put to the owner, and the owner has reported it fixed at source (scenario "Follow-up after the owner has fixed the problem at source", Given).

## Guarantees

1. *Proposed:* An agent may draft expectations, assessments and follow-ups; none stands, is relied on or is sent until the Data steward approves it (graph mode and mode reason, candidate; every scenario's When).
2. *Proposed.* Checks of an asset's data run only against an approved expectation ("A quality expectation stands only once the Data steward approves it"; graph mode reason, "checks run as rules").
3. An approved assessment is put to the asset's recorded owner to fix at source; the data itself is not changed in Data governance & stewardship ("A reported quality problem is assessed and put to the data's recorded owner"; journey outcome).
4. Where no owner is recorded, that is said and the problem is put to nobody on an assumption ("No owner is guessed when none is recorded"; `bss:catalog/contract/business-data-ownership-assignment`, guarantee 3).
5. Where the assessment shows customer data inside a product lost or corrupted without a breach, the problem goes on to Data loss recovery support, and the loss stays with the Product Team ("Customer data lost or corrupted inside a product goes on as a non-breach data loss"; journey stage 3 gap; Business Support domain map, Decisions from review).
6. No product ontology is taken over; a correction in a product's catalog stays with its Product Team ("Follow-up after the owner has fixed the problem at source"; `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`).
7. A problem is recorded as fixed only once the owner has fixed it at source ("Follow-up after the owner has fixed the problem at source").
8. A quality expectation is agreed with the data's owner and published as advice; it binds no team and nothing is enforced on a team by it ("A quality expectation is agreed with the owner and published as advice"; Data Management & Security 16).
9. A problem the owner has not fixed stays open and is reported; it is taken to facilitation only if the owner asks ("An unfixed problem stays open and reported"; Data Management & Security 16).
10. Customer data inside a product is recorded as the Product Team's, and its problems are put to that team; Management Team data is fixed in its owning Management subdomain ("Corporate data is fixed in its owning subdomain"; Data Management & Security 16).
11. Where the problem is a wrong entry in a product's catalog, the approved assessment reaches the Product Team's Catalog stewardship & change control as the input of the correction ("An approved assessment of a wrong catalog entry is the input of the product's catalog correction"; Product Ontology 13).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An expectation or a problem concerns an asset not in the data catalog | `bss.not-found.data-asset-not-in-catalog` (existing) | Nothing is approved or assessed (precondition 1) | Has the asset described in Data catalog maintenance |
| *Proposed.* An expectation is to be relied on or checked against and the Data steward has not approved it | `bss.not-ready.quality-expectation-not-approved` (*new*) | Nothing is checked against it (guarantee 2) | Takes the draft to the Data steward |
| *Proposed.* The Data steward does not accept a drafted expectation | `bss.declined.quality-expectation-not-accepted` (*new*) | No expectation stands (guarantee 1) | Changes the draft and proposes it again |
| An assessment or follow-up is to be sent and the Data steward has not approved it | `bss.not-ready.quality-assessment-not-approved` (*new*) | Nothing is sent (guarantee 1) | Takes the draft to the Data steward |
| A problem is to be put to an owner and none is recorded | `bss.not-found.data-asset-owner-not-recorded` (existing) | Nobody is named on an assumption (guarantee 4) | Has an owner agreed in Business data ownership assignment |
| The capability is asked to fix the data itself | `bss.declined.data-fix-stays-with-owner` (*new*) | The data is not changed here (guarantee 3) | Puts the problem to the owner to fix at source |
| A correction in a product's catalog is to be made or held here | `bss.declined.product-ontology-stays-with-team` (existing) | Nothing of the ontology is taken over (guarantee 6) | Leaves it to the team's Catalog stewardship & change control |
| The problem is customer data lost inside a product and the capability is asked to own the loss or restore the data | `bss.declined.data-loss-restoration-stays-with-team` (existing) | Nothing is taken over (guarantee 5) | Goes on with Data loss recovery support; the team's SRE restores |
| A problem is to be followed up as fixed and the owner has not reported it fixed | `bss.not-ready.quality-problem-not-fixed-at-source` (*new*) | The problem stays open and is reported (guarantees 7 and 9) | Waits for the owner; the owner may ask for facilitation |
| *Proposed.* A problem is to be taken in from, or an assessment sent to, another team and no context-map row carries it | `bss.undecided.data-quality-problem-route` (*new*) | Nothing is sent or taken in on an unrecorded link | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Users of the data are to be told and who they are, or the route, is not decided | `bss.undecided.data-quality-notice-recipients` (*new*) | No notice is sent | Stops and raises the open question (entry, open question 4) |
| An approved expectation is to be applied as binding on a team | `bss.declined.quality-expectation-is-advice` (*new*) | Nothing is enforced on the team (guarantee 8) | Uses the expectation as advice agreed with the owner |

## Rules enforced

- `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`: guarantee 6 and its error.
- Business Support and Product Team domain maps, Decisions from review (customer data lost or corrupted without a security breach): guarantee 5. Not yet a catalog policy.
- *Proposed.* The graph's mode (AI-led and human-approved, candidate) and mode reason: guarantees 1 and 2.
- Context-map design rule (`CLAUDE.md`): Product Teams are customers; no routine approval gate. Behind guarantee 8 and `bss.declined.quality-expectation-is-advice`.
- Business Support decisions from the steward survey, Data Management & Security 16: guarantees 8 to 10.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Data quality management | requires | Business data ownership assignment (`bss:capability/business-data-ownership-assignment`) | Precondition 3 holds only because ownership was recorded there (stage 2, "Identification of the data's owner") |
| Data quality management | requires | Data catalog maintenance (`bss:capability/data-catalog-maintenance`) | Precondition 1 holds only because the catalog describes the asset |
| Analytics data preparation (`pt:capability/analytics-data-preparation`) | triggers | Data quality management | A problem found while preparing data starts the journey (stage 1; `pt:catalog/contract/analytics-data-preparation`, input "A data quality problem found"); no context-map row carries it |
| Data quality management | precedes | Catalog error correction (`pt:capability/catalog-error-correction`) | The assessment (stage 3) comes before the fix in a product's catalog (stage 4); mere order |
| Data quality management | precedes | Live product maintenance (`pt:capability/live-product-maintenance`) | The assessment (stage 3) comes before the fix in the product (stage 4); mere order |

Not reported: an edge from the stage 4 fixes back to the follow-up at stage 5, which would make a cycle with the edges above; the owner's report of the fix is an input with no row (entry, open question 3).

## Links

- Capability entry: [`../capabilities/data-quality-management.md`](../capabilities/data-quality-management.md)
- Specification: [`../specifications/data-quality-management.feature`](../specifications/data-quality-management.feature)
- Rules: [`../policies/data-catalog-leaves-product-ontologies-with-their-teams.md`](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md)
- Decisions: Business Support domain map, Data governance & stewardship row ("data catalog and quality"); Decisions from review, the two rows on customer data lost or corrupted without a security breach; Business Support decisions from the steward survey, Data Management & Security 16 (7 December 2026).
- Cross-domain contracts it relies on: none. No context-map row carries a quality problem in, or an assessment, follow-up or notice out; the row "Help when customer data is lost or corrupted without a security breach" carries Data loss recovery support's help, not this capability's output.

## Open questions

1. Decided (Data Management & Security 16): an expectation is advice agreed with the owner and binds no team (entry, open question 1).
2. Decided (Data Management & Security 16): an unfixed problem stays open and reported, with facilitation if the owner asks. To whom it is reported is not recorded (entry, open question 2).
3. The route for a problem in and the assessment and follow-up out (entry, open question 3).
4. Who the users of the data are and how they are told (entry, open question 4).
5. What starts an expectation and what it consists of (entry, open questions 5 and 9).
6. Decided (Data Management & Security 16): Management data is fixed in its owning subdomain. Decided (open register bss-060): the Data governance & stewardship link goes to Payroll & benefits and Accounting & financial reporting (Management Team) and to DevOps (each Product Team); which capability there fixes, and the rows' cross-domain contracts, are still to be added (entry, open question 6).
7. A suspected security breach found during assessment (entry, open question 7).
8. Personal data in a report's evidence (entry, open question 8).
