# bss-data-management-security: 33 capabilities, 2 flagged

| Id | Kind (1-5) | Source | Proposal |
| --- | --- | --- | --- |
| `bss:capability/policy-non-conformance-handling` | 5 | Business Support domain map, Decisions from review, "How are data classified, and do security policies other than runtime access have an exception route?" (15 December 2026): Security policy & risk decides an exception to any security or privacy policy, using one exception record. The scope text for Security policy & risk says the same. | Wording only, so that the description covers the exception the decision places here. Old: "Records where a team cannot yet meet a security or privacy policy, assesses the risk that leaves open and works out with the team a path to meeting it." New: "Records where a team cannot yet meet a security or privacy policy, assesses the risk that leaves open, decides any exception on the one exception record, and works out with the team a path to meeting the policy." Name, `part_of` and `relates_to` stay as they are. |
| `bss:capability/out-of-hours-security-response` | 5 | Brief, kind 5 ("says who acts instead of what is done"): "Keeps someone reachable…" | Wording only. Old: "Keeps someone reachable outside working hours to receive a security alert or report and start the incident response." New: "Receives security alerts and reports outside working hours and starts triage, so that the incident response is not delayed until working hours." (Triage first follows the Security operations & incident response scope text: an alert or report starts triage, and response starts once triage confirms an incident.) |

Checked and not flagged:
- `vendor-security-requirements` is not a duplicate of `bss:capability/vendor-security-requirements-guidance`. The guidance one explains the requirements, and the vendor check sits here (C-27, C-28).
- `legal-hold-handling` is not a duplicate of `bss:capability/legal-hold-requests`. Legal requests holds, and Records management sets and lifts them.
- `privileged-access-register` sits correctly. Break-glass custody stays in Workplace technology & support (`mgmt:capability/break-glass-access-custody`; domain map, break-glass row), and the register only points to it.
- `security-incident-escalation` agrees with the emergencies row: the Management Team declares an emergency and coordinates it.

No other findings: I consent to the rest.
