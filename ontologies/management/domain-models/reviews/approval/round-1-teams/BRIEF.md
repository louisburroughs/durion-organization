# Approval round 1: the team nodes (brief)

Status: working brief for the agent teams. Nothing here is decided.

The Board decided on 15 December 2026 that the ontology moves from draft to approved from the top of the graph down (Management domain map, Decisions from review, last row; format in `ontologies/_schemas/README.md`). Round 1 takes the four team nodes.

## What is approved

For each team, the node only:

- its **label** and **subtitle** in `ontologies/<team>/knowledge-graph/graph.yaml`;
- its **scope text**: the `## Purpose` section of `ontologies/<team>/domain-models/domain-map.md`.

| Team node | Label | Subtitle |
| --- | --- | --- |
| `mgmt:team` | Management Team | Reserved authority, not line management |
| `bss:team` | Business Support Team | Back office: Product Teams are customers |
| `tech:team` | Technical Team | Lab & talent pipeline: runs nothing in production |
| `pt:team` | Product Team | Autonomous enterprise (one per product) |

Out of scope for this round: domains, subdomains, capabilities, roles, journeys, the decisions tables and the open questions. They stay a living record and are taken in later rounds.

## The path

1. **This round.** Each team's own agents consent to their own team node. When no member objects, the node becomes `proposed`.
2. The Management agents, for Governance, agree the four nodes as authoritative.
3. The Board confirms, and the node becomes `accepted`.

## How to answer

- Read only your own team's `## Purpose` section and the row above. Edit no file. Reply in your message.
- Answer in at most 150 words:
  - **CONSENT** or **OBJECT**;
  - if you object:
    - the exact wording you object to;
    - your position (the change you propose, labelled *Proposal*);
    - the interest it protects;
    - the hard constraint it breaks, with its source (a recorded decision, a law, an approved standard);
    - what would change your mind.
- Object only to something inside your own domain or a recorded decision that the text contradicts. Otherwise stand aside and say why.
- Agreeing is not the aim. Do not invent facts, decisions or sources.
