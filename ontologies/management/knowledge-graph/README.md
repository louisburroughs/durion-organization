# Management Team: knowledge graph

[`graph.yaml`](graph.yaml) holds this team's nodes and edges in the shared lightweight format described in [`../../_schemas/README.md`](../../_schemas/README.md). It holds the team, its domains (`Domain`, owned by the team) and their subdomains (`Subdomain`, part of a domain), taken from the [domain map](../domain-models/domain-map.md). It also holds **candidate capabilities** (`Capability`, part of a subdomain, `relates_to` the subdomains and domains they span, in any team). The domain agents proposed them in December 2026; each has `props.status: candidate` and none is agreed yet. [`../domain-models/capability-map.md`](../domain-models/capability-map.md) is a readable view, generated from this file with `python3 scripts/generate_capability_maps.py`. Add concepts, actors, entities, rules and activities as the domain models are agreed.

- Node ids use the `mgmt:` prefix. Link to another team's nodes by their full id (for example `tech:subdomain/technical-standards`).
- Split into more files (`*.yaml` in this folder) when one file gets hard to review. Every file uses the same top-level keys.
- Check it with `python3 scripts/validate_graphs.py` from the repository root.
