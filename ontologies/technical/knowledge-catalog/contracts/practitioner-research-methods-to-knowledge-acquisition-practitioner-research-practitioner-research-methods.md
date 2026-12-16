---
id: tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/practitioner-research-methods
  to: pt:subdomain/knowledge-acquisition-practitioner-research
  carries: "practitioner research methods"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/practitioner-research-methods, pt:subdomain/knowledge-acquisition-practitioner-research]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, guidelines/product-ontology/04-practitioner-research.md, tech:catalog/capability/practitioner-research-safeguards, tech:catalog/specification/practitioner-research-safeguards, tech:catalog/contract/practitioner-research-safeguards, tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention, bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements, "ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1)", tech:catalog/capability/ai-assisted-interview-method, tech:catalog/contract/ai-assisted-interview-method, tech:catalog/capability/practitioner-observation-method, tech:catalog/contract/practitioner-observation-method, tech:catalog/capability/research-method-piloting]
---

# Practitioner research methods to Knowledge acquisition & practitioner research, practitioner research methods: cross-domain contract

Promises every Product Team the practitioner research methods, with the safeguards practitioner interviews and observation must follow, made available once and taken up by the team for its own research; and promises that nothing on this link approves, stops or runs a team's research, or brings a team's research records or practitioners' data to the Technical Team.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Practitioner research methods | practitioner research methods; method pilots run in a willing team's research, de-identified findings about the method back (the team holds recordings, transcripts and consent) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Knowledge acquisition & practitioner research | practitioner research methods ⇄ method pilots run in the team's research, de-identified findings | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

Both maps show the row as two-way (`FINAL-SET.md` tech-055). Open: the pilot invitation and the de-identified findings are not yet set out in Exposed and Required (needs consent of `pt-product-ontology`). The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. A separate row, "domain agent methods", carries the agent methods from Domain agent methods to the same subdomain; it is not this contract.

## Owner

Practitioner research methods (Technical Team, Knowledge Engineering) owns the meaning of the methods and of the safeguards. Knowledge acquisition & practitioner research (Product Team, Product Ontology) is its customer: it runs the research, holds the research records and obtains consent (guide 4: "The Technical Team owns the research methods and the interview-agent tooling. The Product Team runs the research"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability written so far: `tech:capability/practitioner-research-safeguards`. The row also carries the AI-assisted interview method and the practitioner observation method (same subdomain), with their own capability contracts. The receiving Product Team capabilities are Research privacy safeguards (`pt:capability/research-privacy-safeguards`), for the safeguards, and Practitioner interviews and observation (`pt:capability/practitioner-interviews-and-observation`), for the methods (Product Ontology 6).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The practitioner research safeguards | What practitioner interviews and observation must follow, each with the published privacy requirements and retention rules it follows | no | Once the Practitioner research methodologist has set them (capability contract, precondition 2) |
| The interview and observation methods | How AI-assisted interviews and observation of practitioners are run | no | Once the Practitioner research methodologist has set (interview method) or approved (observation method) a version and the safeguards it carries have been set (`tech:catalog/contract/ai-assisted-interview-method`, preconditions 1 and 2; `tech:catalog/contract/practitioner-observation-method`, preconditions 2 and 3) |

## Required

*Proposed.* Nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to take up the methods. No research record, recording, transcript, consent or other fact about a practitioner crosses on this link.

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology", Technical context map, section 2). It is never an approval gate (context-map design rules). The privacy requirements the safeguards follow are a **published constraint** that reaches the team directly from Business Support on its own row ("privacy requirements", `bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements`); this link does not carry or restate them.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Practitioner research methods | Make the methods and the set safeguards available; say which published requirements and retention rules each safeguard follows | Approve, stop or run a team's research; obtain consent; hold or dispose of research records; set a privacy requirement or retention period; offer a draft as a safeguard |
| Knowledge acquisition & practitioner research | Take up the methods; run its own research under them; hold its research records and carry out the retention rule for them | Treat a safeguard as replacing a published privacy requirement or retention rule: those stand as Business Support publishes them. Beyond them, a safeguard is offered for adoption and binds the team only where Standards approves it (Knowledge Engineering 1) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Practitioner research methods | Technical | Existing entry |
| Practitioner research safeguards | Technical | Existing entry |
| Research records | Technical | Existing entry |
| Privacy requirements | Business Support | The Business Support row's own wording; proposed there |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team relies on a drafted safeguard that the methodologist has not set | `tech.not-ready.research-safeguards-not-set` | Uses the safeguards set; waits for the revision |
| *Proposed.* A team asks for the safeguards and none has been set | `tech.not-found.research-safeguards-not-found` | Works from the published privacy requirements; asks for the safeguards |
| The Technical Team is asked through this link to approve or stop research, obtain consent, hold or dispose of records, or set a requirement or period | `tech.declined.outside-practitioner-research-safeguards` | Runs its research and holds its records itself; Business Support for requirements and periods |
| *Proposed.* A team is to be told that a safeguard changed | `tech.undecided.safeguard-change-notice-not-defined` | Reads the safeguards again; raises the open question |

## Links

- Capability contracts on each side: [`practitioner-research-safeguards.md`](practitioner-research-safeguards.md); Product Team: [`research-privacy-safeguards.md`](../../../product-team/knowledge-catalog/contracts/research-privacy-safeguards.md) (draft, written in a parallel run).
- Specifications: [`../specifications/practitioner-research-safeguards.feature`](../specifications/practitioner-research-safeguards.feature)
- Rules: [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md)
- Decisions: Technical domain map, Knowledge Engineering, Practitioner research methods; guide 4, last paragraph.

## Open questions

1. How a team is told that a safeguard changed, and which teams use which method ("No capability covers notifying teams of a safeguard change, and there is no record of which teams use which research method", gap, `tech:journey/practitioner-safeguard-update`, stage 4).
2. Settled 7 December 2026 (Knowledge Engineering 1): offered for adoption; binding only where Standards approves a safeguard or where it carries Business Support's privacy policy. The Product Team's entry records it as decided (Exceptions); its open question 4 asks only which safeguards carry Business Support's privacy policy.
3. Settled: both method contracts are written.
4. Needs agreement from `pt-product-ontology`: the Product Team side is stated only as its context map states it.
