---
id: tech:catalog/contract/research-partnership-coordination
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/research-partnership-coordination
graph_nodes: [tech:capability/research-partnership-coordination]
sources:
  - tech:catalog/capability/research-partnership-coordination
  - tech:catalog/specification/research-partnership-coordination
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/graduate-intake
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
---

# Research partnership coordination: capability contract

Promises the Technical Team, and a university or member of the research community it works with, that a research partnership and its shared research question are recorded in Durion's own terms and that shared results are recorded when the joint research is completed; and that coordination makes no agreement, runs nothing in production and sends nothing to a partner except through a person. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A research question that would benefit from an outside partner | That a question on the team's research agenda would gain from a research partner | Technology researcher (`tech:role/technology-researcher`); Research agenda setting, same subdomain. Open: which comes first, the question or the partner (entry, open question 10) | no | when Durion starts the partnership |
| A research partner's approach | That a university or member of the research community has approached Durion, and with what question | External party: universities & research community, through an anti-corruption layer (context-map row "research partnerships") | no | when the partner starts it |
| Who at the partner the work is done with | That a person at the partner is Durion's counterpart in the work | External party: universities & research community; held in Technology research & experiments | yes | always |
| Results of joint experiments | What the joint experiments showed | Practical experimentation, same subdomain (`tech:journey/research-partnership`, stage 4) | no | when shared results are recorded |
| The research agreement | That an agreement with the partner exists, and what it lets each side share. Open: ownership of results, intellectual property, data sharing and signature authority are not defined (entry, open question 3) | Open: Contract support (Business Support Team); no context-map row carries it | no | Open |
| Alignment with strategic partnerships | Open: whether a research partnership needs the Management Team's agreement (entry, open question 2) | Open: Strategy (Management Team); no context-map row carries it | no | Open |
| How graduates from a partner have fared | Open: nothing recorded lets this cross to the capability (entry, open question 1) | Open: Onboarding & capability assessment (Talent Development); no context-map row carries it | Open | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded research partnership | That Durion works with a named organisation of the research community on a shared research question, in Durion's own terms | Technology researcher; held in Technology research & experiments | no (the partner is an organisation; the counterpart at the partner is personal data, held in the same subdomain) |
| What is shared with the partner | Questions, experiment material and follow-ups a person has sent. Open: what may be shared (entry, open question 3) | External party: universities & research community (context-map row "research partnerships", two-way) | no |
| The recorded shared results | What the joint research showed, as recorded | Technology research & experiments; promising results to Generalization & validation (context-map link "promising results", same domain) | no |
| That the partnership is closed or renewed | Open (entry, open question 6) | Open | no |
| Feedback to the partner about graduates | Open: whether anything is told, and what may be shared without personal data (entry, open question 1) | Open | Open |

## Preconditions

1. A research question would benefit from an outside research partner, or a research partner has approached Durion (`tech:journey/research-partnership`, trigger; specification, first scenario).
2. The other party is a university or a member of the research community (context-map row "Universities & research community"; entry, Exceptions). Open: what the research community includes (entry, open question 7).
3. Open: whether a research agreement must exist before anything is shared with the partner or a joint experiment starts (`tech:journey/research-partnership` puts the agreement in stage 3, before the joint experiments in stage 4, and records its terms as a gap; entry, open question 3). Until it is decided, sharing or starting stops on `tech.undecided.research-agreement-terms-not-defined`.
4. For recording shared results: joint experiments with the partner have produced results (`tech:journey/research-partnership`, stages 4 and 5; specification, fifth scenario).

## Guarantees

1. A research partnership that is taken up is recorded with its shared research question, and what the partner brought is recorded in Durion's own terms ("A shared research question is taken up with a research partner").
2. Coordination drafts, negotiates and signs no contract and commits Durion to nothing; a contract with a partner is left to Contract support and to the rules for contract signature ("Coordinating a partnership makes no agreement").
3. Nothing of the joint work runs in production ("Joint work with a research partner runs nothing in production").
4. Nothing reaches a research partner except through a person holding the Technology researcher role; material prepared with the help of an AI agent is not sent by the agent ("Prepared material reaches a research partner only through a person"). Rests on the graph's candidate mode.
5. When the joint research is completed, the shared results are recorded and promising results are available for generalization and validation ("Shared results are recorded when the joint research is completed").

Not promised, because nothing recorded supports it: any feedback about graduates (entry, open question 1); that a partner's people have access to a sandbox (entry, open question 4); publication of results (entry, open question 5); how long a partnership runs or how it is closed or renewed (entry, open question 6).

## Error behaviour

