---
id: mgmt:domain-model/review/corporate-strategy-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting and renewing the corporate strategy

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-strategy-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-marketing-analytics-enablement-1`, `mgmt-finance-investor-relations-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Does Market and competitor research methods serve the Management Team's corporate market intelligence? Its graph description says 'for their own product' and relates it to Product Team subdomains only, and no context-map row carries marketing methods to Strategy; the Management journey map uses it at stage 1 of the strategy cycle. | Stage 1 of mgmt:journey/corporate-strategy-cycle (the capability stays or leaves), and the specification of bss:capability/market-and-competitor-research-methods (a scenario for the Management Team's use, not written now). |
| `bss-marketing-analytics-enablement-1` | Are the goal and measure-setting method and the market and competitor research methods published by their own capabilities, or drafted there and published through the Analytics method library and the Marketing method library? The lifecycle journeys name the method capabilities at drafting and only the libraries at publication. | The specifications' outcomes (who approves and publishes each method, and whether approval in the method capability is enough for a team to pick it up) and a requires edge from each method capability to its library. |
| `bss-marketing-analytics-enablement-1` | Which Management subdomain uses Business Support's analytics methods (Management domain map, open question 3)? Strategy is assumed. | The receiving side of the cross-domain contract business-analytics-methods-training-to-strategy-analytics-methods-training, and the gap on stage 1 of mgmt:journey/corporate-strategy-cycle. |
| `mgmt-finance-investor-relations-1` | Does investor feedback reach Strategy attributed to the investor who gave it, or as themes only? | The specification outcome of investor feedback handling and of Strategy's investor feedback intake, and whether personal data crosses the Existing investor relations to Strategy link |
| `mgmt-finance-investor-relations-1` | May Strategy hear investors directly (investor feedback intake takes 'expectations and feedback'), or only through Existing investor relations? | Stage 2 of mgmt:journey/corporate-strategy-cycle (whether intake requires handling) and possibly whether the two are one capability |
| `mgmt-strategy-governance-1` | Does Durion keep a corporate vision and mission apart from its themes and goals? No domain map, decision or operating-model passage names them; only the candidate capability and stage 4 of the strategy journey do. | The journey's stages (stage 4) and whether mgmt:capability/vision-and-mission-stewardship exists or folds into Strategic theme setting. |
| `mgmt-strategy-governance-1` | Who decides the vision and mission and the corporate performance measures: the Management Team by consensus, the CEO (the graph's accountable role, a candidate), or the board; and does the board approve or only oversee them? (Same question as for the themes and goals, still open.) | The specifications' outcomes (the 'draft is not ...' and 'chosen by a person' scenarios), the owner of both capabilities, and stage 6 of the journey. |
| `mgmt-strategy-governance-1` | Can an investor's expectation bind the strategy (through an investor agreement, a board seat or a vote), or does investor feedback only ever inform it? | The specification's outcome for Investor feedback intake (second scenario, guarantee 2). |
| `mgmt-strategy-governance-1` | When a key account's relationship is held by a Product Team, does strategic account input reach Strategy from the key account directly (as the context map draws it) or through the Product Team? | The specification's outcome for Market intelligence gathering (third scenario) and stage 1 of the journey (a Product Team capability would join it). |
| `mgmt-strategy-governance-1` | Are the corporate performance measures set before or after the strategy goes to the board? The journey sets them at stage 7, after the submission at stage 6, while Board reporting takes the measures as an input. | The order of the journey's stages 6 and 7. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/marketing-methods-training | mgmt:subdomain/strategy | Market and competitor research methods used for market intelligence in mgmt:journey/corporate-strategy-cycle stage 1; the only row for marketing methods to the Management Team goes to Brand & corporate communications |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/business-analytics-methods-training | A method need taken in through Service request intake (bss:journey/analytics-method-lifecycle stage 1; bss:journey/management-team-method-support stage 1) |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/marketing-methods-training | A method need taken in through Service request intake (bss:journey/marketing-method-lifecycle stage 1) |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/business-analytics-methods-training | bss:subdomain/service-catalog-service-levels | A published method to be listed in the service catalog (bss:journey/analytics-method-lifecycle stage 4, Service catalog publication) |
| `bss-marketing-analytics-enablement-1` | mgmt:subdomain/strategy | bss:subdomain/business-analytics-methods-training | The Management Team's method need; the row 'analytics methods, training' is one-way, out to the team |
| `bss-marketing-analytics-enablement-1` | bss:domain/data-management-security | bss:subdomain/business-analytics-methods-training | A changed data-governance, classification or privacy requirement that touches an analytics method; only the domain-coupling row (open host service, published language) carries it, no subdomain row |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/product-portfolio-management | Investor feedback about one product (the context map carries portfolio progress the other way only) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/strategy | mgmt:subdomain/existing-investor-relations | What became of investor feedback, for any reply to investors (the row runs one way) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/strategy | Financial actuals for the corporate performance measures (graph edge only; another domain of the Management Team). |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | mgmt:subdomain/existing-investor-relations | What is proposed to be said to investors in reply to their feedback, and the fact that their feedback has reached Strategy. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | mgmt:subdomain/existing-investor-relations | Corporate performance measures used in assembling portfolio progress for the investor report (mgmt:journey/investor-reporting-cycle, stage 2). |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | open | Market intelligence used by a Product Team in studying its market (pt:journey/product-positioning, stage 1); the receiving Product Team subdomain is not recorded. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | mgmt:subdomain/capital-planning | The vision and mission, published to Capital planning (journey outcome); the row carries strategic priorities only. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | open | The vision and mission, published to every team (journey outcome); the only Strategy row to a team carries strategic themes to Product Teams. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | bss:subdomain/business-analytics-methods-training | Corporate performance measures and market intelligence as used in Business Support's journeys (bss:journey/analytics-method-lifecycle stage 5; bss:journey/management-team-method-support stage 4); the row runs into the Management Team only. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Legal limits on researching competitors and on gathering competitive information (for example trade-secret and unfair-competition rules), which a research method would have to respect | United States federal and the states involved (not listed); then Canada federal and provincial | Statute or regulator guidance (ftc.gov for the United States federal level); legal review by Business Support's Legal domain |
| `bss-marketing-analytics-enablement-1` | Rules on using market and customer data, personal data included, in market research and analytics methods | United States federal and the states involved (not listed); then Canada federal and provincial; the EU and the UK if Durion goes beyond | Regulator guidance (ftc.gov; Canadian privacy regulator), cross-checked with Business Support's published privacy requirements |
| `bss-marketing-analytics-enablement-1` | The published practice the analytics, goal-setting and market-research methods are drafted from (the graph says 'from published practice'; the RAG holds none) | not legal; any | Professional or standards-body publications (for example ama.org, census.gov and bls.gov for market data methods), added to the Business Support RAG with licence checked |
| `mgmt-finance-investor-relations-1` | Whether and how the law restricts what a company may tell some investors and not others in a feedback exchange (selective disclosure, material non-public information), for a privately held Delaware corporation | US federal securities law; Delaware; the states involved (not listed); then Canada | SEC and investor.gov material; for Canada, the securities regulators' material (not on the allow-list: candidate) |
| `mgmt-finance-investor-relations-1` | Privacy rules for records of feedback that can be traced to an individual investor | US federal and the states involved (not listed); then Canada | Regulator guidance; Business Support's Data Management & Security policy (not in a catalog) |
| `mgmt-strategy-governance-1` | Which rules bind what a company may say to some investors and not others, and whether they reach a private company's replies to investor feedback. | US federal securities law and the states involved (not listed); Canada, provincial securities law | Securities regulator guidance (US Securities and Exchange Commission; Canadian Securities Administrators); the disclosure-policy entry already notes that no law is in the RAG |
| `mgmt-strategy-governance-1` | Whether Durion's corporate documents or investor agreements give investors rights over strategy (information rights, consent rights, board seats), which would make an expectation binding and not only informing. | US, Delaware | Durion's certificate of incorporation, bylaws and investor agreements (not yet in the RAG); Delaware General Corporation Law |
| `mgmt-strategy-governance-1` | Whether the board must approve the vision, mission, strategy or performance measures, or only oversees them. | US, Delaware | Durion's bylaws and board resolutions; Delaware General Corporation Law; G20/OECD Principles of Corporate Governance as non-binding guidance |
| `mgmt-strategy-governance-1` | Competition-law limits on gathering market intelligence through trade associations and from competitors' customers (information exchange). | US federal (antitrust); Canada federal (Competition Act) | Regulator guidance (US Federal Trade Commission and Department of Justice; Competition Bureau Canada) |
| `mgmt-strategy-governance-1` | Licence and copyright terms for keeping, summarizing with AI and passing on analyst and association material. | US federal (copyright) and contract law of the state governing each licence; Canada federal | The licences themselves; US Copyright Office and Canadian Intellectual Property Office guidance |
| `mgmt-strategy-governance-1` | Privacy rules for recording what a named person at a customer or an investor said. | US states involved (not listed); Canada federal and provincial | Business Support's privacy requirements (Privacy & data protection) and the regulators they cite |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-marketing-analytics-enablement-1` | ontologies/business-support/knowledge-graph/graph.yaml describes bss:capability/market-and-competitor-research-methods as methods 'for their own product' and relates it to Product Team subdomains only, while ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-strategy-cycle, stage 1) uses it for corporate market intelligence in Strategy, and ontologies/management/domain-models/context-map.md routes 'Marketing methods and training' to Brand & corporate communications, not Strategy. Would change: a journey's stages (stage 1). Needs agreement from mgmt-strategy-governance. |
| `bss-marketing-analytics-enablement-1` | ontologies/management/knowledge-graph/graph.yaml names Business analytics methods & training as 'source of analytics methods and common metric definitions' for mgmt:capability/corporate-performance-measurement, while both context maps' rows carry 'analytics methods, training' only. Would change: none of stages, owner or outcome now; park in ontologies/business-support/domain-models/domain-map.md. |
| `mgmt-finance-investor-relations-1` | Inside the Management Team, between two domain agents' capabilities: investor-feedback-handling (Existing investor relations) 'gathers and passes on' feedback, and investor-feedback-intake (Strategy) 'takes investor expectations and feedback into the strategy without letting them bypass the disclosure policy'. The context map connects investors only to Existing investor relations and gives the disclosure policy to Existing investor relations; the Strategy capability reads as if it also faces investors and guards the disclosure policy. Files: ontologies/management/knowledge-graph/graph.yaml and ontologies/management/domain-models/context-map.md. Would change a journey's stage (stage 2) and possibly a capability's owner; put to the steward above. |
| `mgmt-strategy-governance-1` | pt:journey/product-positioning (Product Team graph) uses mgmt:capability/market-intelligence-gathering at stage 1, but neither the Management nor the Product Team context map has a row carrying market intelligence from Strategy to a Product Team, and Product Teams do their own market and competitor analysis (pt-go-to-market). Changes no stage of this journey; park in the Product Team domain map. |
| `mgmt-strategy-governance-1` | mgmt:journey/investor-reporting-cycle (stage 2) assembles portfolio progress from Corporate performance measurement in Strategy, while the Management context map carries 'Portfolio progress' from Product portfolio management to Existing investor relations. Changes no stage of this journey; park in the Management domain map (needs agreement from mgmt-finance-investor-relations). |
| `mgmt-strategy-governance-1` | The Management journey map's outcome publishes the strategy 'to every team', while the context maps carry strategic themes to Product Teams only (already noted in the Strategic theme setting contract). Changes no stage; park in the Management domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | No capability covers versioning, deprecation notice or retirement of a method, and who decides to retire one is a role question not agreed. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether an analytics method must pass the data-governance and privacy check before publication, or only may. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Where help with applying a method stops and doing the team's marketing or analysis begins; no operation was designed for that help. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether a team's product-specific or competitively sensitive practice may be taken into the shared library. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether the Technical Team, or Business Support's own domains, use the marketing and analytics methods: the context map has no row for either. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether a measure a team chooses must use a common metric definition from the reporting standards; the Management graph names 'common metric definitions' as coming from this subdomain for corporate performance measurement, and the context-map rows name methods and training only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The rows 'analytics methods, training' and 'marketing methods, training' to Product Teams, and 'marketing methods, training' to Brand & corporate communications, have no cross-domain contract; none was written because none carries this journey's hand-over. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The training half of the row to Strategy is not promised: Analytics training delivery has no entry or contract yet. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | A new draft policy was written from the scope decision (marketing-and-analytics-methods-and-training-only); whether one Business Support-wide 'advisory, not a gate' rule should replace the per-domain rules is the same question open on the other advisory policies. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The roles of the Management Team that use the methods (CEO, Portfolio steward) are taken from the journey's stage roles; no role is agreed. | ontologies/management/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The validators could not be run in this run (no shell); the files were written to the templates and the finished examples and should be checked by the apply step. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Where investor feedback that is not about strategy goes (a complaint, a product point, an information request). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether an investor is told what became of the feedback, and through which capability. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How and how often feedback is gathered, and from which investors. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The event mgmt:event/investor-feedback-handling/investor-feedback has no mirrored consumer on Strategy's side yet; Strategy's agent wrote investor feedback intake in the same run. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which Management subdomain uses Business Support's analytics methods and common metric definitions (already open question 3); two of these capabilities depend on it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which market sources, how often, what counts as a material change, and who reviews what AI collects. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Where Market intelligence gathering ends and Industry and analyst relations and Company benchmarking begin. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Where Investor feedback handling (Existing investor relations) ends and Investor feedback intake (Strategy) begins, and whether feedback crosses with the investor's identity; needs agreement from mgmt-finance-investor-relations. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What 'without letting them bypass the disclosure policy' covers beyond what the maps support. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which measures, targets and monitoring frequency; whether a period that is not closed may be used; what is shown when a source is missing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether the vision and mission, the themes and the measures bind or are published to the Business Support, Technical and Product Teams; no row carries them. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | How the corporate mission relates to the 'team mission and objectives' of a TMLU. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | mgmt.not-found.themes-and-goals-not-set and mgmt.not-found.disclosure-policy-not-in-force are reused; their raised_by lists should gain mgmt:catalog/contract/corporate-performance-measurement and mgmt:catalog/contract/investor-feedback-intake. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | For an AI-autonomous capability the validator makes every command unattended; recording a key account's input, which a person gathers, fits the secondary mode (AI-assisted). Likewise approve-measure carries a human approval in a deterministic capability. A per-operation mode would settle both. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | No precondition could be written for Market intelligence gathering; its tool operations list none. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
