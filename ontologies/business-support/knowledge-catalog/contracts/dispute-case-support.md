---
id: bss:catalog/contract/dispute-case-support
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/dispute-case-support
graph_nodes: [bss:capability/dispute-case-support]
sources: [bss:catalog/capability/dispute-case-support, bss:catalog/specification/dispute-case-support, bss:catalog/policy/legal-supports-disputes-run-by-the-management-team, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/who-may-request-a-legal-hold, bss:catalog/contract/legal-hold-handling, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7)", "ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)"]
---

# Dispute case support: capability contract

Promises the Management Team's Disputes & claims, for a dispute or claim it runs, the legal analysis of the third-party expert service, the contract history and the earlier advice that can be found; and promises it that supporting the case runs nothing: no defence is directed, no dispute counsel instructed, no hold placed and nothing settled here. It sits in Regulatory & compliance advisory. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The dispute or claim | That Disputes & claims runs it (opened it, or took a team's referral), and what it concerns | Disputes & claims (Management Team). Open: the context-map row runs out to the Management Team only (open question 1) | Open: yes where a party is a person (entry, open question 5) | always |
| What the case needs | Which analysis, history or earlier advice Disputes & claims asks for | Disputes & claims. Open, as above | Open, as above | always |
| The contract and its negotiation history | The contract the dispute concerns and how it was negotiated | Contract support (graph: "source of the contract and its negotiation history"; same domain). The signed contract itself: Sales & customer contracts (Product Team). Open: no context-map row carries it | Open, as above | when the dispute concerns a contract |
| Earlier advice | Advice the Legal domain gave on the matter before the dispute | The Legal domain. Open: no capability keeps a record of it (open question 2) | Open, as above | when any is found |
| The outside service's legal analysis | The legal analysis for the case, in the service's own terms | External party: the third-party expert service | Open, as above | for the first reading, beside intake, and until Disputes & claims instructs outside counsel; never after (Risk & Compliance 15) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The case question as put to the outside service | The question, with the confidential history the role holder supplies | External party: the third-party expert service | Open (entry, open question 5) |
| The case support | The legal analysis, the contract history and the earlier advice found for the case | Disputes & claims (Management Team), by the context-map row "Legal advice and case support on disputes and litigation" ([cross-domain contract](regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md)). Open: whether any of it goes directly to Disputes & claims' outside counsel | Open, as above |
| The record of what was supplied | What was handed over for the case, and that a person holding a Legal role handed it over | Regulatory & compliance advisory | no |

## Preconditions

1. Disputes & claims runs a dispute or claim: it has opened one, or has taken a team's referral (`bss:journey/dispute-case-support`, trigger; scenario "Disputes & claims has the legal analysis, contract history and earlier advice for the case", Given). Legal's first reading of the matter runs beside intake, so it may start while intake is under way (Risk & Compliance 15; scenario "Legal's first reading runs beside intake").
2. Disputes & claims has said what the case needs (same scenario; *Proposed* shape: no source says how).
3. For legal analysis: the third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
4. To hand over legal analysis: the service has given it, and a person holding the Regulatory advisor role has worked with the service on it (graph, mode reason; scenario "The legal analysis for a case is the third-party expert service's").
5. To hand over contract history: the Contract counsel has supplied the contract and its negotiation history (graph, Contract counsel; first scenario, Given).

## Guarantees