Every code but the last is new and is reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A partnership is to be recorded and there is neither a research question that would benefit from a partner nor an approach by a partner | `tech.not-ready.no-research-question-or-partner-approach` | No partnership is recorded | States the research question (Research agenda setting), or waits for an approach |
| The other party is not a university or a member of the research community | `tech.declined.not-a-research-partner` | No partnership is recorded | Goes to Technology scouting for a tool to evaluate, or to Component sourcing for a vendor. Open where the party's kind is in doubt (entry, open question 7) |
| Coordination is asked to draft, negotiate or sign a contract, to commit Durion, or to run something in production | `tech.declined.outside-research-partnership-coordination` | Nothing is agreed, signed or run (guarantees 2 and 3) | Goes to Contract support for a contract; runs experiments in the Technical Team's sandboxes |
| Something is to be shared with the partner, or a joint experiment is to start, and no rule says whether a research agreement is needed first or what it must settle | `tech.undecided.research-agreement-terms-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| A partnership is to be taken up and no rule says whether it counts as a strategic partnership needing the Management Team's agreement | `tech.undecided.research-partnership-strategic-alignment` | Open | Stops and raises the open question (entry, open question 2) |
| Shared results are to be recorded and the joint experiments have produced none | `tech.not-ready.no-joint-results-to-record` | No shared results are recorded | Records results once the experiments have produced them |
| Shared results are to be published, or shown beyond the partner and the Technical Team | `tech.undecided.shared-results-publication-not-defined` | Nothing is published | Stops and raises the open question (entry, open question 5) |
| A partner withdraws before the joint research is completed | `tech.withdrawn.research-partner-withdrew` | Open; guarantees 2 and 3 still hold | Open (entry, open question 6) |
| A partnership is asked about, or something is to be recorded against one, and no such partnership is recorded | `tech.not-found.research-partnership-not-found` | Nothing changes | Records the partnership first, or asks about another |
| A university or research partner is to be told, or asks, how graduates have fared | `tech.undecided.graduate-source-exchange-not-defined` (existing code, raised so far by Graduate intake) | Nothing about a person is taken in or told | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- "The Technical Team runs nothing in production" (Technical domain map, purpose and scope decision "Production operations"; restated in point 1 of the sandbox policy, see Links; no team-wide catalog entry): guarantee 3 and the error `tech.declined.outside-research-partnership-coordination`.
- "Contract signature: delegated authority within limits; above the limits, Management Team signature", and Contract support's drafting and negotiating of partner contracts (Business Support domain map; no catalog entry): guarantee 2 and the same error.
- "External parties always connect through an anti-corruption layer" (context-map design rules; no catalog entry): guarantee 1.

No policy or invariant with a catalog id is enforced by this contract alone, so none is listed by id; whether the sandbox policy should govern this capability in the graph is for the steward.

## Related capabilities

Edges to other capabilities of `tech:journey/graduate-intake` only. Report only; proposed.

No edge is reported. The journey puts this capability in stage 4, after Graduate intake and New-hire onboarding in stage 3, but the stage itself records that no capability covers the feedback and that whether to give it is undecided; no precondition here holds because of another capability of the journey, and an order resting on an undecided stage is not reported as `precedes`.

## Links

- Capability entry: [`../capabilities/research-partnership-coordination.md`](../capabilities/research-partnership-coordination.md)
- Specification: [`../specifications/research-partnership-coordination.feature`](../specifications/research-partnership-coordination.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md) (point 1); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (the partnership's records)
- Decisions: Technical domain map, scope decision "Production operations"; Business Support domain map, scope decision "Contract signature"
- Cross-domain contracts it relies on: none. None exists for the external-party row "Universities & research community, research partnerships", and none was written: everything the row carries is open (open question 4).

## Open questions

1. Feedback about graduates (entry, open question 1): the seventh input and the fifth output are open; nothing is taken in or told until it is decided, and it is not decided that the feedback belongs to this capability at all.
2. Strategic alignment (entry, open question 2): the sixth input is open; a partnership cannot be taken up with certainty until it is decided.
3. The research agreement (entry, open question 3): precondition 3 and the fifth input are open. No context-map row links the Technical Team and Contract support, so no cross-domain contract carries the request for an agreement or the agreement back.
4. The external-party row "research partnerships" is two-way; what the Technical Team exposes to a partner and requires of one is open in every line, so no cross-domain contract was written for it.
5. Publication, closing, renewal and withdrawal (entry, open questions 5 and 6): the fourth output is open.
6. Guarantee 4 rests on the graph's candidate mode and mode reason, and preconditions 1 and 4 and guarantees 1 and 5 on a candidate journey, not on a recorded decision.
7. `tech.undecided.graduate-source-exchange-not-defined` is worded for Graduate intake in the error vocabulary; it is reused because the undecided point is the same. Whether this contract should be added to its "Raised by" is for the vocabulary's steward.
8. No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada (entry, Personal data).
