# Policy Alignment Gate

## Why this exists

This repo enforces a burned-bridge / fail-loud policy: required work fails loudly, and no
fallback, runtime default, optional core-state, swallowed error, or partial-success path may
make failed work look successful. The policy is not advisory — it is the product.

The recurring threat is not malice; it is **priors**. Agents (and people) reflexively *want*
fail-soft slop accepted. An empty-array default "feels" reasonable. A `try/catch` that logs
and continues "feels" defensive. A noisy detector "feels" like it should be quieted. Every one
of those instincts points at a policy violation. An agent that picks up an issue or draft PR
without the policy in front of it — and without a forcing function to prove alignment — will
regress the codebase toward slop while believing it is helping.

## The load-bearing example: PR #143

Issue #120 correctly reported that the `POLICY.RUNTIME_DEFAULT` semgrep rules matched every
`||` / `??`, including idiomatic boolean guards — genuinely noisy, and reward-hackable (the
cheapest way to clear the gate is to delete the operator, not the fallback).

PR #143 "fixed" it by **allowing empty-literal fallbacks** — `?? ""`, `?? []`, `?? {}`,
`|| ""` — as "owned-boundary normalization," and shipped a fixture suite asserting they no
longer fire. It merged. It was then reopened (#120, #130) with the correction:

> Empty literals are not domain states; they are ambiguous containers that can mean missing
> input, failed fetch, parse failure, unavailable context, no result, or intentional absence.
> Treating them as valid owned-boundary normalization converts a true `POLICY.RUNTIME_DEFAULT`
> / `POLICY.FAIL_OPEN` finding into scanner silence.

Two properties make this the worst class of regression:

1. It was a change to the **QC tooling itself**. The reviewer cannot catch a change that
   weakens the reviewer — the backstop is blind to it.
2. It **blessed the fail-open pattern for every downstream consumer** of the vendored rules,
   not just one file.

The correct precision fix narrows by **position** (exclude genuine boolean/control-flow uses),
**never by value**. No fallback value — `""`, `[]`, `{}`, `null`, `false`, `0` — is ever
reclassified as safe.

## The gate

Because the reviewer backstop can be the thing under change, alignment must be proven as part
of the **definition of done** for the work, not left to CI. Every PR carries a tiered gate
(enforced via the PR template and `AGENTS.md` → *Policy Alignment Gate*):

- **Tier 0 (every PR):** load the vendored policy, name the `POLICY.*` codes in play, and
  affirm no "Invalid local fix" was introduced — explicitly including empty/falsy-literal
  fallbacks.
- **Tier 1 (PRs touching `tool-configs/`, `reviews/`, detectors, QC `justfiles/`):** ship an
  adversarial regression-lock — a `ruleid` fixture proving each previously-flagged banned
  pattern **still fires** — plus an explicit statement that no `POLICY.*` was weakened.

## Canonical source and ownership

The policy travels with the repo, vendored and sha256-pinned, so remote agents (Codex, Jules,
cloud runs) that lack the author's global skills still have the contract:

- `reviews/vendor/policy-index/SKILL.md`, `reviews/vendor/policy-index/references/policies.md`
- `reviews/vendor/reviewing-llm-code-references/bridge-burning-red-flags.md`

Policy **content** is owned upstream at [`dzackgarza/ai`](https://github.com/dzackgarza/ai).
Changing what a policy *says* is an upstream edit re-vendored via `just sync-policy-index`; the
vendored files are hash-pinned (`tests/test_policy_index.py`), so a local edit fails the pin
and is clobbered. Implementers load the vendored copy to *check* alignment; the upstream repo
is where policy *changes* are authored.

## Related

- `AGENTS.md` → **Policy Alignment Gate** (in-repo enforcement copy agents read)
- `AGENTS.md` → **Review Guidelines** → Evidence Expectations (reviewer-side counterpart)
- `.github/pull_request_template.md` (the per-PR checklist that inherits this gate)
- [[Global QC and Review Doctrine|Global-QC-and-Review-Doctrine]] — "add or repair the gate that would have crossed the missed boundary"
- [[Bridge-Burning QC Detectors|Bridge-Burning-QC-Detectors]] — the detector implementation this gate protects
