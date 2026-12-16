---
id: pt:catalog/contract/customer-discovery-research
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-discovery-research
graph_nodes: [pt:capability/customer-discovery-research]
sources:
  - pt:catalog/capability/customer-discovery-research
  - pt:catalog/specification/customer-discovery-research
  - pt:catalog/capability/opportunity-assessment
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - pt:rag/research-note-research-participants-consent-and-payments
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-52, P-57, pt3-046 code 7)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-42, C-03)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-057, pt5-058, pt5-064, pt5-083)
---

# Customer discovery research: capability contract

Promises whoever relies on customer research that findings on a customer problem are recorded against a framed research question, come from work with customers a person has done, are found within the published privacy requirements, and are neither a stated need for the roadmap nor a decision about anything. It sits in **Customer feedback & discovery** (Product Team, Customer Experience). `pt:journey/new-product-proposal` uses it at stage 2. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The customer problem to understand | A problem that feedback alone does not explain, or the problems of the customers a new product idea would serve | Customer insight steward (candidate role); Customer feedback & discovery. In a new product proposal the idea comes from New product & ontology proposals. Open: no context-map row carries it (open question 2) | no | always |
| The research question | What the research is to find out | Customer insight steward, with the Product designer (journey stage 1; candidate roles) | no | always, before customers are recruited |
| The published privacy requirements | The requirements every team must meet | Privacy & data protection (Business Support Team). Open: the row lands them in Knowledge acquisition & practitioner research only (open question 1) | no | always |
| A participant's fresh consent to a new use | The participant's fresh, separate consent to a use of research material beyond the safeguards, with a reference to the Consensus facilitator's record of the team's consensus on that use (P-42; open register 5, pt5-058) | Customers (external party); the consensus record from the Consensus facilitator | yes | only for a use beyond the safeguards |
| *Proposed.* What participants said and were observed doing | Research material from interviews, surveys and observation, including who took part | Customers (external party). Open: no external-party row connects Customers to this subdomain (open question 3). Held in Customer feedback & discovery | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The discovery findings | What was found about the customer problem, against the research question | Customer feedback & discovery (Customer need synthesis, same subdomain); *Proposed:* Product designer and Product design & UX (graph edge; Open: no context-map row) | *Proposed:* no, as *Proposed* (problems by kind, no named person); Open (open question 4) |
| Evidence of customer needs for an opportunity assessment | The findings, as evidence beyond the existing product's scope | Customer insight steward, who contributes it to the opportunity assessment (`pt:capability/opportunity-assessment`); New product & ontology proposals draws on it as the evidence of customer needs (steward survey, Product Evolution 9), on the row "Customer feedback & discovery → New product & ontology proposals: Evidence of customer needs" | *Proposed:* no, as *Proposed*; Open |
| *Proposed.* Findings for ontology evidence | The findings, to be turned into ontology evidence | Practitioner researcher (graph edge; candidate role). Open: no context-map row to Knowledge acquisition & practitioner research | no, as *Proposed*; Open |

## Preconditions

1. The team needs to understand a customer problem that feedback alone does not explain, or a new product idea is being assessed (scenario "Findings on a customer problem are available to product design", first Given; scenario "Findings are evidence for an opportunity assessment and decide nothing", first Given; journey triggers).
2. Before customers are recruited: a research question has been framed (scenario "Findings on a customer problem are available to product design", second Given; `pt:journey/customer-discovery-research`, stage 1).

## Guarantees

1. Findings on the customer problem are recorded against the research question and are available to product design ("Findings on a customer problem are available to product design").
2. The findings rest on interviews, surveys or observation with customers that a person holding the accountable role has carried out; *Proposed:* AI assists and does not carry out the research alone (same scenario, When; rests on the candidate mode).
3. Findings are never given as a stated need for the roadmap; a need reaches the roadmap only once it is stated in Customer need synthesis ("Findings are not a need for the roadmap").
4. The research is done within the published privacy requirements, and no draft or unpublished requirement is treated as one ("Customer research is done within the published privacy requirements").
5. Findings supplied for an opportunity assessment are evidence only: they decide nothing about a venture and authorize nothing ("Findings are evidence for an opportunity assessment and decide nothing").
6. Research into a new product idea, including among non-customers, is done here, under the Research privacy safeguards widened to cover it; Marketing, not this capability, studies the new market ("Research for a new product idea sits here, including among non-customers"; steward survey, Product Evolution 9).

