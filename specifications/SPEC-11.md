# SPEC-11 — Assurance profiles and verification claims

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Assurance  
**Dependencies:** 03, 07, 10

## Scope and contract

Operational assurance profiles are distinct from implementation conformance. A profile defines applicable capabilities, evidence and limitations; selection alone does not establish satisfaction. Exact capability groupings and control-effectiveness acceptance criteria remain open.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S11-R001

Do not auto-satisfy capabilities from chosen profile; missing or unverified capabilities yield explicit gaps.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S11-R002

Profile results do not certify regulatory or legal compliance.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S11-R003

Report bounded evidence claims, not blanket compliance, safety, authenticity or permanent immutability assertions.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S11-R004

Resolve declared profile identifiers deterministically; reject unknown IDs.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S11-R005

Evaluate required and recommended capability sets separately; disclose gaps and supported claims without replacing missing mandatory controls with a score.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S11-R006

Report deployment scope, dates, limitations and distinct technical conformance, operational posture and legal assessment conclusions.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S11-R007

Require verified evidence references for satisfied technical claims, plus separate operational/control-effectiveness corroboration where required.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-03](SPEC-03.md) — dependency
- [SPEC-07](SPEC-07.md) — dependency
- [SPEC-10](SPEC-10.md) — dependency
