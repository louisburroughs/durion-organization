---
id: pt:domain-model/review/product-retirement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Retiring a product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-retirement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-management-1`, `pt-product-development-1`, `pt-product-evolution-1`, `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-management-1` | How do 'members approve each plan' (graph mode reason of pt:capability/work-planning): by the team's consensus, each member for the work they would deliver, or through the Work coordinator as accountable role? | The outcome of the first two scenarios of the work-planning specification, the approver in the tool design, and whether pt:capability/consensus-decision-making is used in stage 2 of pt:journey/product-retirement. |
| `pt-management-1` | Is a retirement's planning done in Work planning (Project management) or in Product retirement execution, which already outputs a 'retirement plan' (its open question 2)? The journey lists both at stage 2. | Stage 2 of pt:journey/product-retirement (one capability or two) and the requires edge between them. |
| `pt-management-1` | Does Work planning cover work that is not a roadmap item (a retirement's steps, fixes, reliability and conforming work)? The graph description and domain map name roadmap items only. | The retirement scenarios of the specification and the capability's use in nine other journeys. |
| `pt-product-development-1` | In a retirement, who calls for each customer's environment to be closed: Customer off-boarding with an approved case for each customer (as for a single departure), or the Retirement coordinator for all customers at once? And does the Delivery engineer approve each closure or the set? The graph's mode reason says 'a role approves each closure'. | The retirement scenario of pt:catalog/specification/customer-environment-closure, precondition 1 of its contract and the requires edge to pt:capability/customer-off-boarding; possibly stage 4 of pt:journey/product-retirement. |
| `pt-product-evolution-1` | At a product's retirement the harvest of innovations is stage 8, after records are kept or disposed of (stage 6) and the product is switched off (stage 7). Should the harvest come before those stages, so that what it needs still exists? | The stages of pt:journey/product-retirement (the order of stage 8) and the precedes edge from Product retirement execution. |
| `pt-product-evolution-1` | Must the team agree by consensus what is shared with the Technical Team, or does the Innovation liaison's approval suffice (the same question as for a new product idea referral)? | The specification's outcome (who approves), the approver in the tool design, and possibly a Consensus decision-making capability at the stage. |
| `pt-product-evolution-1` | At a retirement, does the harvest cover only innovations already held in Local innovation, or also 'reusable knowledge' never recorded as an innovation (the stage's name), and if so which capability gathers it? | The capabilities of stage 8 (Innovation capture or another capability may be missing) and the specification's retirement scenario. |
| `tech-experimentation-innovation-1` | In a product's retirement, does the harvest (stage 8) carry only innovations, or also reusable knowledge that is not an innovation (the product's ontology, a semantic model the team built, lessons), and if so does that come through Product Team innovation intake, the Shared semantic model registry, or somewhere else? | The capabilities of stage 8 of pt:journey/product-retirement, and the specification's outcome for a harvest (today nothing but an innovation is received). |
| `tech-experimentation-innovation-1` | Must the harvest be received before records are disposed of (stage 6) and the product is switched off (stage 7), and with whom is the intake's conversation held once the retired product's team no longer exists (stage 9 gap)? | The order of the stages of pt:journey/product-retirement (harvest before stages 6 and 7), and whether intake has a scenario for an origin team that no longer exists. |
| `tech-experimentation-innovation-1` | Is the Technical Team to reply to the origin team with the findings of its investigation, and where does that sit? | A new stage or capability in tech:journey/innovation-intake-and-experiment (stage 6 gap), a context-map row back to Local innovation, and a guarantee in this contract. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-management-1` | pt:subdomain/product-succession-continuity | pt:subdomain/project-management | The retirement plan (steps of a decided retirement), for planning into the team's work |
| `pt-management-1` | pt:subdomain/project-management | pt:subdomain/product-succession-continuity | The planned retirement work, back to the Retirement coordinator |
| `pt-management-1` | pt:subdomain/project-management | open (Customer success & accounts, Sales & customer contracts, DevOps, Purchasing & outside services) | Planned retirement work that is not engineering work; the only row carrying planned work ends in Product engineering |
| `pt-product-development-1` | pt:subdomain/customer-success-accounts | pt:subdomain/devops | The closure call, and what the customer agreed on data return |
| `pt-product-development-1` | pt:subdomain/devops | pt:subdomain/customer-success-accounts | Confirmation of the closure (what was closed; which data was returned, kept or deleted) |
| `pt-product-development-1` | bss:subdomain/records-management-retention | pt:subdomain/devops | The data rules for off-boarding and any legal hold (the context-map row carries them to Customer success & accounts only) |
| `pt-product-development-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/devops | The tools that automate off-boarding, run in DevOps (the context-map row ends in Customer success & accounts) |
| `pt-product-development-1` | pt:subdomain/product-succession-continuity | pt:subdomain/devops | That a retirement is decided and every customer's environment is to be closed; and the confirmation of each closure back to the Retirement coordinator |
| `pt-product-development-1` | pt:subdomain/devops | external party: customers | The returned data (whether it goes to the customer directly or through Customer success & accounts is not recorded) |
| `pt-product-evolution-1` | tech:subdomain/technology-research-experiments (or tech:subdomain/packaging-dissemination) | pt:subdomain/local-innovation | Whether the Technical Team took a shared innovation in, the findings of its experiment and the report of adoption back to the originating team (pt:journey/local-innovation-sharing stage 7; Technical journey map gap). The only row on this link runs one way, out to the Technical Team. |
| `pt-product-evolution-1` | pt:subdomain/local-innovation | bss:subdomain/intellectual-property-support | A local innovation to be recorded as Durion IP before it is shared (pt:journey/local-innovation-sharing stage 4). No row in the Product Team context map carries it. |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | pt:subdomain/local-innovation | A reply to the origin team with the findings of the investigation (the row 'innovations discovered locally' runs into the Technical Team only; gap in tech:journey/innovation-intake-and-experiment stage 6) |
| `tech-experimentation-innovation-1` | pt:subdomain/local-innovation (or the Product Team subdomain that holds the retirement) | tech:subdomain/technology-research-experiments | That a product is being retired and a harvest is coming, and reusable knowledge of the product that is not an innovation (pt:journey/product-retirement stage 8) |
| `tech-experimentation-innovation-1` | bss:subdomain/intellectual-property-support | tech:subdomain/technology-research-experiments | Whether a shared innovation has been recorded as Durion intellectual property (gap in pt:journey/local-innovation-sharing stage 4) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-management-1` | Whether a notice period or other date set by law for telling customers a product is being retired constrains when retirement steps must be planned. No law is stated in the files. | US federal and the states where customers are (not listed); Canada federal and provincial | Regulator guidance or statute on service discontinuation notice; the customer contracts' own terms |
| `pt-product-development-1` | What law requires when a customer's data is returned or deleted at the end of a subscription or a product (deletion, including from backups; the form and time of return; evidence of deletion; data that must be kept). | US federal and the states involved (not listed); Canada federal and provincial | Statute text and regulator guidance on privacy, data disposal and records retention; the customer contracts; Business Support's retention schedule (not written) |
| `pt-product-evolution-1` | Who owns an invention or work an employee makes in the course of employment, and what must be recorded for the employer to hold it, as it bears on recording a local innovation as Durion IP before it is shared. | US (federal patent and copyright law; state law on employee inventions, states not listed); Canada (federal patent and copyright law) where it differs | statute or regulator guidance (US Patent and Trademark Office, US Copyright Office, Canadian Intellectual Property Office) |
| `pt-product-evolution-1` | Whether privacy law limits what a write-up shared inside the company may hold when it is drawn from customers' data. | US (federal and the states where customers are, not listed); Canada (federal private-sector privacy law) where it differs | regulator guidance; Business Support's privacy policies once written |
| `tech-experimentation-innovation-1` | Which rules bear on moving customer data or personal data from a product (including one being retired) into a Technical Team experiment or sandbox | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance and statutes on privacy and data use; Business Support's security and privacy policies (not yet stated in the repository) |
| `tech-experimentation-innovation-1` | What makes an innovation discovered by employees Durion's intellectual property, and when it must be recorded before it is shared or reused across teams | US (federal, Delaware and the states where members work, not listed); Canada | Statutes and official guidance on employee inventions, trade secrets and copyright in works made in employment |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-management-1` | Overlap, not yet a contradiction: pt:catalog/contract/product-retirement-execution (Product Evolution) outputs 'the retirement plan' and leaves open whether it plans the steps, while pt:journey/product-retirement stage 2 also uses Work planning (Management domain). Both files now describe planning the retirement; which one plans is for the steward. Files: ontologies/product-team/knowledge-catalog/contracts/product-retirement-execution.md and ontologies/product-team/knowledge-catalog/contracts/work-planning.md. Would change a journey's stages. |
| `pt-management-1` | Wording differs between teams on who approves a work plan: Business Support's graph says 'the team approves', the Technical contract says a person holding the Work coordinator role takes it up (consensus open), the Product Team graph says 'members approve each plan'. All three leave it open; no winner picked. Would change a specification's outcome in each team. |
| `pt-product-development-1` | The context maps carry the off-boarding data rules, process and tools to Customer success & accounts only (ontologies/product-team/domain-models/context-map.md, section 4; the Business Support and Technical context maps show the same), while the graph relates pt:capability/customer-environment-closure directly to bss:subdomain/records-management-retention, bss:subdomain/contract-support and tech:subdomain/automation-agent-tooling (ontologies/product-team/knowledge-graph/graph.yaml). Whether DevOps receives them directly or through Customer success & accounts is not resolved here; it changes no stage, owner or outcome, only which rows exist. |
| `pt-product-evolution-1` | Destination of a shared innovation: the Product Team graph edge from pt:capability/innovation-sharing relates_to tech:subdomain/generalization-validation ('destination of innovations to generalize'), while ontologies/product-team/domain-models/context-map.md and ontologies/technical/domain-models/context-map.md carry 'innovations discovered locally' to Technology research & experiments, where tech:capability/product-team-innovation-intake sits (owner Technology researcher). The journey maps name the Innovation generalizer at the hand-off stage. The cross-domain contract follows the context maps. It changes no journey stage and no capability owner; it would change the counterpart in the contract and tool design. Needs agreement from tech-experimentation-innovation. |
| `tech-experimentation-innovation-1` | No contradiction between teams' maps was met: the row 'innovations discovered locally' is worded the same in the Technical and Product Team context maps. One mismatch inside the generated views, not between teams' positions: the Product Team journey map's roles for the intake (Innovation generalizer) differ from the Technical graph's accountable role (Technology researcher); parked as a role question. |
| `tech-experimentation-innovation-1` | pt:capability/innovation-sharing was being written by pt-product-evolution in the same batch and was not available to read; this contract's precondition 1 and the 'requires' edge should be checked against that contract's guarantees when both exist. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-management-1` | What happens to work already planned from the roadmap, and to the roadmap itself, when a retirement is planned. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What a piece of planned work is, what a plan must hold and the length of a planning period. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | 'The team manages its own projects; there is no project manager role above it' is stated in the domain map but has no catalog policy entry; three Project management contracts now cite it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether anything flows back from Product engineering on the 'planned work' row (progress, buildability); needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The row 'roadmap items' (Product roadmap & improvement to Project management) has no cross-domain contract; its owner side is pt-product-evolution. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Who holds the Work coordinator role, and that no graph role stands for a team member as such. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | A retirement decision changed or withdrawn after planning (same point as Product retirement execution open question 7). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The tool design's realization is left not_decided; the sibling Project management designs carry a proposed 'buy' (team work planning application) from Component sourcing. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | No context-map row ends in DevOps for off-boarding (closure call, confirmation, data rules, tools); the Product Team's off-boarding policy already records the gap inside the team. Needs agreement from pt-customer-experience, bss-data-management-security and tech-ai-agent-engineering. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | How deletion reaches backups, and how deletion divides between Customer environment closure, Backup and restore operation and Records disposal (Business Support Team). Needs agreement from bss-data-management-security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What is returned, in what form and by when; what evidence of deletion is kept. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Whether a customer's own users' access is closed in DevOps or revoked through Identity & access management (Access revocation is on stage 4 of 'Closing a departing customer's environment'). | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | One approval of a closure or one for each irreversible step (return, closure of access, deletion). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | A cancellation withdrawn after a closure has begun; a customer that does not take its returned data. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether the off-boarding tools the Technical Team builds are a condition of a closure, and what the team does before they exist. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The term 'Customer environment' is proposed in this agent's notes for pt:journey/team-vendor-exit (batch b9/6) and used here; it is not repeated in this file's glossary_terms. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a local trial must come before sharing (Local innovation trials: 'before sharing or proposing it'; the Technical journey's trigger says 'trialled locally'). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether, and when, a local innovation must be recorded as Durion IP before it is shared (journey gap at pt:journey/local-innovation-sharing stage 4). Needs agreement from bss-legal and mgmt-strategy-governance. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a write-up must contain and whether it may hold customer information or name the discovering member; the personal-data flags are a proposal not reviewed by Data Management & Security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the Technical Team may decline a shared innovation and whether an outcome is owed to the team. Needs agreement from tech-experimentation-innovation. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Innovation liaison role, and where an innovation's record goes, once a product is retired (journey stage 9 gap on what happens to the team). | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | The existing code pt.not-found.innovation-not-found is reused; its meaning in errors.md says 'A referral was asked for' and should read as covering sharing too, with pt:catalog/contract/innovation-sharing added to its raised_by. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | The edge Innovation sharing triggers Product Team innovation intake is reported from this side; the Technical agent writing the intake in the same batch may report it as 'intake requires sharing'. Only one of the two should stand. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-evolution-1` | The graph gives Innovation sharing no contributing role; journey stages name the Technical Team's Innovation generalizer beside it, and the tool design lets the Technology researcher read what is shared without a graph edge. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether an innovation referred as a new product idea is also shared with the Technical Team, and in which order (already parked from the new product proposal journey). | ontologies/product-team/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Where Product Team innovation intake ends and Practical experimentation begins: the graph description gives intake 'investigating them through experiments', the candidate journey runs the experiment in Practical experimentation. The entry's 'Ends when' is a proposed boundary. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No cross-domain contract exists for the row 'Local innovation to Technology research & experiments, innovations discovered locally'. Local innovation owns what is exposed, so it was not written in this run; the tool design therefore has no event and names the shared innovation as an input fact. | ontologies/product-team/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether an innovation must have been trialled locally before it is received (the Technical journey's trigger says 'discovered and trialled'), and whether a retiring team's harvest is exempt. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether the Business Support Team or the Management Team shares innovations by this route, and whether post-incident findings do (tech:journey/agent-incident-learning and tech:journey/incident-practice-learning use the intake as 'the nearest route' and record a gap). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Role question: the Product Team journey map names the Innovation generalizer for the Technical Team's side of stage 8 of pt:journey/product-retirement and stage 5 of pt:journey/local-innovation-sharing; the graph makes the Technology researcher accountable for the intake and the Innovation generalizer contributing. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether intake waits for, or looks for, the recording of a local innovation as Durion intellectual property (when that recording is needed is itself undecided in pt:journey/local-innovation-sharing stage 4). | ontologies/product-team/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether an origin team may withdraw what it shared and what then happens to the record or an experiment in hand. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | The innovation lifecycle (discover, share, experiment, generalize, validate, package, disseminate) is 'proposed' in the operating model and listed in the Technical context map's next steps; no catalog entry or state model for an innovation exists. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which data may enter a sandbox, and whether joint experiments with a Product Team run in the Technical Team's sandboxes on the same terms as its own work (already listed as not settled in the sandbox policy). | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What a record of a received innovation holds, where it is kept and for how long (the retention schedule reaches it; periods not stated). | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No scenario or edge was written for the order of stage 8 against stages 6, 7 and 9 of pt:journey/product-retirement: nothing recorded says the harvest depends on records disposal or switch-off, or that the completion report depends on the harvest. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
