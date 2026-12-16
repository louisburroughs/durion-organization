---
id: bss:catalog/contract/ip-recording
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/ip-recording
graph_nodes: [bss:capability/ip-recording]
sources: [bss:catalog/capability/ip-recording, bss:catalog/specification/ip-recording, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, pt:catalog/policy/reference-material-rights-not-assumed, bss:catalog/capability/licence-clearance-recording, mgmt:catalog/contract/ip-ownership-and-assignment-approval, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 16)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-080)"]
---

# IP recording: capability contract

Promises Durion, and Product portfolio management which owns Durion's intellectual property, that an asset that may be Durion IP is recorded with where it came from, reviewed afterwards by the IP recorder; and promises that recording never assigns intellectual property, decides who owns it, files a registration or treats third-party material as Durion's. It sits in Intellectual property support. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Notice of an asset that may be Durion IP | That a team has created or acquired software, content, a brand or another asset (in this journey, the ontology bundle of a product the team already runs) | In `pt:journey/existing-product-ontology-build`: the Product Team's Catalog stewardship & change control, Catalog steward, on the two-way row "The approved inventory, for recording the bundle as Durion IP by notice; licence advice for the bundle, on the team's request" (Product Ontology 15; pt-080; widened by Q-129, second confirmation cycle). Open: for assets other than a product's ontology bundle, no rule obliges the notice and no row carries it (entry, open questions 2 and 5) | no | always |
| The asset's origin | Where the asset came from: the team and the material it was built from (for a bundle, the product's existing code, architecture decisions, stories and business-rule documents) | The team that gave notice. Open: what an origin holds (entry, open question 6) | Open: yes if it names a person who created the asset (entry, open question 6) | always |
| The IP clauses that decide ownership | The clauses of the contracts under which the asset was made or acquired | Contract support, Contract counsel (context map, section 1, "IP clauses") | no | when a contract decides who owns what |
| *Proposed.* The licence clearance record | The licence advice recorded for a third-party component in the asset | Intellectual property support (`bss:capability/licence-clearance-recording`) | no | when the origin includes a third-party component |
| *Proposed.* The licences of third-party reference material | Each source's licence, as recorded in the product's RAG manifest | The Product Team's Knowledge acquisition & practitioner research (`pt:catalog/policy/reference-material-rights-not-assumed`). Open: no row | no | when the origin includes third-party reference material |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The IP record entry | The asset, its origin, and which of the material in it is of third-party origin | Intellectual property support, which keeps Durion's one IP record for Product portfolio management (Legal 16) | Open (entry, open question 6) |
| *Proposed.* The entries for review | The entries recorded since the last review | IP recorder | Open (entry, open question 6) |
| The record kept for the IP owner | The recorded assets and their origin, for Product portfolio management (`bss:journey/ip-recording`, outcome) | Product portfolio management reads the one record where it is kept, on the row "Durion's one IP record, kept for Product portfolio management (no second register)" (Legal 16; second confirmation cycle, Q-107); no report message is sent | Open |

## Preconditions

1. Intellectual property support has learned of an asset that may be Durion IP (entry, "Starts when"; scenario "A new asset is recorded with its origin"). Open: by what route (entry, open question 2).
2. *Proposed.* The asset's origin is stated (graph description; scenario "A new asset is recorded with its origin").
3. Where the origin includes third-party material: its licence, or the licence clearance record, is available (`pt:catalog/policy/reference-material-rights-not-assumed`; scenario "Third-party material in an origin is not recorded as Durion's").
4. *Proposed.* Before an entry is relied on as reviewed: the IP recorder has reviewed it (graph mode; scenario "A new asset is recorded with its origin").
5. For a product's ontology bundle: the team has made its inventory of existing knowledge and gives notice after it (Product Ontology 15; scenario "A product's ontology bundle is recorded by notice after the inventory and updated when its origin changes").

## Guarantees

