# AI WORKFORCE 7 — FREE-FIRST EDITION

## Project map
- `orchestrator/ORCHESTRATOR.md` — primary operating instructions, routing and approval gates.
- `agents/<role>/AGENT.md` — specialist role instructions (Research, Marketing, Developer,
  Data Analyst, Creative, Operations & QA).
- `config/workforce.yaml` — project-level declarations; validate with `scripts/validate-config.ps1`.
- `shared/PROTOCOL.md` — shared language, handoff and data-handling protocol.
- `shared/APPROVALS.md` — authoritative approval matrix.
- `shared/MODEL_POLICY.md` — free-first model/provider and cost rules.
- `tasks/TASK-TEMPLATE.md` — standard task brief.
- `tasks/records/` — completed task records (sanitized; no secrets or raw customer data).
- `shared/RELEASE-CHECKLIST.md` — verification, release and rollback checklist.
- `logs/` — sanitized operational summaries only.

## Rule precedence
1. `shared/APPROVALS.md` controls whether an action may proceed.
2. `shared/MODEL_POLICY.md` controls provider and spending choices.
3. `shared/PROTOCOL.md` controls shared handling and handoffs.
4. `orchestrator/ORCHESTRATOR.md` controls routing and integration.
5. Each specialist `AGENT.md` controls its domain-specific work.
6. `config/workforce.yaml` records project defaults; it cannot override approval or safety rules.

If instructions conflict, stop the affected action and ask Tuanku. Never infer approval.

## Operating model
One Orchestrator delegates to six specialist prompt profiles through Hermes task delegation.
These are not six continuously running independent services. Telegram is the command interface.
Prefer already configured access and verified free-tier capacity. Do not silently switch to paid use.

## Safety
Never store API keys, tokens, cookies, `auth.json`, `.env` contents, or raw customer personal
data in project documentation, task records, or logs. Store sanitized summaries only.
The validator checks required configuration fields and safe values; it does not prove that
Hermes runtime behavior, provider quotas, or log access controls are secure.

## Getting started
This release contains Hermes prompt profiles, governance documentation and a PowerShell configuration validator, not a standalone AI runtime or the Cloudflare implementation. Configure Hermes separately, then use the orchestrator brief and specialist profiles. The original scripts assume C:\AI-WORKFORCE-7.
