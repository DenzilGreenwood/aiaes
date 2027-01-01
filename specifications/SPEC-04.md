# SPEC-04 — Identity, authority and human oversight

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Enforcement  
**Dependencies:** 01, 03

## Scope and contract

Identity and approval are not execution authority. A protected receiver validates scope, current authority, separation of duties, freshness and binding. Observation-only evidence does not establish enforcement. Aggregated gate decisions must retain unresolved inspection and review obligations.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S04-R001

Deny by default unless explicit authority and all contextual conditions allow the requested action.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R002

Require active, time-bounded, scoped and appropriately approved privilege elevation for protected operations.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R003

Emit APPROVE, DENY, ESCALATE or INSPECT from applicable gates with an evidence commitment.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R004

Do not allow ESCALATE or INSPECT to authorize execution without required resolution.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R005

Keep policy effects, gate decisions, authorization and evidence triggers semantically distinct; document lossy mappings.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R006

Enforce explicit tenant binding and fail closed if actor tenant identity is missing for a tenant-scoped resource.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R007

Validate policy structure, reject unconfigured gates and fail closed on evaluation errors.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R008

Bind parent commitments and asymmetrically sign gate and review receipts; a hash-only secret is not a public-key signature.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R009

Order severities deterministically LOW < MEDIUM < HIGH < CRITICAL and resolve review evidence identifiers consistently.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S04-R010

Report authority and oversight evidence without claiming legal compliance or certification.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-03](SPEC-03.md) — dependency
