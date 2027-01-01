# Codebase Health Standard

Apply these requirements to maintained first-party code. Retain existing rules that meet or exceed them. Surface gaps for a decision. Each repository owns its enforcement through versioned settings, tests, tasks and CI that run without an agent.

## 1. Code hygiene

Detect unused files, imports, exports, functions and dependencies. Verify candidates against public APIs, runtime discovery, build inputs, generated consumers, optional features and platform entry points before removing confirmed dead code. Retire obsolete paths, commented implementations, experiments and compatibility layers once their obligations end.

Look for existing code, standard facilities and installed packages before adding a dependency. Require a concrete benefit. Consolidate duplicate logic when it shares a reason to change and the result is easier to understand. Similar syntax alone is weak evidence.

## 2. Architecture

Identify the intended dependency direction and responsibility of each module. Enforce boundaries with import rules, dependency analysis, package visibility or build constraints. Prohibit first-party cycles where analysis is meaningful. Specify the graph being checked and distinguish harmless references from runtime or build dependencies.

Keep interfaces explicit and responsibilities cohesive. Watch for central objects that know every subsystem, unrelated utility collections, leaked implementation details and speculative layers. Obtain owner approval for significant boundary changes.

## 3. Type safety

Use the strongest practical compiler and type checks for the stack. Fail on approved first-party compiler and lint diagnostics. Isolate generated and vendor policies. Express domain distinctions, ownership and error handling clearly, allowing idiomatic inference. Validate external data before trusting it. Treat unsafe casts, unchecked conversions, unconstrained dynamic values and suppressed errors as exceptional.

## 4. Complexity and structure

Enforce hard per-file limits for maintained source by language and file kind. Keep existing limits. Where absent, agree limits using representative modules. Define line counting, including blanks, comments and the final unterminated line. Scope exclusions precisely to generated output, vendor code, assets, fixture data or required boilerplate. Enforce meaningful function-size and complexity budgets using a named metric.

Split by responsibility. Reject numbered fragments, needless wrappers, dense one-liners and indirection introduced to evade limits. Prefer the simplest complete solution. Track total source size, file and dependency counts, duplication and complexity trends to guide investigation. Growth alone does not establish a defect.

## 5. Information hygiene

Use accurate domain names, types, small interfaces and straightforward control flow. Familiar short names can be clear in a local context. Avoid wrappers whose only purpose is to hide a comment.

Keep comments that convey otherwise invisible constraints, such as ownership across threads, external limitations, derivations or deliberate trade-offs. Preserve legal notices and meaningful public or safety contracts. Remove narration, arbitrary section labels, stale tasks and accounts of completed fixes. Length and density can suggest review but cannot determine value.

Implementation describes actual behaviour. Requirements and behavioural tests define intent. Link to the types, schemas, manifests and settings that own facts. Generate derived references where helpful. Maintain one canonical home for each requirement, active constraint, rationale, external fact, operating procedure and open decision. Avoid file tours and repeated agent notes.

When closing work, preserve unique current information before retiring plans, stale decisions and reports. Retain required records, release notes, legal material and useful rationale. Leave history in version control without rewriting it. Automate link integrity, freshness, budgets, counts and mechanical patterns. Review naming, duplication of meaning and relevance semantically.

## 6. Runtime safety

Exercise failure paths and check resource lifetimes, memory, concurrency, undefined behaviour and security boundaries where applicable. Match instrumentation to supported platforms and keep incompatible jobs separate. Test stress, real-time constraints and performance budgets when the product depends on them. Instrumentation only observes executed paths.

## 7. Behavioural verification

Assert observable contracts, including errors. Prioritise integration and subsystem tests with useful diagnostics and end-to-end tests for critical workflows. Use focused unit tests for algorithms, edge cases and regressions. Reproduce a bug with a failing test before fixing it when practical. Avoid excessive mocks, implementation coupling and quotas for tests or coverage.

Where many action sequences are possible, state the properties that must always hold and explore them with generated input. Prove each property can fail, and measure that runs reach the states it checks.

Control seeds, fixtures, clocks and environments. Track flakes and expose skips. Measure duration and schedule expensive suites at appropriate milestones. Choose small meaningful visual, audio or event references where output matters. Establish tolerances and environment before comparison. Keep actual output separate. Require intentional, explained and reviewed reference changes.

## 8. Validation integrity

Give hard checks repeatable exit statuses or machine-readable outcomes. Pin compatible local and CI tools where feasible. Make mandatory failures block acceptance, including new type errors, prohibited cycles, boundary breaches, confirmed dead files, lint failures and relevant test regressions. Surface failed, skipped, unavailable and inapplicable checks separately. Passing evidence covers only the checked properties.

Never hide failures by relaxing strictness, changing inputs, budgets or scope, expanding ignores, suppressing diagnostics, disabling tests or refreshing expectations. Require narrow, justified, visible approval for exceptions and increases. Record the constraint beside its authoritative setting and give temporary exceptions a removal condition.

For legacy debt, review a machine-readable baseline. Identify each finding by rule, path and stable symbol or contextual fingerprint. Preserve multiplicity. Fail on any unmatched current finding even if another disappeared. Remove resolved entries and reject stale allowances. For oversized files enforce each approved ceiling until compliant, lowering it as debt shrinks. Review moves and fingerprint changes explicitly.
