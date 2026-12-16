---
id: tech:catalog/contract/research-partnership-coordination
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 11; Talent Development 11)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-084)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-052; P-14; R-10; R-11; tech4-019)
  - tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement
  - tech:catalog/contract/technology-research-experiments-to-contract-support-research-agreement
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
| The research agreement | That an agreement with the named partner exists, signed within the delegated limit or, above it, by the Management Team, and what it lets each side share; or that none was made. What it must settle is The Board's P-14 (bss4-068, 11 December 2026): parties and scope; background IP; ownership of results, with Durion's share recorded by Intellectual property support and any assignment approved by the Management Team; data sharing (no customer or personal data unless the privacy check is on record); publication and Durion's review time; confidentiality; term, ending and return or deletion of shared data; governing law | Contract support (Business Support Team), on the two-way row Technology research & experiments to Contract support (Q-084; cross-domain contract `technology-research-experiments-to-contract-support-research-agreement`); any IP assignment goes to Product portfolio management on the existing IP row (Legal 16) | no | before anything is shared with the partner (Talent Development 11) |
| The Management Team's agreement to the partnership | That the Management Team has agreed to the research partnership by consensus, or refused it with its reason; it is needed before anything is shared (Talent Development 11). The Chief technology officer puts the request to the Management Team and records its answer (The Board, R-11) | Strategy (Management Team), recorded in `mgmt:capability/strategic-partnership-planning`, on the two-way row with Strategy (Q-084; cross-domain contract `technology-research-experiments-to-strategy-research-partnership-agreement`); event `mgmt:event/strategic-partnership-planning/research-partnership-decided` (mgmt4-052) | no | before anything is shared with the partner |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded research partnership | That Durion works with a named organisation of the research community on a shared research question, in Durion's own terms | Technology researcher; held in Technology research & experiments | no (the partner is an organisation; the counterpart at the partner is personal data, held in the same subdomain) |
| What is shared with the partner | Questions, experiment material and follow-ups a person has sent. What may be shared is set by the research agreement (The Board, P-14, data-sharing point: no customer or personal data unless the privacy check is on record) | External party: universities & research community (context-map row "research partnerships", two-way) | no |
| The recorded shared results | What the joint research showed, as recorded | Technology research & experiments; promising results to Generalization & validation (context-map link "promising results", same domain) | no |
| *Proposed.* That the partnership is closed or renewed | Open (entry, open question 6) | Open | no |
| Request for the Management Team's agreement to a research partnership | The partner organisation (no person at the partner), the shared research question and the agenda item it serves, why a partner is needed, the kinds of material that would be shared, and a statement that nothing runs in production (mgmt4-052, settled by consent, 11 December 2026) | Strategy (Management Team), `mgmt:capability/strategic-partnership-planning`; event `tech:event/research-partnership-coordination/partnership-agreement-requested` | no |
| Request for a research agreement with a named partner | The partner organisation, the research question and what would be shared, given to Contract counsel by the Technology researcher (The Board, R-10) | Contract support (Business Support Team); *Proposed:* event `tech:event/research-partnership-coordination/research-agreement-requested` (*Proposed* id) | no |

## Preconditions

1. A research question would benefit from an outside research partner, or a research partner has approached Durion (`tech:journey/research-partnership`, trigger; specification, first scenario).
2. The other party is a university or a member of the research community (context-map row "Universities & research community"; entry, Exceptions). Open: what the research community includes (entry, open question 7).
3. Before anything is shared with the partner, the Management Team has agreed to the partnership and a research agreement exists (Talent Development 11; `tech:journey/research-partnership` puts the agreement in stage 3, before the joint experiments in stage 4). Otherwise sharing stops on `tech.not-ready.research-partnership-not-agreed`. What the research agreement must settle is The Board's P-14 (eight points; bss4-068, 11 December 2026); Contract support writes it to those points, and this capability relies on the signed agreement.
4. For recording shared results: joint experiments with the partner have produced results (`tech:journey/research-partnership`, stages 4 and 5; specification, fifth scenario).
5. For asking the Management Team or Contract support: the partnership is recorded (guarantee 1).

## Guarantees