1. Disputes & claims has the legal analysis, the contract history and the earlier advice that was found for the case ("Disputes & claims has the legal analysis, contract history and earlier advice for the case").
2. The legal analysis supplied is the one the third-party expert service gave; where it gave none, none is supplied and none is written in its place ("The legal analysis for a case is the third-party expert service's").
3. Supporting the case runs no dispute: the direction of the case, the instruction of outside counsel for it and its resolution stay the Management Team's, in Disputes & claims; the Legal domain decides nothing in the dispute ("Supporting a case runs no dispute").
4. Case support places no hold and preserves no record itself: preservation is asked of Records management & retention as a legal hold ("The records a case needs are preserved by a legal hold, not by case support").
5. Earlier advice is supplied as found; nothing is stated as complete and nothing is reconstructed (entry, open question 2; *Proposed* shape, no scenario covers it).
6. Nothing goes to the outside service or to Disputes & claims except through a person holding the Regulatory advisor or Contract counsel role (graph, mode reason; *Proposed* shape for the unattended case; no scenario covers it).
7. What was supplied for a case can be read afterwards by the roles that supplied it and by Disputes & claims (Outputs; *Proposed* shape, no scenario covers it).
8. When a team's question about what a contract obliges becomes a dispute and passes whole to Disputes & claims, Contract support's further work on it is given here, as case support, and contract obligation advice on it ends (Legal 7; scenario "A contract-obligation question that became a dispute continues here as case support").
9. Once Disputes & claims has instructed outside counsel, the case rests on counsel's analysis: the Legal domain supplies the contract history and earlier advice, and no case analysis of its own or from the third-party expert service (Risk & Compliance 15; scenario "Once counsel is instructed, Legal supplies history and earlier advice, not the case analysis").
10. The Legal domain's first reading of a matter runs beside Disputes & claims' intake and does not wait for it to finish (Risk & Compliance 15; scenario "Legal's first reading runs beside intake").

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Case support is asked for and Disputes & claims runs no dispute or claim on the matter | `bss.not-ready.no-dispute-or-claim-run` (*new*) | Nothing is assembled as case support (precondition 1) | Takes the matter to Disputes & claims; a team that only wants advice asks for contract obligation advice or a legal constraint explanation |
| It has not been said what the case needs | `bss.not-ready.case-need-not-stated` (*new*) | Nothing is put to the outside service | States what is needed, then asks again |
| The contract or its negotiation history is asked for and cannot be found | `bss.not-found.contract-history-not-found` (*new*) | No history is stated; none is reconstructed | Has the contract retrieved from the team that holds it. Open: what follows when it stays missing |
| Legal analysis is to be handed over and the service has returned none | `bss.not-ready.case-analysis-not-returned` (*new*) | No legal analysis is supplied (guarantee 2) | Waits for the service |
| The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | No analysis is supplied and none is written in its place (guarantee 2). Open: what happens next | Open (open question 5) |
| Anything is to go to the outside service or to Disputes & claims without a person holding the role | `bss.not-permitted.case-support-without-role-holder` (*new*) | Nothing is handed over (guarantee 6) | Puts it before the Regulatory advisor or the Contract counsel |
| This capability is asked to direct the defence, to settle, or to decide anything in the dispute | `bss.declined.dispute-run-in-disputes-claims` (*new*) | Nothing is decided here (guarantee 3) | Takes it to Disputes & claims |
| This capability is asked to instruct counsel for the dispute | `bss.declined.dispute-counsel-instructed-from-disputes-claims` | No counsel is instructed here (guarantee 3) | Takes it to Disputes & claims |
| This capability is asked to place a hold or preserve records itself | `bss.declined.case-records-preserved-by-legal-hold` (*new*) | No hold is placed here (guarantee 4) | A recognised requester asks Records management & retention for a legal hold |
| Case support is looked for and none is recorded for the case | `bss.not-found.no-case-support-recorded` (*new*) | Nothing is changed | Checks which case is meant |
| Earlier advice is asked for as a complete record | `bss.undecided.record-of-earlier-legal-advice` (*new*) | Nothing is stated as all the advice given | Stops and raises the open question (open question 2) |
| Case analysis is asked of the Legal domain after Disputes & claims has instructed outside counsel | Code needed: see the survey knock-on notes for `bss-legal`, Pass 2 (proposed *declined* class; replaces `bss.undecided.case-analysis-service-or-dispute-counsel`) | No case analysis is supplied; the contract history and earlier advice still are (guarantee 9) | Takes the analysis from the outside counsel Disputes & claims instructed |
| The opening of a dispute, what the case needs, the signed contract, or anything for outside counsel is to cross where no context-map row carries it | `bss.undecided.case-support-handover-message` (*new*) | Nothing is reported as handed over on an unrecorded link | Stops and raises the open question (open question 1) |
| The case question or the history would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 5) |
| It must be said whether what is supplied is protected from disclosure, or how it must be handled to stay so | `bss.undecided.case-support-protection-from-disclosure` (*new*) | Nothing is stated as protected | Stops and raises the open question (open question 4); Disputes & claims and its counsel direct the case |

