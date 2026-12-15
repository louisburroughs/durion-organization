# Approval round 3: capabilities (ledger)

Method: [`BRIEF.md`](BRIEF.md) (The Board, 15 December 2026: node only, not mode or owner; same review for map and proposal capabilities; as round 2, one PR; the six slots with Management).

## Step 1a: owners' review

Each domain agent reviewed its own capabilities (`findings/<agent>.md`). 711 reviewed (705 candidates and 6 slots), **54 flagged**, none proposed for removal, merge or a new subdomain: every proposal is a new name or description, or (one) a new note on a `relates_to` edge.

| Team | Reviewed | Flagged | Contradicts a recorded decision (kind 3) | Wording (kind 5, or 1/4 settled by rewording) |
| --- | ---: | ---: | ---: | ---: |
| Management (6 agents, slots included) | 222 | 11 | 7 | 4 |
| Business Support (9) | 147 | 13 | 7 | 6 |
| Technical (7) | 160 | 13 | 3 | 10 |
| Durion Product Team (7) | 182 | 17 | 9 | 8 |
| **Total** | **711** | **54** | **26** | **28** |

Points that cross teams (each team is asked about them in step 1b):

- `mgmt:capability/organization-ontology-stewardship`: the new description says the Durion Product Team produces the ontology and Governance agrees what becomes authoritative (7 December 2026); the Durion Product Team agrees too. Governance's scope text in the Management domain map still names the repository and its tooling.
- `pt:capability/contract-signature-routing` (Go-to-Market) and `bss:capability/signature-routing`, `bss:capability/delegated-contract-signing` (Legal): all now follow K-17, C-01 and C-02 (the signature limit covers purchases only).
- `pt:capability/post-incident-review` is renamed "Product post-incident review" to tell it from Business Support's security one.
- Profit: `pt:capability/profit-share-allocation` and `bss:capability/profit-participation-calculation` now use Financial Advisory's definition (C-04).
- Escalation: Business Support, Technical and Management Team Management and Coaching & Advice descriptions follow E-0 to E-3, K-03, P-10, P-28, L-29 and L-29a.

## Step 1b: team consent

Every team consented; no objection was left.

- **Management** (6): consent, the six slots included.
- **Business Support** (9): consent. Legal widened its own *Delegated contract signing* on Go-to-Market's point: a final contract within delegated authority is a purchase within the signature limit or a customer contract on the standard terms (C-01, K-17); C-02 covers partner and other contracts with no purchase (such as NDAs), not customer contracts. Go-to-Market consented.
- **Technical** (7): consent.
- **Durion Product Team** (7 and the 4 support agents): consent. Product Ontology then removed technology names from *MCP catalog generation* and *Permissions catalog maintenance* (research librarian, consistency reviewer).

Carried with the consent: a `relates_to` edge from *Contract signature routing* to Business Support's *Contract support* (Go-to-Market's finding); the Sales & customer contracts and Contract support rows in both teams' context maps now name the standard-terms check (cartographer); Governance's scope text in the Management domain map now says Governance agrees which parts of the organization ontology, produced by the Durion Product Team, become authoritative, and the older scope-decision row is annotated (Strategy & Governance).

Coverage: several members read the other teams' long finding rows only in summary; each finding was read in full by its owner and its own team.

## Step 2: the Management agents, for Governance

All six agree. Four read the ledger and their own findings rather than the whole graph diff.

## The Board (15 December 2026)

- **Confirmed:** all 711 are `accepted`, with the 54 corrections.
- **MCP names kept:** *MCP catalog generation* and *Contracts & MCP tool catalog* keep "MCP".

## Points left open

- Human Resources: the journey *Year-end payroll reporting* still carries a stage gap that the round settles (payroll returns are filed in Payroll & benefits); for the roles and journeys round.
- Four context-map rows hold placeholder text and are not drawn (Business Support 419, Technical 337, Product Team 302 and 372).
- A shape so an accepted node never sits `part_of` a non-accepted one is not written.

**Next round:** roles and journeys.
