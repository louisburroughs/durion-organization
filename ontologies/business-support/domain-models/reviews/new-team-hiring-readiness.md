---
id: bss:domain-model/review/new-team-hiring-readiness
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Equipping a new or rebuilding team to hire

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/new-team-hiring-readiness` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`, `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | When does the choice of members pass from Product portfolio management to the team? For a venture the graph says the team takes over 'once the first members are formed' but the venture is followed 'until the team runs itself'; for rebuilding it is 'until the team can select and hire for itself again'; and in this journey the new or rebuilding team is trained and 'makes its own hiring decisions' (stage 5) while Management may still be choosing members. Neither 'first members', 'runs itself' nor 'can hire for itself again' has a test. | Stage 5 of bss:journey/new-team-hiring-readiness (whether the team or Product portfolio management selects during the journey), and the outcome of the scenarios 'The first members are formed, and the team then selects and hires for itself' and 'Once the team hires for itself again, no further member is chosen for it'. |
| `mgmt-strategy-governance-1` | Forming first members and rebuilding mean choosing named people in Product portfolio management, but the Management context map (section 2) says the portfolio asks Human Resources for capacity, never for named people, and no personal data flows back. Is a person chosen handed from Product portfolio management to Talent acquisition for intake (a new context-map row), or does Product portfolio management state capacity only while the people are selected elsewhere? | The specification outcome 'a first member who is not yet an employee is taken on in Talent acquisition' in both capabilities, the stage 'Intake of the people chosen' in mgmt:journey/product-team-rebuild, and possibly where the choice of person sits. |
| `mgmt-strategy-governance-1` | Do the remaining members of a team being rebuilt (or the first members already formed) take part in, or have to consent to, the choice of further members? | Whether a consensus step is added to the rebuilding stages and the outcome of the rebuilding specification (a scenario for an objection). |
| `mgmt-strategy-governance-1` | What tells Business Support that a team is being established or rebuilt: a message from Product portfolio management (a new context-map row), or the new or rebuilding team's own request as a customer of Business Support? | Stage 1 of bss:journey/new-team-hiring-readiness: if the team asks for itself, the stage uses no Management capability. |
| `pt-management-1` | While Product portfolio management forms or rebuilds a team, does the team make its own hiring and transfer selections (as bss:journey/new-team-hiring-readiness stage 5 has it), or are all members chosen in Product portfolio management until membership returns (as mgmt:capability/product-team-rebuilding has it)? And who decides before a new team has enough members to reach consensus? | The stages of bss:journey/new-team-hiring-readiness (whether stage 5 belongs in it, or after the return of membership) and the outcome of both specifications (whether team-rebuild-cooperation blocks the team's own selection meanwhile). |
| `pt-management-1` | At what point, and on what showing, do membership decisions pass back to the team after a formation or a rebuild, and who says so: Product portfolio management, or the team? | The outcome of the team-rebuild-cooperation specification (no scenario states the return today) and stage 4 of pt:journey/team-rebuild and stage 6 of mgmt:journey/product-team-rebuild. |
| `pt-management-1` | Do the remaining members of a team being rebuilt have a say in who is chosen (consulted, agreeing by consensus, or able to object)? | The outcome of the team-rebuild-cooperation specification, and possibly a stage using pt:capability/consensus-decision-making in pt:journey/team-rebuild. |
| `pt-management-1` | How does a team select a member from the Technical Team (Product Team domain map, open question 3): is a stated need, a vacancy for a published role or the team's own budget check a condition, as for a hire, and must the member selected agree? | The stages of pt:journey/technical-team-member-selection (budget check and vacancy stages added or not) and the outcome of the technical-team-member-selection specification. |
| `pt-management-1` | Does a failed consensus on a selection from the Technical Team follow the route decided on 5 December 2026 for hiring decisions (Business Support's consensus facilitation, then escalation, the outcome only returning the matter to the team)? | The outcome of the technical-team-member-selection specification (two scenarios would be added, as in member-selection-and-hiring). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/product-portfolio-management | mgmt:subdomain/talent-acquisition | A named person chosen as a first member or for a team being rebuilt, to be taken on (the only row carries 'Team capacity needs', and section 2 says the portfolio never asks for named people) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/product-portfolio-management | pt:subdomain/membership-hiring | The members chosen for a new or rebuilding team, the fact that first members are formed, and the return of selection and hiring to the team |
| `mgmt-strategy-governance-1` | tech:subdomain/advancement-transfer-pathways | mgmt:subdomain/product-portfolio-management | Members available for transfer (the Technical context map sends 'members available for selection' to Product Teams and Business Support only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/product-portfolio-management | bss:domain/people-enablement | Notice that a Product Team is being established or rebuilt (journey gap at stage 1; the subdomain in People Enablement is not named) |
| `mgmt-strategy-governance-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | What remains of a team that has lost most of its people (remaining coverage and product knowledge) |
| `pt-management-1` | mgmt:subdomain/product-portfolio-management | pt:subdomain/membership-hiring | Notice that the team's first members are being formed or the team is being rebuilt; the people chosen; the return of membership decisions to the team |
| `pt-management-1` | pt:subdomain/membership-hiring | mgmt:subdomain/product-portfolio-management | The team's account for a rebuild: its remaining membership, uncovered responsibilities and the product's continuity needs |
| `pt-management-1` | pt:subdomain/membership-hiring | tech:subdomain/advancement-transfer-pathways | The team's selection of a member made available (the row 'members available for selection' runs into the Product Team only) |
| `pt-management-1` | pt:subdomain/membership-hiring | open (Business Support Team, People Enablement) | Notice that a team is being established or rebuilt, so that hiring training and screening support can be offered (gap on stage 1 of bss:journey/new-team-hiring-readiness) |
| `pt-management-1` | pt:subdomain/membership-hiring | open (Management Team, Human Resources) | The agreed move of a Technical Team member into the Product Team (mgmt:journey/employee-transfer-between-teams stage 1 records that no Human Resources capability receives a transfer explicitly) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | What selection and record-keeping rules apply when the Management Team, not the team, chooses people for a Product Team (people considered and not chosen; transfers between teams of existing employees). | US federal and the states where the people work (not listed); Canada federal and provincial | Regulator guidance on employee selection and applicant records (the Business Support research note covers a team's own hiring at federal level only) |
| `mgmt-strategy-governance-1` | Whether moving an existing employee into a new or rebuilt team (a transfer) changes the employment agreement or triggers notice or consent requirements. | US federal and the states involved (not listed); Canada, where employment standards are mainly provincial | Regulator or statute source on changes to terms of employment |
| `mgmt-strategy-governance-1` | Only if a venture were ever stood up as a legal entity of its own (nothing records this): formation and authority-to-act requirements. | Delaware, US; Canada if an entity were formed there | State corporate statute or Division of Corporations guidance |
| `pt-management-1` | What a selecting team may be told, keep and for how long about an employee made available for internal transfer, including development needs the Technical Team treats as confidential. | US federal first, then the states where the people work (not listed); Canada federal and provincial as the secondary case | Regulator guidance on employee personal information and personnel records (for example EEOC; the Canadian federal privacy regulator, which is not on the allow-list) |
| `pt-management-1` | Whether anti-discrimination law binds the choice among employees available for internal transfer in the same way as among outside candidates, and what record of the choice must be kept. | US federal first (states not listed); Canada differs by province | Regulator guidance (EEOC); the existing note bss:rag/research-note-selection-and-applicant-records covers applicants, not internal transfers |
| `pt-management-1` | What AI may do in summarizing or comparing employees for a transfer selection (the graph's mode is AI-assisted). | US federal and the states involved (not listed); Canada | Regulator guidance on automated tools in employment decisions |
| `pt-management-1` | What Product portfolio management may hold about named remaining members when a team gives its account for a rebuild. | US federal and the states involved (not listed); Canada | Regulator guidance on employee personal information |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | ontologies/management/domain-models/context-map.md (section 2: the portfolio asks for capacity, never for named people; no personal data flows back) against ontologies/management/domain-models/domain-map.md (forming first members and rebuilding sit in Product portfolio management) and the Management graph edges (Talent acquisition: 'intake of the people selected'). Changes a specification's outcome; put to the steward. |
| `mgmt-strategy-governance-1` | ontologies/technical/domain-models/context-map.md sends 'members available for selection' to Product Teams and Business Support only, and tech:capability/transfer-candidate-availability says the receiving team decides the transfer; the Management graph names Advancement & transfer pathways as a source of members for Product portfolio management to choose from. Agents: mgmt-strategy-governance and tech-talent-development. Changes a capability's inputs, not its owner; park in the Technical domain map unless the steward's answer on named people changes it. |
| `mgmt-strategy-governance-1` | pt:catalog/policy/team-selects-its-own-members states that a Product Team selects and hires its own members with no exception; the Management decision gives forming first members and rebuilding to Product portfolio management. Agents: mgmt-strategy-governance and pt-management. Changes a specification's outcome only through the hand-back question put to the steward. |
| `mgmt-strategy-governance-1` | pt:journey/team-rebuild stage 1 uses Product Team rebuilding (Management) for forming a new team's first members as well, while bss:journey/new-team-hiring-readiness and mgmt:journey/new-venture-to-running-team use Venture establishment for that. Changes none of the three; park in the Product Team domain map. |
| `mgmt-strategy-governance-1` | bss:journey/new-team-hiring-readiness has the rebuilding team making its own hiring decisions at stage 5 while mgmt:journey/product-team-rebuild returns hiring to the team only at its last stage. Changes a journey's stages; put to the steward (first question). |
| `pt-management-1` | Who chooses members while a team is being formed or rebuilt: mgmt:capability/product-team-rebuilding (Management graph and journey map) has Product portfolio management choosing members 'until the team can select and hire for itself again', and the Product Team's member-selection-and-hiring entry excludes a new or rebuilding team; bss:journey/new-team-hiring-readiness (Business Support graph and journey map) has the new or rebuilding team make 'its own hiring decisions' at stage 5 with pt:capability/member-selection-and-hiring and pt:capability/technical-team-member-selection. Files: ontologies/management/domain-models/journey-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md. Its answer would change a journey's stages and a specification's outcome, so it is also under for_steward. |
| `pt-management-1` | The Technical Team journey map notes that no Business Support capability for selecting a Technical Team member exists though the Technical Team domain map lets Business Support select one; this does not touch the Product Team's capability. Changes none of a journey's stages, a capability's owner or a specification's outcome here; park in ontologies/business-support/domain-models/domain-map.md. |

## Found while applying the notes

- edge clash (pt-management-1): mgmt:capability/product-team-rebuilding triggers pt:capability/team-rebuild-cooperation, but the graph holds parallel_with for the same pair; not added
- edge clash (pt-management-1): mgmt:capability/venture-establishment triggers pt:capability/team-rebuild-cooperation, but the graph holds parallel_with for the same pair; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | What 'lost most of its people' means (number, share, period), and whether a decision to rebuild is taken as such; the Business Support journey says the Management Team 'authorizes' a rebuilding, and no capability or decision records an authorization. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What a venture's mandate holds and who it is given to. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether the hire approval, the offer and the checks apply to a person chosen as a first member or in a rebuild, and to a transfer (already open question 8, fifth item). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which capability states the team capacity needs of an existing product (investment case, a separate capacity request, or new venture authorization); the new cross-domain contract covers only a venture being established. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether members of the proposing team may join a new venture (Product Team journey gap). | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which Product Team subdomain receives an established venture when the new team has no subdomain running yet. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The statement 'the portfolio asks for capacity, never for named people' is in the context map only; it has no policy entry because the brief allows a new rule only from a domain map, a decision or the operating model. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The new policy reads the decision on first members and rebuilding as an exception to 'hiring decisions stay with the teams'; no source says so in one sentence, and the Product Team policy states no exception. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who chooses when the Portfolio steward is unavailable or has a personal stake in a person considered (role question; Governance's conflict-of-interest rule is not recorded). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether new TMLUs for the rebuilt team are a condition of ending the rebuilding. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The tool designs record a choice of person in Product portfolio management; where that personal data is held (Human Resources keeps personal data inside its domain) needs review by Data Management & Security. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | The rule that Product portfolio management forms the first members of a new Product Team and rebuilds one is in two domain maps' Decisions from review and in no catalog; it is the Management Team's to write as a policy. The team-rebuild-cooperation contract cites the decision directly. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | A new policy was written, pt:catalog/policy/team-selects-members-from-the-technical-team. Its point 2 (a member moves only when a team selects them) states the Technical Team's decision from the Product Team's side; the Technical Team has no catalog entry for it. Its point 3 (the selection is by consensus) is inferred, as in team-selects-its-own-members; to confirm. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Both contracts list rules under 'Rules enforced' that are Rule nodes in a graph (pt:policy/team-selects-its-own-members, pt:invariant/consensus-not-voting, pt:policy/team-keeps-its-own-tmlu-records, mgmt:invariant/only-management-ends-employment). validate_catalog.py will fail until governed_by edges from pt:capability/team-rebuild-cooperation and pt:capability/technical-team-member-selection to those nodes are added; and the new policy needs a Rule node with a governed_by edge from pt:capability/technical-team-member-selection. The graph is not this agent's to edit. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What 'lost most of its people' means is not defined, so nothing says when a rebuild applies instead of the team's own hiring. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Whether a transfer changes the member's role and pay, and how the Management Team records the change of team (gaps already in the Technical Team and Management journey maps). | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What a person chosen in a formation or rebuild passes through (New-hire intake, published conditions, checks), and what happens when the person does not join. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Role questions: who holds the Membership coordinator and Team governance liaison roles, especially in a team with no or few members. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | No cross-domain contract exists for the context-map row 'members available for selection' (Advancement & transfer pathways to Membership & hiring); the Technical Team owns what is exposed, so it is tech-talent-development's to write. Needs agreement from tech-talent-development. | ontologies/technical/domain-models/domain-map.md |
| `pt-management-1` | The capability entries, the specification and contract use 'Member exchange' and 'Membership need identification' as candidate capabilities with no entry or only a binding entry; the membership need as an input of a transfer selection is left open. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | tech:journey/candidate-request-from-receiving-team uses Technical Team member selection at stage 1 ('Receipt of the team's need'): asking the Technical Team for people is not in this capability's graph description and no operation was written for it. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