7. Every discovery study follows the practitioner research safeguards, and also: taking part is voluntary and never affects the service a customer gets; what is gathered is used for discovery only; the purpose, the recording, who will see the material and how long it is kept are explained before the session; people who are not customers are approached only where that has been agreed; findings name needs, never a person ("Discovery research follows the safeguards"; open register 3, P-57, The Board, 10 December 2026; draft policy content; evidence for part of it: taking part voluntarily, being free to withdraw, and hearing the purpose, the recording and the use of the material first match US federal recording law and Canada's research-ethics policy (TCPS 2), which may not apply to Durion (`pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4). Still needs evidence: state law, Canadian privacy law, and whether these points meet consent rules for non-customers (pt5-083)). "Where that has been agreed" means (open register 4, P-42, The Board, 11 December 2026; draft, needs evidence): the team has agreed by consensus, for that study, who is approached and how; and if a person is reached through a customer, partner or other organisation, that organisation has agreed too. The Customer insight steward brings the request and keeps the record.
8. Session material is kept and masked as follows: recordings are deleted 90 days after the findings are written; masked notes and transcripts are kept 2 years; consent records are kept as long as the material they cover plus 12 months (P-12, which The Board chose over P-52's "as long as the material" on 11 December 2026: open register 4, C-03; P-52 follows P-12). Masked means names, contacts, ids, faces and voices are removed or pseudonymised ("Recordings are deleted 90 days after the findings are written"; open register 3, P-52, draft policy content, needs evidence). A legal hold, where one applies, stops the deletion (Business Support's retention policy). These periods are cited from Records management & retention's schedule entry "Research records" (`bss:catalog/capability/retention-schedule-management`; open register 5, pt5-064 A), not set here.
9. Nobody uses research material beyond the safeguards of guarantee 7 unless the participant has given fresh, separate consent for the new use and the team has agreed the use by consensus, recorded by the Consensus facilitator; the Customer insight steward brings the request and keeps the record, and records the participant's fresh consent beside the first consent, referencing the Consensus facilitator's record, *Proposed:* with `pt:operation/customer-discovery-research/record-new-use-consent` (*Proposal*; open register 5, pt5-058) ("Research material is used beyond the safeguards only with fresh consent and the team's consensus"; open register 4, P-42, draft, needs evidence).

It promises nothing about how many customers took part.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Research is to start or findings are to be recorded and no research question has been framed | `pt.not-ready.research-question-not-framed` | No findings are recorded | Frame the research question |
| *Proposed.* Findings are looked for and none are recorded for the problem or question | `pt.not-found.discovery-findings-not-found` | Nothing is returned as findings | Have the research done, or use what arrived as feedback |
| The findings are asked for as a stated need for the roadmap | `pt.declined.findings-are-not-a-stated-need` | Findings stay findings (guarantee 3) | Take the findings to Customer need synthesis |
| No published privacy requirement covers the matter | `bss.not-found.no-privacy-requirement-published` (Business Support) | See the Business Support cross-domain contract | Raises the need with the Privacy officer |
| A session is to be held, or a recording kept, without the participant told first what guarantee 7 lists, or beyond the periods of guarantee 8; or a non-customer is to be approached without the team's consensus for the study; or research material is to be used beyond the safeguards without the participant's fresh consent and the team's consensus (widened, open register 4, P-42) | `pt.not-permitted.discovery-research-outside-safeguards` (open register 3, P-52 and P-57) | Nothing is recorded, kept, approached or used outside the safeguards | Explains the purpose, recording, viewers and retention first; deletes what is past its period unless a legal hold applies; or has the Customer insight steward bring the approach or the further use to the team, with the participant's fresh consent for a further use |
| *Proposed.* The findings are to go to a subdomain other than Product roadmap & improvement or New product & ontology proposals, and no row carries them (narrowed, open register 3, pt3-046 code 7: the rows "feedback & needs" and "Evidence of customer needs" carry the findings to both Product Evolution subdomains) | `pt.undecided.discovery-findings-handover` | The findings remain available through the contributing roles the graph names; Open: the agreed message | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Too few customers take part, or a participant withdraws | `pt.undecided.research-participation-shortfall-or-withdrawal` | Open | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantee 4 (points 2 and 4 of the policy: every team, accepted as given). The policy states no requirement and no law.
- Guarantees 7 and 8 rest on The Board's answers P-57 and P-52 (open register 3, `FINAL-SET.md` section 4), draft policy content not yet written as a catalog policy entry. P-52's periods govern recordings (90 days) and masked notes (2 years); P-12's 12 months governs other raw material (The Board, K-20, 10 December 2026); P-12 governs consent records (material plus 12 months; The Board, C-03, 11 December 2026). Under open register 5, pt5-064 (option A), these periods are stated in Records management & retention's retention schedule (Business Support Team), not in a Product Team policy entry; this contract cites that entry by id: `bss:catalog/capability/retention-schedule-management`, "Research records". Material kept in the product research repository is disposed of by `pt:operation/usability-testing/dispose-research-material` (Product design & UX; open register 5, pt5-061), after a legal-hold check.
- Guarantee 9 and the meaning of "where agreed" in guarantee 7 rest on The Board's answer P-42 (open register 4, `BOARD-ANSWERS.md`), draft policy content marked "needs evidence" (E row pt4-093).
- No Product Team policy or invariant exists for this capability. Guarantee 3 upholds the split the journey map and context map show (needs for the roadmap come from Customer need synthesis as "feedback & needs"); guarantee 5 upholds the domain map's "The Management Team decides whether to authorize a new venture". Neither has a catalog entry.

## Related capabilities

Edges to capabilities of `pt:journey/new-product-proposal` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer discovery research | parallel_with | Opportunity assessment (`pt:capability/opportunity-assessment`) | Same stage 2, "Assessment of the opportunity". The assessment takes "evidence of customer needs" from the Customer insight steward, but no source says that evidence must come from discovery research and not from feedback already held, so it is not reported as `requires` |
| Customer discovery research | parallel_with | Market and competitor analysis (`pt:capability/market-and-competitor-analysis`) | Same stage 2; no source orders the two |
| Customer discovery research | precedes | Proposed ontology drafting (`pt:capability/proposed-ontology-drafting`) | Stage 2 before stage 3. Mere order |

## Links

- Capability entry: [`../capabilities/customer-discovery-research.md`](../capabilities/customer-discovery-research.md)
- Specification: [`../specifications/customer-discovery-research.feature`](../specifications/customer-discovery-research.feature)
- Rules: [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team)
- Decisions: steward survey, Product Evolution 9; open register 3, P-52 and P-57; open register 4, P-42 and C-03; open register 5, pt5-057, pt5-058 and pt5-064.
- Cross-domain contracts it relies on: none that names this subdomain. The published privacy requirements are exposed by [`privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements`](../../../business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md) (Business Support Team), whose destination is another Product Team subdomain; its open question 1 asks whether it serves every Product Team subdomain. No cross-domain contract was written from this side: no context-map row starts in Customer feedback & discovery and carries the findings.

## Open questions

1. Settled as draft policy content (open register 3, P-57 and P-52, The Board, 10 December 2026): every discovery study follows the practitioner research safeguards plus five points (guarantee 7), and session material is kept and masked as guarantee 8 says; `pt.undecided.customer-research-privacy-safeguards` is no longer raised here. Still open: the privacy requirements' row lands in Knowledge acquisition & practitioner research only, and no law is stated because the RAG holds no source (US federal and the states involved, which are not listed; then Canada; evidence item pt3-087, E-08). P-52 is marked "needs evidence". P-57 is narrowed: evidence for part of it: taking part voluntarily, being free to withdraw, and hearing the purpose, the recording and the use of the material first match US federal recording law and Canada's research-ethics policy (TCPS 2), which may not apply to Durion (`pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4). Still needs evidence: state law, Canadian privacy law, and whether these points meet consent rules for non-customers (pt5-083).
2. The rows "feedback & needs" and "Customer feedback & discovery → New product & ontology proposals: Evidence of customer needs" carry findings to both Product Evolution subdomains. No context-map row carries the findings to Product design & UX or Knowledge acquisition & practitioner research, and none carries a research request into this subdomain (`pt.undecided.discovery-findings-handover`, narrowed, open register 3, pt3-046 code 7).
3. No external-party row connects Customers to Customer feedback & discovery, so the route by which participants are approached is not recorded.
4. Whether the findings may identify a customer or a person. The "no" in the Outputs table is *Proposed*, not decided.
5. Whether research the team starts itself sits in this subdomain at all (entry, open question 1).
6. Whether anyone confirms the findings before they are used (entry, open question 7). Guarantee 2 rests on the candidate mode only.
7. Who agrees that non-customers are approached is settled as draft (open register 4, P-42: the team by consensus, for each study, and any organisation a person is reached through; guarantee 7). Still open: what happens on a shortfall of participants or a withdrawal. How long research material and consent records are kept is settled as draft (guarantee 8; C-03). Settled (open register 5, pt5-057): P-42 settles research with non-customers; `pt.undecided.research-with-non-customers` retires, and the case it covered is raised as `pt.not-permitted.discovery-research-outside-safeguards` (a non-customer approached without the team's consensus for the study). Whether P-42's consent and consensus rule meets consent law for non-customers is not checked (**needs evidence**, pt5-083, formerly E row pt4-093; US federal and the states involved, not listed; Canada federal and provincial).
