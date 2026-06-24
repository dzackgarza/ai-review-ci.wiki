# Versioned QC Doctor Dashboard MVP Spike

This page records the ai-review-ci side of the dashboard MVP. The implementation spike is [ai-review-ci PR #113](https://github.com/dzackgarza/ai-review-ci/pull/113), paired with [github-dashboard PR #13](https://github.com/dzackgarza/github-dashboard/pull/13).

The dashboard-level ambient plan is [GitHub/QC/local-state MVP](https://github.com/dzackgarza/github-dashboard/wiki/GitHub-QC-Local-State-MVP).

## Goal

Expose a versioned, machine-readable QC doctor contract so downstream repositories can declare which ai-review-ci profile/version they use, CI can publish conformance as an automated check, and github-dashboard can display QC health without duplicating QC policy.

## Scope

Included:

- Target-repo manifest.
- Doctor JSON schema.
- Doctor CLI for target repository inspection.
- Effective profile, delegation, workflow, branch-protection, and proof-configuration observations.
- Installer and scaffold integration.
- PR `qc-doctor` gate.
- Target-repo fixture proof.
- Consumer documentation.

Excluded:

- Dashboard UI.
- Local checkout scanning.
- Dashboard-specific fields.
- A project-management database.
- Any fallback path that treats a missing required QC declaration as acceptable.

## Execution Spike

[ai-review-ci PR #113](https://github.com/dzackgarza/ai-review-ci/pull/113) is the dashboard-MVP slice of the broader versioned QC distribution epic [#112](https://github.com/dzackgarza/ai-review-ci/issues/112).

It closes:

- [#114](https://github.com/dzackgarza/ai-review-ci/issues/114): QC manifest and doctor JSON schema.
- [#115](https://github.com/dzackgarza/ai-review-ci/issues/115): doctor observations and status classification.
- [#116](https://github.com/dzackgarza/ai-review-ci/issues/116): install manifest and `qc-doctor` PR gate.
- [#117](https://github.com/dzackgarza/ai-review-ci/issues/117): downstream target fixture proof.
- [#118](https://github.com/dzackgarza/ai-review-ci/issues/118): doctor consumer contract documentation.

It does not complete the full versioned-distribution epic. Release-channel policy, full update workflows, and long-term distribution ergonomics remain owned by [#112](https://github.com/dzackgarza/ai-review-ci/issues/112) unless separately closed by later PRs.

## Dashboard Contract

Dashboard consumers should treat ai-review-ci as the owner of QC semantics.

The dashboard may display:

- declared profile and version/ref;
- effective profile;
- installation state;
- global status;
- findings and remediation text;
- proof requirements;
- invalidation inputs;
- payload source, timestamp, and subject commit.

The dashboard must not infer QC health from file presence, workflow filenames, justfile text, or local policy searches. If no local doctor payload or `qc-doctor` check payload exists, QC health is unverifiable rather than guessed.

## Proof Burdens

The spike is complete only when:

- `ai-review-ci doctor --json` emits the stable contract for target repositories.
- CI publishes a deterministic `qc-doctor` payload for PR consumers.
- Fixture target repositories cover compliant, stale, misconfigured, uninstalled, unverifiable, wrong-profile, wrong-root, and missing-boundary-proof paths.
- Consumer docs explain how dashboards and downstream repos consume the contract without copying QC policy.