1. A research partnership that is taken up is recorded with its shared research question, and what the partner brought is recorded in Durion's own terms ("A shared research question is taken up with a research partner").
2. Coordination drafts, negotiates and signs no contract and commits Durion to nothing; a contract with a partner is left to Contract support and to the rules for contract signature ("Coordinating a partnership makes no agreement").
3. Nothing of the joint work runs in production ("Joint work with a research partner runs nothing in production").
4. *Proposed.* Nothing reaches a research partner except through a person holding the Technology researcher role; material prepared with the help of an AI agent is not sent by the agent ("Prepared material reaches a research partner only through a person"). Rests on the graph's candidate mode.
5. When the joint research is completed, the shared results are recorded and promising results are available for generalization and validation ("Shared results are recorded when the joint research is completed").
6. A university that graduates are hired from is not treated as a research partner on that ground: nothing about graduates is taken in or told here, and a request to do so is declined unless a recorded research partnership with that university exists, which then covers only the partnership's own work ("A university graduates are hired from is not a research partner on that ground"; steward survey decision, Experimentation & Innovation 11).
7. For a recorded partnership, the Technology researcher asks Strategy for the Management Team's agreement, naming the partner as an organisation only, and asks Contract support for a research agreement, giving Contract counsel the research question, the partner and what would be shared; the request asks for an answer and decides nothing ("The Management Team's agreement and a research agreement are asked for before anything is shared"; Q-084; mgmt4-052; The Board, R-10 and R-11, 11 December 2026).

Not promised, because nothing recorded supports it: that a partner's people have access to a sandbox (entry, open question 4); how long a partnership runs or how it is closed or renewed (entry, open question 6). Publication of results is a term of the research agreement (P-14, point 5); this capability publishes nothing on its own (`tech.undecided.shared-results-publication-not-defined` stays until a rule says who decides publication on Durion's side).

## Error behaviour

Every code but the last is new and is reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A partnership is to be recorded and there is neither a research question that would benefit from a partner nor an approach by a partner | `tech.not-ready.no-research-question-or-partner-approach` | No partnership is recorded | States the research question (Research agenda setting), or waits for an approach |
| *Proposed.* The other party is not a university or a member of the research community | `tech.declined.not-a-research-partner` | No partnership is recorded | Goes to Technology scouting for a tool to evaluate, or to Component sourcing for a vendor. Open where the party's kind is in doubt (entry, open question 7) |
| Coordination is asked to draft, negotiate or sign a contract, to commit Durion, or to run something in production | `tech.declined.outside-research-partnership-coordination` | Nothing is agreed, signed or run (guarantees 2 and 3) | Goes to Contract support for a contract; runs experiments in the Technical Team's sandboxes |
| Something is to be shared with the partner and the Management Team has not agreed to the partnership, or no research agreement exists | `tech.not-ready.research-partnership-not-agreed` (existing, raised by Graduate intake) | Nothing is shared (precondition 3) | Asks Strategy for the Management Team's agreement and has the research agreement made through Contract support (Talent Development 11; Q-084) |
| Shared results are to be recorded and the joint experiments have produced none | `tech.not-ready.no-joint-results-to-record` | No shared results are recorded | Records results once the experiments have produced them |
| *Proposed.* Shared results are to be published, or shown beyond the partner and the Technical Team | `tech.undecided.shared-results-publication-not-defined` | Nothing is published | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A partner withdraws before the joint research is completed | `tech.withdrawn.research-partner-withdrew` | Open; guarantees 2 and 3 still hold | Open (entry, open question 6) |
| *Proposed.* A partnership is asked about, or something is to be recorded against one, and no such partnership is recorded | `tech.not-found.research-partnership-not-found` | Nothing changes | Records the partnership first, or asks about another |
| A university that graduates are hired from is to be told, or asks, how graduates have fared | `tech.declined.not-a-research-partner` | Nothing about a person is taken in or told (guarantee 6) | Goes to Talent Development, where a university graduates are hired from is handled (Experimentation & Innovation 11) |

`tech.undecided.research-agreement-terms-not-defined` is no longer raised: whether an agreement is needed first is settled (Talent Development 11) and what it must settle is The Board's P-14 (fourth open register, 11 December 2026).

