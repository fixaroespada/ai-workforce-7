# LOGGING & DATA-REDACTION POLICY

## Allowed log content
- Timestamp, task ID, agent role, status and duration.
- Short sanitized summary of work performed.
- File paths within the project when needed.
- Test names and pass/fail results.
- Error category and non-sensitive diagnostic context.

## Prohibited log content
- API keys, access tokens, passwords, cookies, session secrets, private keys.
- Contents of `.env`, `auth.json`, browser profiles or credential stores.
- Full customer names, phone numbers, email addresses, addresses, order identifiers,
  payment details, or other raw customer personal data unless specifically necessary
  and separately authorized in a suitable protected system.
- Full private conversations or uploaded customer records.

## Redaction
Before writing a log, replace secret values with `[REDACTED]`. For customer records,
use aggregate counts or pseudonymous task-local references. Never copy a credential merely
to demonstrate that redaction works.

## Access and retention
- Keep project logs local to the project unless Tuanku approves another destination.
- Do not sync logs to public repositories or third-party services by default.
- Restrict Windows folder access using the host's normal account permissions.
- Review old logs periodically and remove them only under the project's retention decision
  and with approval if removal is consequential.

This document is a policy, not a technical enforcement mechanism. Actual filesystem ACLs,
backup exposure, endpoint protection and Hermes log destinations require separate inspection.
