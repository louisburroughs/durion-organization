---
id: mgmt:model/domain-map
status: draft
owner: TBD
---

# Management Team domain map

The Management Team's 13 subdomains, grouped into five domains.

```mermaid
flowchart TB
    MT(["Management Team"])

    subgraph HR["Human Resources"]
        direction TB
        TA["Talent acquisition"]
        TR["Talent retention"]
        OW["Organizational well-being"]
    end

    subgraph SG["Strategy & Governance"]
        direction TB
        ST["Strategy"]
        GV["Governance"]
        PM["Product portfolio management"]
    end

    subgraph RC["Risk & Compliance"]
        direction TB
        ER["Enterprise risk"]
        CO["Compliance"]
    end

    subgraph FI["Finance & Investor Relations"]
        direction TB
        CP["Capital planning"]
        NIR["New investor relations"]
        EIR["Existing investor relations"]
    end

    subgraph SO["Shared Operations"]
        direction TB
        SD["Standards"]
        SSM["Shared services management"]
    end

    MT --- HR
    MT --- SG
    MT --- RC
    MT --- FI
    MT --- SO

    classDef team fill:#1c2e48,stroke:#1c2e48,color:#ffffff,font-weight:bold
    classDef sub fill:#ffffff,stroke:#2bbbad,stroke-width:2px,color:#121213
    class MT team
    class TA,TR,OW,ST,GV,ER,CO,PM,CP,NIR,EIR,SD,SSM sub
    style HR fill:#f4f8fe,stroke:#2b4c78,stroke-width:2px,color:#1c2e48
    style SG fill:#f4f8fe,stroke:#2b4c78,stroke-width:2px,color:#1c2e48
    style RC fill:#f4f8fe,stroke:#2b4c78,stroke-width:2px,color:#1c2e48
    style FI fill:#f4f8fe,stroke:#2b4c78,stroke-width:2px,color:#1c2e48
    style SO fill:#f4f8fe,stroke:#2b4c78,stroke-width:2px,color:#1c2e48
```

## Domains and subdomains

| Domain | Subdomain | Poster responsibility area |
| --- | --- | --- |
| **Human Resources** | Talent acquisition | Talent & organizational health |
| | Talent retention | Talent & organizational health |
| | Organizational well-being | Talent & organizational health |
| **Strategy & Governance** | Strategy | Strategy & governance |
| | Governance | Strategy & governance |
| | Product portfolio management | Portfolio & capital planning |
| **Risk & Compliance** | Enterprise risk | Enterprise risk & compliance |
| | Compliance | Enterprise risk & compliance |
| **Finance & Investor Relations** | Capital planning | Portfolio & capital planning |
| | New investor relations | Investor relations |
| | Existing investor relations | Investor relations |
| **Shared Operations** | Standards | Standards & shared services |
| | Shared services management | Standards & shared services |

The last column links each subdomain to the Management Team responsibility it belongs to on the poster. Each responsibility is already a node in [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml).

## Grouping decisions to confirm

- **Product portfolio management sits in Strategy & Governance.** It manages the portfolio of products and product teams (Positivity, Product B, Product C), not financial investments, so it belongs with the strategy it carries out. Its link to capital planning is defined in the [context map](context-map.md).
- **Investor relations is part of Finance.** New and existing investor relations sit with capital planning because all three are about raising and accounting for capital. If investor relations should report on its own, it can become a sixth domain.
- **Standards goes with shared services, not governance.** The poster pairs them ("Standards & shared services"), and both are services the Management Team provides to every other team. Moving Standards under Strategy & Governance would also make sense if standards are mainly a governance tool.
- **Strategy and governance are separate subdomains in one domain.** The poster treats them as one responsibility area.

## Connections and coupling

How the subdomains depend on each other, and where domains must be kept apart with anti-corruption layers, is in [`context-map.md`](context-map.md).

## Next steps

When the grouping is agreed, add each domain and subdomain to the knowledge graph and give each subdomain its own domain model in this folder.