## Rules enforced

- "The Technical Team runs nothing in production" (Technical domain map, purpose and scope decision "Production operations"; restated in point 1 of the sandbox policy, see Links; no team-wide catalog entry): guarantee 3 and the error `tech.declined.outside-research-partnership-coordination`.
- "Contract signature: delegated authority within limits; above the limits, Management Team signature", and Contract support's drafting and negotiating of partner contracts (Business Support domain map; no catalog entry): guarantee 2 and the same error.
- "External parties always connect through an anti-corruption layer" (context-map design rules; no catalog entry): guarantee 1.

The capability is governed_by `tech:policy/tools-development-sandboxes-are-non-production` (point 1) in the graph.

## Related capabilities

Edges to other capabilities of `tech:journey/graduate-intake` only. Report only; proposed.

No edge is reported. The capability leaves stage 4 of the journey unless a recorded research partnership exists (Experimentation & Innovation 11); the graph change is proposed in the survey knock-on notes.

## Links

- Capability entry: [`../capabilities/research-partnership-coordination.md`](../capabilities/research-partnership-coordination.md)
- Specification: [`../specifications/research-partnership-coordination.feature`](../specifications/research-partnership-coordination.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md) (point 1); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (the partnership's records)
- Decisions: Technical domain map, scope decision "Production operations"; Business Support domain map, scope decision "Contract signature"
- Cross-domain contracts it relies on: [`technology-research-experiments-to-strategy-research-partnership-agreement`](technology-research-experiments-to-strategy-research-partnership-agreement.md) and [`technology-research-experiments-to-contract-support-research-agreement`](technology-research-experiments-to-contract-support-research-agreement.md) (both draft, written for the fourth open register, tech4-019). None exists for the external-party row "Universities & research community, research partnerships": everything the row carries is open (open question 4).

## Open questions

1. Settled (Experimentation & Innovation 11; guarantee 6): feedback about graduates is not this capability's; the input and output for it were removed.
2. Strategic alignment: settled (Talent Development 11): a research partnership needs the Management Team's agreement before anything is shared, so `tech.undecided.research-partnership-strategic-alignment` is no longer raised here (open register 2, confirmation point 16). *Decided* (Q-084, confirmed by The Board on 10 December 2026): Strategy agrees it by Management Team consensus (Strategy & Governance 1; not in the board's reserved set), recorded in `mgmt:capability/strategic-partnership-planning`; once agreed, the partnership is run here. The two-way row is drawn in both maps; its cross-domain contract is written (tech4-019) with the request wording and events agreed in mgmt4-052. *Decided* (The Board, R-11, 11 December 2026): the Chief technology officer puts the request to the Management Team and records its answer.
3. The research agreement (entry, open question 3): *decided* (Q-084): a research agreement with a named partner is a partner contract in Contract support, signed within the delegated limit or, above it, by the Management Team; the two-way row is drawn and its cross-domain contract written (tech4-019). *Decided* (The Board, P-14, bss4-068, 11 December 2026): what it must settle, in eight points; `tech.undecided.research-agreement-terms-not-defined` retires. *Decided* (R-10): the Technology researcher contributes the research question, the partner and what would be shared; Contract counsel stays accountable. Point (8), governing law, is settled agreement by agreement; which US state's or Canadian province's law applies is not checked (E-02 parks it).
4. The external-party row "research partnerships" is two-way; what the Technical Team exposes to a partner and requires of one is open in every line, so no cross-domain contract was written for it.
5. Publication, closing, renewal and withdrawal (entry, open questions 5 and 6): the fourth output is open. Publication and Durion's review time are now terms of each research agreement (P-14, point 5), and its term, ending and return or deletion of shared data are too (point 7); who on Durion's side decides publication, and what closing a partnership records here, are still not recorded.
6. Guarantee 4 rests on the graph's candidate mode and mode reason; preconditions 1 and 4 and guarantees 1 and 5 rest on the accepted journey `tech:journey/research-partnership`.
7. This contract no longer raises `tech.undecided.graduate-source-exchange-not-defined`; the request is declined with `tech.declined.not-a-research-partner` (Experimentation & Innovation 11).
8. No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada (entry, Personal data).