## Rules enforced

- `bss:catalog/policy/legal-supports-disputes-run-by-the-management-team`: precondition 1; guarantee 3.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: preconditions 3 and 4; guarantee 2; the provider-unavailable error.
- `bss:catalog/policy/who-may-request-a-legal-hold`: guarantee 4.
- The graph's mode (AI-assisted, candidate): precondition 4; guarantee 6.
- No external constraint is enforced: no law on litigation, preservation or the protection of legal advice is in the RAG.

## Related capabilities

Edges to capabilities of `mgmt:journey/lawsuit-defence` only. Report only; proposed, not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/dispute-case-support` | parallel_with | `mgmt:capability/lawsuit-and-claim-intake` | They share stage 2, and Legal's first reading runs beside intake (Risk & Compliance 15; guarantee 10). Earlier reported as `requires`; the change is listed for the graph in the survey knock-on notes for `bss-legal` |
| `bss:capability/dispute-case-support` | parallel_with | `mgmt:capability/defence-direction` | Both are used at stage 6, "Direction of the defence"; the support feeds the direction. Whether it is `requires` depends on that capability's contract, written in the same run |
| `bss:capability/dispute-case-support` | parallel_with | `bss:capability/records-production` | Both are used at stage 6; no source orders them |
| `mgmt:capability/outside-counsel-instruction` | precedes | `bss:capability/dispute-case-support` | Stage 5 before the stage 6 use. Once counsel is instructed, the support is history and earlier advice only (guarantee 9) |
| `bss:capability/dispute-case-support` | precedes | `mgmt:capability/dispute-settlement-and-resolution` | Stage 6 before stage 7 |

No edge is reported to `bss:capability/legal-hold-handling`: guarantee 4 keeps preservation out of this capability, and in this journey Disputes & claims asks for the hold at stage 3.

## Links

- Capability entry: [`../capabilities/dispute-case-support.md`](../capabilities/dispute-case-support.md)
- Specification: [`../specifications/dispute-case-support.feature`](../specifications/dispute-case-support.feature)
- Rules: [`../policies/legal-supports-disputes-run-by-the-management-team.md`](../policies/legal-supports-disputes-run-by-the-management-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/who-may-request-a-legal-hold.md`](../policies/who-may-request-a-legal-hold.md)
- Decisions: Business Support domain map, Decisions from review, "Does the Legal domain run disputes and litigation?"; "Which Management subdomain holds disputes and litigation?"; "Is legal advice given in-house or by an outside expert service?"; "Who may request a legal hold?". Management domain map, Decisions from review, "Who owns disputes and litigation ...?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md`](regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md), written in this run.

## Open questions

1. Hand-overs with no context-map row: the opening of a dispute and what the case needs, in from Disputes & claims (the row is one-way); the signed contract in from Sales & customer contracts; anything directly to Disputes & claims' outside counsel (entry, open question 3). Reported, not invented.
2. Where earlier advice is kept; no capability keeps a record of advice Legal has given (entry, open question 2).
3. *Closed by Risk & Compliance 15:* once counsel is instructed, the case rests on counsel's analysis, and the Legal domain supplies history and earlier advice (guarantee 9).
4. Whether what is supplied is protected from disclosure (entry, open question 4): no source in the RAG.
5. What happens when the service cannot deliver, and whether any time limit applies.
6. A case that identifies a person, and a claim by an employee or former employee (entry, open question 5).
7. Whether support goes on until the dispute is resolved, and whether the outcome comes back (entry, open question 9).
