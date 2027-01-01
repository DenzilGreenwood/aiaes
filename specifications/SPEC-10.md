# SPEC-10 — Evidence preservation, retention and privacy

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Core  
**Dependencies:** 01, 02, 03

## Scope and contract

Storage contracts require persistence, integrity and recovery rather than a particular database or infrastructure provider. A write-once/read-many or append-only claim must state adversary and privileges in scope. Evidence of erasure is bounded by documented key destruction, copies and access scope. Legal decisions are outside the technical protocol.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S10-R001

Reject duplicate record IDs and demonstrate durable atomic persistence under declared storage and concurrency conditions, not vendor-specific database settings.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R002

Verify signed evidence on retrieval and audit; index by relevant references and persist content and indexes atomically.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R003

Suspend automated disposal or erasure of held evidence pending authorized determination under applicable rules.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R004

Use declared versioned RFC 8785 canonicalization for new append-only records; isolate historical formats.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R005

Distinguish operational collection and protected preservation custody, with explicit trust and access boundaries.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R006

Reconstruct ordered persisted leaves after restart and detect divergence between committed records and Merkle roots.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R007

Distinguish application-level append-only checks from infrastructure immutability and independent anchoring; document clock and privileged access limits.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R008

Validate storage paths and keys, use crash-safe atomic writes and synchronize index updates.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S10-R009

Resolve verification keys from trusted registries, never embedded key alone; use constant-time tag comparison.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R010

Reject unsafe object deserialization across trust boundaries; use validated portable metadata serialization.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R011

Avoid raw sensitive data in immutable logs; encrypt recoverable payloads using scoped keys and evaluate residual metadata leakage.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R012

Document authorized hold, restriction, retention override or erasure with authority, justification, scope, review/expiry, disclosure limits.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R013

For authorized cryptographic erasure, destroy all relevant key copies/wrappers, preserve a signed non-sensitive tombstone and historical root, and report evidence unavailable; assess remaining copies.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S10-R014

Persist consent grants, withdrawals, expiry and applicable retention events durably with evidence of authority and version.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-02](SPEC-02.md) — dependency
- [SPEC-03](SPEC-03.md) — dependency
