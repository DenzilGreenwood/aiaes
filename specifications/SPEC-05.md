# SPEC-05 — Consequential action authorization and execution

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Enforcement  
**Dependencies:** 01, 03, 04

## Scope and contract

Where required, evaluate policy, obtain necessary approvals, durably preserve signed pre-action proof, issue and verify authorization, atomically commit intent and consume single-use authority, dispatch, record the outcome, and reconcile. Observation-only implementations cannot claim enforcement. Alternate execution paths, credential isolation, revocation, concurrency and crash recovery require verification. Exact token and proof bindings remain open.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S05-R001

When required, generate, sign and durably preserve the pre-action proof before authorization issuance and any external side effect.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R002

Pre-action manifests contain only information available before execution; prohibit post-action outcome or provider IDs in them.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R003

Sign a short-lived request-bound authorization covering actor, action, resource, receiver, parameters/request hashes, policy, decision, workflow/session, validity, nonce and proof/receipt references.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R004

Before consuming a nonce or dispatching, verify trusted issuer, signature, approval, revocation, time validity and all request bindings.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R005

If a proof is required, presented or referenced, verify canonicalization, trusted signature, pre-action-only semantics, bindings and persistence before execution.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R006

Atomically consume the single-use nonce, check idempotency conflicts and durably commit intent before dispatch; no specific database implementation is required.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R007

Keep downstream credentials isolated from requesting agents and exclude them from responses.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R008

If dispatch outcome is ambiguous record OUTCOME_UNKNOWN, prevent blind automatic retries and preserve evidence for reconciliation.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R009

Permit token-only execution only under explicitly authorized policy when no proof is required or referenced.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R010

Require a cryptographic content commitment to pre-action proof; identifier-only references are insufficient.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R011

Verify every proof referenced by signed authorization regardless of optional-proof configuration.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S05-R012

Define a versioned authorization token with separate signed proof ID, content digest, digest algorithm, domain and version; historical combined bindings remain verify-only.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-03](SPEC-03.md) — dependency
- [SPEC-04](SPEC-04.md) — dependency
