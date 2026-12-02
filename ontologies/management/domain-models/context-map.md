---
id: mgmt:model/context-map
status: draft
owner: TBD
---

# Management Team context map

How the Management Team's subdomains depend on each other, and how each pair of domains integrates. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

**The rule:** subdomains *inside* a domain may share a model and work closely together. *Between* domains, nothing crosses except an agreed, published message, and the receiving domain translates it into its own terms through an anti-corruption layer (ACL) wherever its meaning or data must not leak.

## 1. Subdomain connections

Arrows point from the subdomain that provides something (upstream) to the one that relies on it (downstream). A two-headed arrow is a two-way partnership.

```mermaid
flowchart LR
    subgraph SG["Strategy & Governance"]
        ST["Strategy"]
        GV["Governance"]
        PM["Product portfolio management"]
    end
    subgraph FI["Finance & Investor Relations"]
        CP["Capital planning"]
        NIR["New investor relations"]
        EIR["Existing investor relations"]
    end
    subgraph HR["Human Resources"]
        TA["Talent acquisition"]
        TR["Talent retention"]
        OW["Organizational well-being"]
    end
    subgraph RC["Risk & Compliance"]
        ER["Enterprise risk"]
        CO["Compliance"]
    end
    subgraph SO["Shared Operations"]
        SD["Standards"]
        SSM["Shared services management"]
    end

    GV -->|"decision rights, approvals"| ST
    ST -->|"strategic themes"| PM
    ST -->|"strategic priorities"| CP
    PM <-->|"investment cases / funding envelopes"| CP
    CP -->|"funding needs"| NIR
    NIR -->|"investor handover"| EIR
    CP -->|"use of capital, returns"| EIR
    PM -->|"portfolio progress"| EIR
    EIR -->|"investor feedback"| ST
    GV -->|"disclosure policy"| EIR
    PM -->|"team capacity needs"| TA
    TA -->|"new-hire handover"| TR
    OW <-->|"engagement signals"| TR
    OW -->|"aggregate people risk"| ER
    PM -->|"product and delivery risk"| ER
    CP -->|"financial exposure"| ER
    ER <-->|"obligations / control status"| CO
    ER -->|"risk appetite reporting"| GV
    CO -->|"regulatory requirements"| SD
    GV -->|"approves standards"| SD
    SD -->|"service standards"| SSM
    CO -->|"employment rules"| TA
    CO -->|"securities and offering rules"| NIR
```

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Strategy | Decision rights, approvals | Strategy is set within the authority governance grants |
| Strategy | Product portfolio management | Strategic themes and goals | The portfolio carries out the strategy |
| Strategy | Capital planning | Strategic priorities | Capital follows the priorities |
| Product portfolio management | Capital planning | Investment cases for products and teams | Funding is requested per product |
| Capital planning | Product portfolio management | Funding envelopes | The portfolio is shaped within the money available |
| Capital planning | New investor relations | Funding needs | Raises are sized to the plan |
| New investor relations | Existing investor relations | Investor handover once committed | One investor record from first contact to reporting |
| Capital planning | Existing investor relations | Use of capital, returns | Investors are told how their money is used |
| Product portfolio management | Existing investor relations | Portfolio progress | Investors follow product results |
| Existing investor relations | Strategy | Investor feedback | Investor expectations inform strategy |
| Governance | Existing investor relations | Disclosure policy | Controls what may be said to investors |
| Product portfolio management | Talent acquisition | Team capacity needs | Hiring follows the product teams' plans |
| Talent acquisition | Talent retention | New-hire handover | A hire becomes an employee to keep |
| Organizational well-being | Talent retention (both ways) | Engagement signals | Well-being and retention inform each other |
| Organizational well-being | Enterprise risk | Aggregate people risk (no individual data) | Burnout or attrition is an enterprise risk |
| Product portfolio management | Enterprise risk | Product and delivery risk | Portfolio bets carry risk |
| Capital planning | Enterprise risk | Financial exposure | Funding gaps and commitments are risk |
| Enterprise risk | Compliance (both ways) | Obligations; control status | Risks create obligations; controls report back |
| Enterprise risk | Governance | Risk appetite reporting | Governance sets and checks risk appetite |
| Compliance | Standards | Regulatory requirements | Rules become working standards |
| Governance | Standards | Approval of standards | Standards carry governance authority |
| Standards | Shared services management | Service standards | Shared services are run to the standards |
| Compliance | Talent acquisition | Employment rules | Hiring must be lawful |
| Compliance | New investor relations | Securities and offering rules | Raising capital is regulated |