1. The asset and its origin are in Durion's IP record (scenarios "A new asset is recorded with its origin" and "A product's ontology bundle is recorded with the material it was built from").
2. *Proposed.* An entry stands when it is recorded and is reviewed afterwards by the IP recorder (scenario "A new asset is recorded with its origin").
3. A product's ontology bundle is recorded as proprietary by default, subject to rights, licensing and explicit publication decisions (scenario "A product's ontology bundle is recorded with the material it was built from"; guidelines rule 15).
4. Third-party material in an origin is shown as of third-party origin and never as Durion's intellectual property (scenario "Third-party material in an origin is not recorded as Durion's").
5. Recording assigns nothing and decides no ownership: no intellectual property moves, and ownership is held in Product portfolio management (scenario "Recording an asset assigns nothing and decides no ownership"; Management policy, points 1, 3 and 4).
6. Recording prepares and files no registration (scenario "Recording an asset files no registration").
7. *Proposed.* It gives no legal advice and promises nothing about whether an asset is protected or owned in law (graph mode reason; entry, "Rules it depends on"; no scenario).
8. The record is kept, in Intellectual property support, under the retention schedule and legal holds (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`; no scenario: no period is recorded).
9. Durion's IP record is one record, kept in Intellectual property support for Product portfolio management, which owns the IP and approves assignments; no second register is kept (Legal 16; scenario "Durion's IP record is one record, kept in Intellectual property support").
10. A product's ontology bundle's entry is updated when the team gives notice that its origin has changed (Product Ontology 15; scenario "A product's ontology bundle is recorded by notice after the inventory and updated when its origin changes").
11. Reuse of a registered model inside Durion is authorized by the team that governs it; Intellectual property support advises on the reuse and authorizes nothing (Product Ontology 15; scenario "Reuse inside Durion is authorized by the governing team, with Intellectual property support advising").

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The asset, or its origin, is not stated | `bss.not-ready.ip-asset-or-origin-not-stated` (*new*) | Nothing is recorded for it. *Proposed shape:* no scenario covers it | States the asset and where it came from, then asks again |
| *Proposed.* A notice of a new asset other than a product's ontology bundle is to come from another team and no agreed message carries it | `bss.undecided.ip-asset-notice-route` (*new*; narrowed: the bundle's notice travels the Catalog stewardship row, Q-129) | Open | Stops and raises the open question (entry, open questions 2 and 5) |
| Third-party material is to be recorded as Durion's intellectual property | `bss.declined.third-party-material-not-durion-ip` (*new*) | It is recorded as of third-party origin, not as Durion's (guarantee 4) | Records it as third-party; raises the rights question with the team that holds the material |
| Recording is asked to assign intellectual property | `mgmt.not-permitted.ip-assignment-outside-management-team` | No intellectual property is assigned (guarantee 5) | Takes the need to `bss:capability/ip-assignment-preparation` |
| Recording is asked to decide who owns an asset | `bss.not-permitted.ip-recording-decides-no-ownership` (*new*) | No ownership is decided here (guarantee 5) | Takes the question to Product portfolio management, where ownership is held |
| *Proposed.* The origin would name a person who created the asset | `bss.undecided.ip-asset-origin-names-a-person` (*new*) | Nothing that identifies a person is recorded on an assumption | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The IP recorder's review finds an entry wrong | `bss.undecided.ip-record-entry-found-wrong` (*new*) | Open | Stops and raises the open question (entry, open question 7) |
| *Proposed.* An entry is asked for that the record does not hold | `bss.not-found.ip-asset-not-in-record` (*new*) | Nothing is returned in its place. *Proposed shape* | Gives notice of the asset so it can be recorded |

## Rules enforced

- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 5 and the two `not-permitted` errors.
- `pt:catalog/policy/reference-material-rights-not-assumed`: precondition 3, guarantee 4 and `bss.declined.third-party-material-not-durion-ip`.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 8.
- Product ontology guidelines, rule 15 (Established, not a catalog entry): guarantee 3.
- No external constraint is enforced: the law on ownership and protection of intellectual property (US federal, Delaware and the states involved; Canada) is not in the RAG.

## Related capabilities

Only edges to capabilities of `pt:journey/existing-product-ontology-build`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/existing-knowledge-inventory` | precedes | `bss:capability/ip-recording` | A bundle is recorded by notice after the inventory (Product Ontology 15; precondition 5). This reversed the order the journey gave (stage 4 before stage 5); decided by pt-080 (9 December 2026): the `uses` edge moves to stage 6, "Marking of historical and superseded material", after the inventory at stage 5, adding no stage; the `uses` edge is at stage 6 (accepted entry, Used by) |

No edge is reported to `pt:capability/ontology-bundle-setup`, `pt:capability/responsibility-allocation` or `pt:capability/consensus-decision-making`: all are in stage 4 with this capability and no source gives their order. That the bundle must exist before it is recorded is the plain reading, but no source says so.

## Links

- Capability entry: [`../capabilities/ip-recording.md`](../capabilities/ip-recording.md)
- Specification: [`../specifications/ip-recording.feature`](../specifications/ip-recording.feature)
- Rules: [`../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`../../../product-team/knowledge-catalog/policies/reference-material-rights-not-assumed.md`](../../../product-team/knowledge-catalog/policies/reference-material-rights-not-assumed.md); [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md); [guidelines, guide 3](../../../../guidelines/product-ontology/03-knowledge-authority.md)
- Decisions: Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"
- Cross-domain contracts it relies on: none written. Two rows now carry what crosses (the Catalog stewardship & change control row for a bundle's notice, widened by Q-129; the one-IP-record row to Product portfolio management, Q-107), but no cross-domain contract realizes either yet; the row "IP clauses" is inside Legal.

## Open questions

1. *Closed by Legal 16 and conflict 11:* Product portfolio management owns the IP and approves registrations and assignments; the one record is kept here, in Intellectual property support, for it; there is no second register. The Management Team's capability and `mgmt.undecided.ip-record-holder` are to be brought into line (survey knock-on notes).
2. *Partly closed by Product Ontology 15 and Q-129 (second confirmation cycle, 10 December 2026):* a product's ontology bundle is recorded by notice after the inventory, and the notice travels the two-way row with Catalog stewardship & change control. For assets from other sources the route is still open (`bss.undecided.ip-asset-notice-route`, narrowed; entry, open questions 2 and 5).
3. *Closed by Product Ontology 15:* recording follows the inventory (precondition 5).
4. What an origin holds, and whether it may name a person (entry, open question 6).
5. What follows an entry the review finds wrong; how often entries are reviewed (entry, open question 7).
6. Who may read the record (entry, open question 8). *Closed (Q-107):* Product portfolio management reads the one record where it is kept, on the row "Durion's one IP record, kept for Product portfolio management"; there is no report message, and `bss.undecided.ip-record-report-to-owner` is retired with no replacement.
