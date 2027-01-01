# SPEC-08 — Adaptive evidence collection and materialization

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Extension  
**Dependencies:** 01, 02, 03, 10

## Scope and contract

Policy selects evidence fidelity, materialization level, lifecycle state and disclosure scope independently. A source commitment c0 = H(canonical original bytes) and a later enriched capsule commitment cC identify distinct content; preserve their relationship without rewriting history. Define and validate permitted state transitions and fidelity triggers; retention and recoverability are separate from immediate materialization.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S08-R001

Enforce a declared, validated evidence lifecycle graph; any claimed historical compatibility profile must declare and preserve its exact state and transition semantics.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R002

Normalize known deny decisions deterministically, enforce full-evidence floor for denial in the tiered profile, evaluate declared triggers and forbid silent escalation downgrade.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R003

Require explicit disclosure authorization and policy-defined external scopes; regulator/auditor requests follow declared priority without overriding applicable law.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R004

Use bounded, explicitly configured durable queues; recover work after restart and reject overflow rather than silently dropping records.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R005

Never claim that hash-only evidence reconstructs lost, unretained or erased data; a commitment alone does not establish real-world existence or trusted time.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R006

Define deterministic entry conditions for every declared fidelity tier, including hash-only, with explicit eligibility restrictions.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R007

Specify triggers, retention, recoverability, state, disclosure and integrity prerequisites; retain necessary input where future reconstruction is required.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R008

Recompute materialized content digests, verify applicable authenticated inclusion and bind to original receipt, policy and source commitments.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R009

Defer or escalate only by additive linked evidence; do not overwrite or backdate original commitments.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R010

Require crash-safe queue acknowledgement after durable commit, idempotent processing and retention of deployment context.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S08-R011

Preserve salts or encrypted recoverable material for re-verification of salted commitments; do not overstate truncated historical commitments.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R012

Bind hold, retention override, restriction and erasure to authorized determinations with scope, purpose, review and disclosure limits; do not infer legal precedence.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R013

Reject unapproved access and external disclosures outside permitted scopes.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R014

Fail closed on unavailable, expired, erased or corrupt sources and record explicit evidence-unavailable or integrity-failure outcomes.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R015

Use the declared interoperable Merkle and leaf encoding profiles, bind policy digest to evidence and isolate historical policies.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R016

Reject or escalate unknown policy outcomes without lowering evidence fidelity.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S08-R017

Distinguish original bytes, commitment, receipt, source, policy, level, materialized capsule, new commitment and disclosure projection; do not substitute newly generated evidence for missing originals.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S08-R018

Report resource metrics including retained source, queues, indexes, cryptographic work, durability, latency and total cost; distinguish microbenchmarks from full-system performance.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-02](SPEC-02.md) — dependency
- [SPEC-03](SPEC-03.md) — dependency
- [SPEC-10](SPEC-10.md) — dependency
