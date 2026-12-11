---
id: tech:rag/research-note-least-privilege-for-ai-agent-tools
kind: research-note
status: draft
owner: TBD
reviewed: 2026-12-11
journeys: []
---

> **Evidence, not policy.** A research note by the research librarian (evidence pass of the fifth open register, 11 December 2026). It is Durion's own summary: no source text is stored, every source is linked. It decides nothing. US federal, California and Canada federal only; **other states and provinces are not covered** (E-03 parks them). Each finding carries a mark: **[R]** page read again on 11 December 2026 through a fetch summary; **[C]** carried from the research files of the third and fourth open registers (`open-register-3/round-1/research-evidence.md`, `open-register-4/round-1/research-librarian.md`) and not read again; **[S]** known only from a search summary, page text not read. Check the wording against the source before a rule relies on it.

# Least privilege for AI-agent tools (OWASP, NIST AC-6)

Applies to: Technical Team (AI Agent Engineering, permission-mapping standard). Rows covered: tech4-094 (P-79). Licence: the OWASP page read names no licence of its own (see the licence check in `reviews/open-register-5/EVIDENCE-PASS.md`), so this note is a summary with a link, not a copy.

## Findings

1. **[R] OWASP, LLM06 Excessive Agency, prevention list.** Give the agent only the tools it needs (minimise extensions). Build each tool with only the operations it needs, not open-ended ones such as arbitrary shell access (minimise functionality). Grant downstream access at the lowest level, running under the user's own identity and not a broad service account (minimise permissions). Have a person confirm high-impact actions (human approval). Check authorisation in the downstream systems, not by trusting the model (complete mediation). Source 1.
2. Read from context, these support rules 1-4 of the permission-mapping standard: a tool only for a permitted operation, exactly that permission, approval kept, and no agent tool where "no agent" is set.
3. **[S] NIST SP 800-53 AC-6 (least privilege): allow only the accesses users, and processes acting for them, need for assigned tasks.** Enhancements cover security functions, privileged accounts and review of privileges. This would support rule 6 (no widening) and option B's test. Final Rev. 5.1 wording not read. Source 2.
4. **No source found** for carrying the personal-data flag (rule 5).

## Sources

1. OWASP, LLM06:2025 Excessive Agency, https://owasp.org/www-project-top-10-for-large-language-model-applications/2_0_vulns/LLM06_ExcessiveAgency.html (the page redirects to owasp.github.io; the text was read there, checked 2026-12-11).
2. NIST SP 800-53 Rev. 5, https://csrc.nist.gov/CSRC/media/Projects/risk-management/800-53%20Downloads/800-53r5/SP_800-53_v5_1-derived-OSCAL.pdf
