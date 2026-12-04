# RELEASE & ROLLBACK CHECKLIST

## Before change
- [ ] State objective, scope, owner and affected files/services.
- [ ] Confirm approval if the change crosses an approval gate.
- [ ] Inspect current state and preserve a recoverable copy of affected files.
- [ ] Check secrets and customer data are not included in the change.
- [ ] Identify a verification test and a rollback method.

## Verification
- [ ] Validate `config/workforce.yaml`.
- [ ] Run relevant tests and record exact results.
- [ ] Review output for unsupported claims, privacy leaks and policy risks.
- [ ] Confirm no paid provider or service was activated unexpectedly.
- [ ] Confirm no unrelated files/configurations changed.

## Release
- [ ] Summarize what changed and why.
- [ ] List test evidence, limitations and unresolved risks.
- [ ] Obtain explicit Tuanku approval before production deployment or external action.
- [ ] Release only the approved scope.

## Rollback
- [ ] Stop the affected operation if a material issue appears.
- [ ] Restore the preserved prior version or revert the specific patch.
- [ ] Re-run verification.
- [ ] Record outcome and remaining risk.
- [ ] Do not delete evidence or logs needed for incident review.
