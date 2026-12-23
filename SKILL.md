---
name: codebase-health
description: Audit repository quality gates, establish approved native checks, run validation tiers, or review a diff against the Codebase Health Standard. Use only on explicit invocation.
---

# Codebase Health

Treat arguments as a mode followed by optional scope. Default to `audit`. Clarify ambiguous targets before acting. Only `init` can change a repository, and only within the approved proposal.

## Establish scope

1. Read the target's instructions first. Record the working tree state and intended revision. Identify workspaces, entry points, build targets, manifests, lockfiles, generated and external code, CI, test runners and product constraints.
2. Read the [standard](references/standard.md). Combine applicable profiles per component. Load only those needed.
   - [TypeScript and JavaScript](references/languages/typescript.md), [C++](references/languages/cpp.md), [Rust](references/languages/rust.md)
   - [Web](references/applications/web.md), [Audio](references/applications/audio.md)
   - For other stacks, map established native tools to the same requirements. Flag unverified mappings.
3. Trace each relevant gate from local command through authoritative settings to CI enforcement. Check installed versions, actual input sets, thresholds, exceptions, baseline identities and failure propagation. Look for green jobs that skip work.
4. Inspect commands and lifecycle hooks before execution. In read-only modes never install, fix, build in place if it writes, refresh references, or edit files. Use an isolated disposable copy for checks that need outputs when safe and representative. Otherwise report the blocker. Never discard user changes or run untrusted code with secrets.

## Choose one mode

### audit

Inventory existing safeguards and run safe available checks. For each material gap give the affected pillar, scope, severity and impact, evidence, smallest useful remedy and cost. Verify suspected unused code against real entry points. Separate absent controls from controls you could not inspect. Stop after reporting.

### init

Start with the audit. Propose the smallest effective set of changes. Identify commands, files, dependencies, supported versions and licences, budgets and counting conventions, exclusions, legacy findings, rollout, trade-offs and estimated runtime. Verify availability before recommending installs.

Wait for explicit owner approval covering the proposed edits, installations and CI changes. If scope changes, confirm the addition. Reuse native tasks and CI. Link settings from existing instructions only where needed. Keep the harness runnable without this skill.

For a new or empty repository, skip the audit. The owner's request to build it covers the installs, settings and CI it needs. Put the gates in the first change, before most of the code, and list the choices for review with that change. There is no legacy to baseline, so start with every limit enforced and no exceptions.

Run the applicable tiers. In disposable fixtures introduce one representative violation at a time, verify the expected diagnostic and nonzero exit through the entry point, then correct it and verify recovery. Test baseline substitution and growth where relevant. Check reference files stayed unchanged. Remove temporary artifacts, compare the final diff with the starting state and disclose unrelated changes without touching them.

### check [fast|full|deep]

Use the requested tier, defaulting to fast. Treat a documented project tier as authoritative and report gaps separately. Resolve existing equivalents before running. If a tier is missing, identify any safe subset separately. Never call that tier passed.

| Tier | When | Scope |
| --- | --- | --- |
| fast | During edits | Targeted tests, type checks, lightweight lint, size and boundary checks |
| full | Handoff and merge | All mandatory first-party checks including build, dependency analysis, integration, critical flows and applicable golden comparisons |
| deep | Risky changes, scheduled runs and releases | Full plus applicable instrumentation, stress, performance, platform and host suites |

Measure wall time. Include mandatory deep jobs at relevant milestones. Preserve failures even if later commands succeed.

### review [diff or branch]

Use the requested comparison, stating base and head. For a branch use its merge base with the agreed base. Otherwise inspect staged, unstaged and relevant untracked changes. Run safe checks on the reviewed revision. Distinguish existing debt from regressions. Review naming, cohesion, unnecessary changes, duplicate or obsolete prose, test quality and attempts to bypass gates. Give locations and concrete consequences. Leave fixes to the owner.

## Return in conversation

Lead with blockers or the highest-impact finding. List command, scope/platform, elapsed time and status for each check (passed, failed, skipped, unavailable or inapplicable), with reasons and concise evidence. Separate machine results, heuristic candidates and semantic judgement. State remaining uncertainty, next actions and any approval needed. Never assign a score or save a report by default.
