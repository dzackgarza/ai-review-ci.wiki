# QC Design Map

This page is the structured entry point for durable `dzackgarza/ai-review-ci` design material. It separates live global-QC doctrine from implementation plans and design records that explain why the gates are shaped the way they are.

## Doctrine

- [[Global QC and Review Doctrine|Global-QC-and-Review-Doctrine]] states the system invariants: false green is a system failure, user-observable proof is mandatory, QC must be mandatory and precise, and review must converge through stateful evidence.

## Signal Chain And Gates

- [[Global QC Signal Chain and Gating Redesign|Global-QC-Signal-Chain-and-Gating-Redesign]] records the deterministic-vs-review split, gate placement, branch protection expectations, and signal-chain fixes.
- [[Bridge-Burning QC Detectors|Bridge-Burning-QC-Detectors]] records the detector implementation plan for defaults, fallbacks, mocks, skips, language-specific rules, and structural AST checks.

## Policy Metadata And Review Output

- [[Policy and Remediation Index Redesign|Policy-and-Remediation-Index-Redesign]] records the target architecture for vendored policy codes, remediation codes, detector metadata, runtime resolution, renderer separation, and drift enforcement.

## Exceptions And Domain-Specific Design Records

- [[QC Ignore Justifications|QC-Ignore-Justifications]] records why specific global-tool exceptions exist and what alternatives were rejected.
- [[Sage Override Typing Strategy|Sage-Override-Typing-Strategy]] records the mypy-plugin strategy for Sage category methods and rejects explicit-inheritance and per-method suppression approaches.

## Operating Rule

Use the wiki for durable design records and doctrine. Keep active gate configs, checker scripts, hook implementations, templates, and vendored review inputs in the repository because they are executable QC surface, not prose-only documentation.