## 2. Domain integration: tight coupling or anti-corruption layer

```mermaid
flowchart LR
    SG["Strategy & Governance"]
    FI["Finance & Investor Relations"]
    HR["Human Resources"]
    RC["Risk & Compliance"]
    SO["Shared Operations"]
    EXT(["Investors and regulators"])
    TEAMS(["Business Support and Technical Teams"])

    SG -->|"customer-supplier · ACL in Finance"| FI
    SG -->|"published capacity requests · ACL in HR"| HR
    SG -->|"conformist: approved standards"| SO
    FI -->|"ACL in Risk"| RC
    HR -->|"aggregates only · ACL in Risk"| RC
    SG -->|"ACL in Risk"| RC
    RC -->|"open host: published obligations"| SG
    RC -->|"open host: published obligations"| HR
    RC -->|"open host: published obligations"| FI
    RC -->|"open host: published obligations"| SO
    FI -->|"ACL: disclosure gate"| EXT
    SO -->|"open host · ACL at team boundary"| TEAMS

    classDef ext fill:#ffffff,stroke:#727986,stroke-dasharray:6 4,color:#121213
    class EXT,TEAMS ext
```

### Inside each domain: tightly coupled

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Strategy & Governance | Shared kernel | Objectives, decisions and the product portfolio share one model of goals and authority |
| Finance & Investor Relations | Partnership | Capital plan and investor record. Investor relations reads the capital plan, but only disclosed figures leave the domain |
| Human Resources | Shared kernel | Person, role and team. Personal data stays inside this domain |
| Risk & Compliance | Shared kernel | Risk, obligation and control |
| Shared Operations | Partnership | Standards define what shared services must meet |

### Between domains

| Upstream → downstream | Pattern | Why an ACL (or why not) |
| --- | --- | --- |
| Strategy & Governance → Finance & Investor Relations | Customer–supplier, **ACL in Finance** | Product portfolio management and capital planning work closely, but through one published **investment case** (product, outcome, capacity, cost, timing). Finance translates it into its own capital-allocation terms. This stops "portfolio" in its product sense from bleeding into financial language, and stops financial models from shaping product decisions. |
| Strategy & Governance → Human Resources | Published language, **ACL in HR** | The portfolio asks for capacity (roles, skills, timing), never for named people. HR translates requests into its own hiring and team model, and no personal data flows back. |
| Strategy & Governance → Shared Operations | **Conformist** (no ACL) | Governance is the authority for standards. Shared Operations adopts approved standards as published, without translation. |
| All domains → Risk & Compliance | **ACL in Risk & Compliance** | Each domain reports in its own terms (a delivery slip, a funding gap, an attrition trend). Risk & Compliance translates these into its risk taxonomy, so other domains never have to adopt it. HR sends aggregates only. |
| Risk & Compliance → all domains | **Open host service, published language** | Obligations and required controls are published once in a stable form that every domain consumes as is. Changes are versioned in the knowledge catalog. |
| Finance & Investor Relations → investors and regulators | **ACL: disclosure gate** | Only information approved under the disclosure policy leaves the company. Internal plans and the portfolio model are never exposed directly. |
| Shared Operations → Business Support and Technical Teams | **Open host service, ACL at the team boundary** | Shared services management publishes services and standards for the other teams. Each team translates them into its own ontology, so the Management Team's model doesn't leak into theirs, and theirs doesn't leak back. |

### Patterns used

- **Shared kernel:** two subdomains share part of one model and change it together. This is the tightest coupling, so it's used only inside a domain.
- **Partnership:** two subdomains coordinate closely and evolve together, but each keeps its own model.
- **Customer–supplier:** the downstream side's needs shape what the upstream side provides.
- **Conformist:** the downstream side adopts the upstream model as it is.
- **Open host service and published language:** the upstream side publishes one stable, documented interface for many consumers.
- **Anti-corruption layer (ACL):** the downstream side translates incoming messages into its own model, so foreign terms and data never enter it.

## Next steps

When this map is agreed:
1. Add the domains, subdomains and the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml).
2. Define each published message (investment case, capacity request, risk report, obligation) as a knowledge-catalog entry.
