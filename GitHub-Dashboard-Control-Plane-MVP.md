# GitHub Dashboard Control-Plane MVP

This page is the public wiki plan for the two-PR dashboard MVP spike. The implementation spike is [github-dashboard PR #13](https://github.com/dzackgarza/github-dashboard/pull/13), paired with [ai-review-ci PR #113](https://github.com/dzackgarza/ai-review-ci/pull/113).

The `github-dashboard` wiki is enabled, but its wiki repository is not initialized yet. Until that repository has a first page, this page is the public wiki anchor for the MVP plan.

## Goal

The dashboard should be a thin projection over GitHub, ai-review-ci, and local checkout state. GitHub remains authoritative for project management. ai-review-ci owns QC diagnosis. Local checkout scanning supplies only state that GitHub cannot observe.

The MVP answers four questions for the configured repository set:

- What GitHub issue tree or PR work is active?
- Which PR claims each issue or subtree?
- What local checkout or worktree can resume that work?
- Is the repo using a current, healthy global QC contract?

## User Stories

- As an operator routing agent work, I can see the active GitHub issue tree and the PR that claims each subtree, so I do not need a second task database.
- As an operator resuming work, I can see the local checkout path, branch, dirty state, ahead/behind state, and matching PR or issue, so I know where an agent can continue.
- As an operator checking readiness, I can see ai-review-ci doctor health from the QC-owned contract, so the dashboard does not reimplement QC policy.
- As an operator doing the final pass, I can see whether a PR is waiting for CI or review, ready for final audit, blocked, active, or locally inconsistent.

## Boundaries

Included:

- Read-only local checkout inventory.
- Remote-to-repo and branch-to-PR mapping.
- ai-review-ci doctor ingestion from a local doctor command or a PR check payload.
- GitHub issue tree, PR closing-link, check, and unresolved review-thread projection.
- Resume packet classification and UI for the MVP questions.

Excluded:

- Dashboard-owned project-management state.
- QC policy reimplementation.
- Agent lease enforcement.
- Write orchestration.
- Human-attention workflows beyond final audit and readiness display.

## Dashboard Execution Spike

[github-dashboard PR #13](https://github.com/dzackgarza/github-dashboard/pull/13) is the dashboard implementation spike for this plan.

It closes:

- [#15](https://github.com/dzackgarza/github-dashboard/issues/15): read-only local checkout inventory.
- [#16](https://github.com/dzackgarza/github-dashboard/issues/16): ai-review-ci doctor health ingestion.
- [#17](https://github.com/dzackgarza/github-dashboard/issues/17): active GitHub work graph.
- [#18](https://github.com/dzackgarza/github-dashboard/issues/18): resume packet classification and UI.
- [#19](https://github.com/dzackgarza/github-dashboard/issues/19): real app and fixture proof.

It references but does not close broader local filesystem and review-thread work: [#11](https://github.com/dzackgarza/github-dashboard/issues/11), [#3](https://github.com/dzackgarza/github-dashboard/issues/3), [#12](https://github.com/dzackgarza/github-dashboard/issues/12), and [#4](https://github.com/dzackgarza/github-dashboard/issues/4).

## QC Companion Spike

[ai-review-ci PR #113](https://github.com/dzackgarza/ai-review-ci/pull/113) is the QC contract spike that makes dashboard QC health a projection rather than a dashboard-owned inference.

It closes:

- [#114](https://github.com/dzackgarza/ai-review-ci/issues/114): QC manifest and doctor JSON schema.
- [#115](https://github.com/dzackgarza/ai-review-ci/issues/115): doctor observations and status classification.
- [#116](https://github.com/dzackgarza/ai-review-ci/issues/116): install manifest and `qc-doctor` PR gate.
- [#117](https://github.com/dzackgarza/ai-review-ci/issues/117): downstream target fixture proof.
- [#118](https://github.com/dzackgarza/ai-review-ci/issues/118): doctor consumer contract documentation.

The QC-specific design page is [[Versioned QC Doctor Dashboard MVP Spike|Versioned-QC-Doctor-Dashboard-MVP-Spike]].

## Proof Burdens

The MVP is complete only when the execution spike proves these boundaries:

- Local checkout state comes from read-only git inspection of configured roots.
- GitHub project state comes from live GitHub issue, PR, check, and review-thread surfaces.
- QC health comes from ai-review-ci doctor output or the `qc-doctor` check payload.
- The real app renders the MVP projection through the normal user-visible UI.
