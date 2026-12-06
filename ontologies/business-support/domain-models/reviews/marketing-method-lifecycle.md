---
id: bss:domain-model/review/marketing-method-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Marketing method from identified need to retirement

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/marketing-method-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-marketing-analytics-enablement-1`, `mgmt-strategy-governance-1`, `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Are marketing templates published through the Marketing method library (the only capability at stage 5) or by Marketing template provision, and do the rows 'marketing methods, training' to Product Teams and the Management Team carry templates? | The journey's stages (whether template provision belongs at stage 5) and the outcome of the template-provision and cross-domain specifications |
| `bss-marketing-analytics-enablement-1` | Must every marketing method and template pass the advertising, consent and privacy stage (Marketing compliance guidance) before it is published, or only may it? | A specification's outcome (marketing-method-library, marketing-template-provision and marketing-compliance-guidance: whether publication without the stage is refused) |
| `bss-marketing-analytics-enablement-1` | Does the Marketing methods steward alone approve the constraints built into a method or template, or must the Regulatory advisor and the Privacy officer also confirm what was built in? | A specification's outcome (marketing-compliance-guidance approval scenarios) and possibly the approver role of its operations |
| `bss-marketing-analytics-enablement-1` | pt:journey/marketing-campaign uses Marketing compliance guidance at stage 3, 'Production of materials', and records that no Product Team capability checks campaign material. Is a check of a team's material a Product Team capability, or is the Business Support capability meant to do it (which its graph description and the 'enable, don't gate' principle do not support)? | A capability's owner (who checks campaign material) and the stages of pt:journey/marketing-campaign |
| `mgmt-strategy-governance-1` | How far do shared marketing methods and templates carry the corporate brand usage rules (the stage 4 gap that asks for agreement from mgmt-strategy-governance)? Options, none decided: (a) not at all, methods only point to the rules; (b) only methods the Management Team uses for corporate communications; (c) every method or template that shows the corporate brand. | the specification's outcome of mgmt:capability/brand-usage-rules and bss:capability/marketing-method-library at stage 4, and whether stage 4 stays in the journey |
| `mgmt-strategy-governance-1` | Is a brand use finding of non-conformity advice the Business Support or Product Team may act on, or a condition of publishing the method? The usage rules are not among the constraints a team must accept as they are unless approved as a standard (CLAUDE.md context-map design rules). | the specification's outcome; whether the edge brand-usage-rules to marketing-method-library is precedes or requires |
| `pt-go-to-market-1` | Who checks the team's marketing material and campaigns against advertising and marketing-consent rules before release: the Product marketer's approval, a new Product Team capability, or Business Support's Marketing compliance guidance? | A journey's stages (pt:journey/marketing-campaign stage 3 gap) and the outcome of the materials and campaign specifications; possibly a new capability's owner |
| `pt-go-to-market-1` | Does a Product Team's own marketing (positioning, material, campaigns) pass Governance's disclosure gate before it leaves the company? | Adds a stage to the marketing journeys and changes the release outcome in the materials and campaign specifications; needs agreement from mgmt-strategy-governance |
| `pt-go-to-market-1` | How far do the corporate brand's usage rules bind product positioning, product brands and material, given that product brands stay with Product Teams? | Stage 4 of bss:journey/marketing-method-lifecycle and the outcome of the positioning and materials specifications; needs agreement from mgmt-strategy-governance |
| `pt-go-to-market-1` | Is a campaign plan a collective decision the team agrees by consensus, or the Product marketer's approval within the marketing approach the team agreed? | The outcome of the campaign management specification and a consensus stage in pt:journey/marketing-campaign |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/marketing-methods-training | Explained advertising and marketing-consent constraints, to be built into methods and templates (bss:journey/marketing-method-lifecycle stage 3; graph relates_to 'source of the legal constraints') |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/privacy-data-protection | bss:subdomain/marketing-methods-training | Published privacy requirements that bear on marketing (stage 3; bss:journey/privacy-requirements-lifecycle stage 4). Only the domain-coupling row 'Data Management & Security → other domains' covers it; no section-1 row |
| `bss-marketing-analytics-enablement-1` | mgmt:subdomain/compliance | bss:subdomain/marketing-methods-training | Changed marketing obligations from the obligations register (bss:journey/marketing-rule-change-update stage 1); the Business Support map carries 'obligations' two-way with the Management Team only to Regulatory & compliance advisory |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/marketing-methods-training | Method or template need taken in through Service request intake (bss:journey/marketing-method-lifecycle stage 1); already reported by earlier runs |
| `bss-marketing-analytics-enablement-1` | mgmt:subdomain/brand-corporate-communications | bss:subdomain/marketing-methods-training | Corporate brand usage rules to align methods and templates with (stage 4); the Management row runs one way, into the Management Team |
| `mgmt-strategy-governance-1` | bss:subdomain/marketing-methods-training | mgmt:subdomain/brand-corporate-communications | A drafted marketing method or template to be aligned with the corporate brand usage rules (bss:journey/marketing-method-lifecycle stage 4); the existing row 'Marketing methods and training' carries methods for the Management Team's own use, not a method in for alignment. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | bss:subdomain/marketing-methods-training | The brand use finding and the current usage rules. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | pt:subdomain/marketing | The current corporate brand usage rules, used when a Product Team shapes its product brand beside the corporate brand (pt:journey/product-positioning stage 4). |
| `pt-go-to-market-1` | mgmt:subdomain/brand-corporate-communications | pt:subdomain/marketing | Corporate brand usage rules that product positioning, material and campaigns may have to follow (graph relates_to edge only) |
| `pt-go-to-market-1` | pt:subdomain/marketing | pt:subdomain/purchasing-outside-services | A request to engage an outside marketing agency or channel for a campaign (pt:journey/marketing-campaign stage 4) |
| `pt-go-to-market-1` | pt:subdomain/marketing | pt:subdomain/team-budget-pl | Campaign spend and results for budget tracking (pt:journey/marketing-campaign leads to budget tracking and variance) |
| `pt-go-to-market-1` | bss:subdomain/privacy-data-protection | pt:subdomain/marketing | Privacy requirements for prospect data used in campaigns (the existing privacy row goes to Knowledge acquisition & practitioner research only) |
| `pt-go-to-market-1` | pt:subdomain/marketing | mgmt:subdomain/governance | Product marketing material and positioning passing the disclosure gate, if the gate applies to it |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Which federal rules on advertising (truthfulness, endorsements and claims) bind a software company's marketing, and what a shared marketing method or template must carry for them. | US federal | Federal Trade Commission guidance and rules (www.ftc.gov, on the allow-list) |
| `bss-marketing-analytics-enablement-1` | Which federal rules on consent for commercial email, calls and text messages apply to marketing to business and individual customers. | US federal | Federal Trade Commission and Federal Communications Commission rules and guidance (FCC not on the allow-list; candidate) |
| `bss-marketing-analytics-enablement-1` | State consumer-privacy and marketing-consent rules that bear on marketing to customers (which states is open, because customer and audience locations are not listed). | US states (not listed) | State statutes and attorney-general guidance; IAPP comparisons (iapp.org, on the allow-list) as a finding aid |
| `bss-marketing-analytics-enablement-1` | Where Canada differs: consent for commercial electronic messages and rules on misleading advertising. | Canada federal (provinces not listed) | Canadian regulators' guidance (CRTC, Competition Bureau, Office of the Privacy Commissioner of Canada); none on the allow-list (candidates) |
| `bss-marketing-analytics-enablement-1` | Beyond the US and Canada (for example the EU or the UK), marketing consent rests on different rules; noted only, not researched. | EU / UK | eur-lex.europa.eu; ico.org.uk (both on the allow-list) |
| `mgmt-strategy-governance-1` | Whether and how use of a corporate name, logo or mark must be controlled to keep trademark rights (for example licensing and quality control of use by others) | US federal (Lanham Act) and Delaware and other states involved (not listed); Canada federal (Trademarks Act) | US Patent and Trademark Office guidance; Canadian Intellectual Property Office guidance |
| `pt-go-to-market-1` | Truth-in-advertising and substantiation of claims in product marketing, including comparative claims about competitors | US federal (and the states where customers are, not listed); Canada federal | Regulator guidance (FTC; Competition Bureau Canada) |
| `pt-go-to-market-1` | Consent and content rules for commercial email, text and phone campaigns to prospects | US federal and state; Canada federal | Regulator guidance and statute text (FTC, FCC; CRTC) |
| `pt-go-to-market-1` | Use of testimonials, endorsements, customer references and images of people in marketing material | US federal and state; Canada federal and provincial | Regulator guidance (FTC endorsement guidance; Competition Bureau Canada) |
| `pt-go-to-market-1` | What prospect data a campaign may collect, hold and use (tracking, lists bought from agencies) | US states involved (not listed); Canada federal and provincial | Privacy statute text and regulator guidance; IAPP comparisons |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-marketing-analytics-enablement-1` | pt:journey/marketing-campaign (Product Team graph) puts bss:capability/marketing-compliance-guidance beside material production at stage 3 and records that no Product Team capability checks campaign material; bss:journey/marketing-method-lifecycle and the capability's graph description place it upstream, building constraints into methods and templates, and the Business Support context map's 'enable, don't gate' rules out Business Support checking a team's material. Reported, not resolved; needs agreement from pt-go-to-market. Would change a capability's owner (see for_steward). |
| `bss-marketing-analytics-enablement-1` | Privacy requirements reaching another Business Support domain: bss:catalog/capability/privacy-requirements-publication (open question 2) treats the absence of a section-1 row as no agreed message, although the domain-coupling row 'Data Management & Security → other domains' says policies are published once and used by every domain. Internal to Business Support; would change none of a journey's stages, an owner or a specification's outcome; park in ontologies/business-support/domain-models/domain-map.md. |
| `mgmt-strategy-governance-1` | None found. bss:catalog/capability/marketing-method-library open question 4 and bss.undecided.corporate-brand-in-marketing-methods leave the same point open as this entry's open question 1; both wait on the same decision. |
| `pt-go-to-market-1` | mgmt:capability/brand-usage-rules is AI-autonomous ('AI can check brand use against the rules without case-by-case review'); if it checks Product Team material it would act as a routine gate on product marketing, which the Management domain map ('Product brands stay with their Product Teams') and CLAUDE.md's rule that interfaces to Product Teams are never routine approval gates do not allow. Files: ontologies/management/knowledge-graph/graph.yaml (brand-usage-rules) and ontologies/product-team/domain-models/domain-map.md (authority table). Would change: a specification's outcome (materials and positioning release) and stage 4 of bss:journey/marketing-method-lifecycle. |
| `pt-go-to-market-1` | mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company says anything leaving the company passes the gate; the Product Team domain map delegates the marketing approach to the team and the context-map rules forbid routine approval gates on Product Teams. Files: ontologies/management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md and ontologies/product-team/domain-models/domain-map.md. Would change: a specification's outcome (release of material and campaigns). |
| `pt-go-to-market-1` | pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning, Links, says no capability contract exists on the receiving side; marketing-materials-production and product-positioning now have one. Not resolved here (another domain's file). Would change: none; park in ontologies/product-team/domain-models/domain-map.md open questions until the contract is next revised. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | No capability covers retirement of a template or method, nor telling teams using one that it changed or was retired (lifecycle stage 7; rule-change stage 4). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | No register links methods and templates to the obligations they carry (rule-change stage 2). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Which US states, and whether Canada, marketing constraints must cover. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Existing code meanings are narrower than their reuse here: bss.undecided.method-revision-or-retirement and bss.undecided.method-check-before-publication name methods (the latter analytics only) and are reused for templates and marketing methods; bss.undecided.privacy-requirements-handover-message does not list Marketing methods & training. The main session may widen the meanings. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | How a draft template is tried with a team before publication (lifecycle stage 2 gap). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | What a 'report of adaptation difficulties' from training holds, and that it names nobody. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | What happens to a team practice that cannot be made compliant at the harvest's compliance check (bss:journey/team-practice-harvest stage 3). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The policy bss:catalog/policy/marketing-and-analytics-methods-and-training-only does not list the two capabilities in its graph_nodes. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether the rule-change journey's other uses (bss:journey/marketing-rule-change-update, privacy-requirements-lifecycle, team-practice-harvest, pt:journey/marketing-campaign) need edges; only this journey's edges are reported. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who approves a change to the usage rules: a role holder (graph mode reason) or the Management Team by consensus (mgmt:journey/corporate-brand-change stage 4); the same question as for the brand itself (mgmt.undecided.brand-change-approver). | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | What the corporate brand usage rules say: their content is not recorded. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Where the line falls when material names both the corporation and a product. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Validator: an AI-autonomous capability with an AI-led and human-approved secondary mode cannot have an approve or decline operation; the approval is written as an input fact. How a secondary mode is written is for the Technical Team's method. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Edge in mgmt:journey/corporate-brand-change: corporate-brand-stewardship precedes brand-usage-rules (stages 2 to 3); not reported here because that journey is not this run's. | ontologies/management/domain-models/domain-map.md (open questions) |
| `pt-go-to-market-1` | Funding a campaign before the product has a profit share, and what the mode reason's 'agreed budget' is (marketing fund, operating budget or both); needs agreement from pt-finance | ontologies/product-team/domain-models/domain-map.md (open question 4, profit definitions) |
| `pt-go-to-market-1` | What a positioning must state beyond who the product is for and how it is described, and whether it must follow a published method | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether a market study is a condition of drafting the positioning, and whether the agreed positioning is a condition of producing material | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | No capability keeps an inventory of marketing material in circulation (gap in pt:journey/catalog-change-to-market-material stage 2) | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether marketing material may name or show a person, and what prospect data a campaign may hold; personal-data flags are proposals not reviewed by Data Management & Security | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Roles named at journey stages without graph edges to these capabilities: Consensus facilitator (positioning), Catalog steward (materials), Account executive and Marketing methods steward (campaigns) | ontologies/management/domain-models/domain-map.md (role questions) |
| `pt-go-to-market-1` | In a declared emergency the Management Team approves outside messages; whether running campaigns must pause or pass that approval is not recorded | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
