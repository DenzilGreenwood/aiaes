# SPEC-09 — Dataset and model lifecycle provenance

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Lifecycle  
**Dependencies:** 01, 02, 03, 10

## Scope and contract

Lifecycle coverage includes dataset registration, fingerprint and split, model registration, training/checkpoints, build and evaluation, deployment, inference, encrypted custody and verification. Evidence of lineage does not prove accuracy, fairness or reproducibility. Exact domain bindings and key derivation profiles require further review.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S09-R001

Encrypt sensitive provenance payloads using authenticated encryption and a declared secure key derivation/custody profile; bind a digest of plaintext for authorized verification.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R002

Bind the declared Merkle profile and versioned policy to all applicable lifecycle stages.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R003

Link inference receipts to model and deployment commitments and chain prior receipt commitments.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R004

Require registered dataset commitments before deriving sample provenance; deterministically record sample counts and roots.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R005

Prevent accidental duplicate model invocation or duplicate inference records; test model-wrapper behavior independently.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S09-R006

Bind dataset family/split, assignment digest, randomization and stratification parameters, and sample tree roots using registered domain-separated profiles.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R007

Bind model parameter and architecture roots, hyperparameters, environment, authorized datasets and trainer commitments; verify aggregation lineage.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R008

Bind training metrics, checkpoints, snapshot roots and session root; do not infer fairness, correctness or deterministic reproducibility.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R009

Bind build artifact, SBOM, approval, intended deployment and actual runtime configuration; commit the intended-versus-actual relationship.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R010

Commit release roots and inference batch roots from ordered stage commitments; bind inference receipt and connection hashes.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R011

Require authenticated, structured AAD in new encrypted capsules; reject mismatch without plaintext release; isolate legacy no-AAD evidence.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R012

Apply declared ledger uniqueness and RFC 9162 inclusion verification for provenance proofs.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S09-R013

Retain explicit historical version identifiers for old derivation, domain and identifier formats; never rewrite commitments.

*Status: Historical verification only. Validation: not independently demonstrated in this package.*

### AIAES-S09-R014

Export complete digests, report missing timestamps or evidence rather than placeholders, and persist custody and lineage chains durably.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S09-R015

Keep confidential KDF-derived keys separate from public evidence; derive public IDs only from nonsecret commitments.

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
