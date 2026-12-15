---
id: tech:review/engineering-principles/check/tech-ai-agent-engineering
status: draft
owner: tech:domain/ai-agent-engineering
---

# Check of EP-OPS-06 and EP-OPS-15 by AI & Agent Engineering

Both are agreed, each with one change. The changes are Proposals of this domain. They build on the MCP tool generation subdomain ("generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog", `ontologies/technical/domain-models/domain-map.md`) and on rule 26 (a model's choice is only a proposal).

## EP-OPS-06: agree with a change

The tool catalog needs more than "a permission is stated". The permission must exist in the permissions catalog. The catalog generator must also read only generated material, so that no hand-written text gets into a tool.

**Technical Team paragraph, second sentence.** Replace "Refuse to put an operation with no stated permission into a tool catalog." with:

> Put an operation into a tool catalog only if the permission it states is defined in the published permissions catalog. Build the tool catalog only from the generated description and that permissions catalog, never from hand-written text.

Delete the marker "*Needs agreement from `tech-ai-agent-engineering` on what the tool catalog requires.*", since this check gives that agreement.

## EP-OPS-15: agree with a change

Two gaps:

- An agent must also stop before any step outside the permissions it was granted. An agent's own judgement is never the authority for a step (rule 26).
- A stop has to leave a record. Without one, nobody can answer it promptly or review it later.

**Principle, second sentence.** Replace it with:

> It stops and asks before a breaking upgrade, before a change whose scope it cannot show, before any step outside the permissions it was granted, and before accepting any risk, and it records each stop with what it needs from a person.

**Technical Team paragraph.** Replace "record agent actions in the action trail" with "record agent actions and stops in the action trail". Delete the marker "*Needs agreement from `tech-ai-agent-engineering`.*"

Whether accepting a risk is ever delegated is a security-policy question for `bss-data-management-security`. This check does not change it.
