# TypeScript and JavaScript

For Node, browser and mixed workspaces, inspect each package's exports, scripts, framework conventions and effective project references.

- **Types and runtime.** Run the existing build or local compiler against each intended project. Inspect [compiler options](https://www.typescriptlang.org/tsconfig/) including strict mode, unchecked indexes, exact optional properties, unused locals and parameters, returns, overrides and switch fallthrough. For JavaScript consider checked JSDoc or incremental checkJs. Use [typed lint](https://typescript-eslint.io/users/configs/) where project information is available to catch unsafe assertions, unjustified any, ignored errors and floating promises. Validate network and storage inputs with existing schemas.
- **Hygiene.** Configure [Knip](https://knip.dev/) per workspace with public, framework, test, worker and dynamic entry points. Trace a reported export to consumers before deletion. Compiler unused-local diagnostics miss whole orphan files.
- **Architecture.** Use existing restricted-import rules or [dependency-cruiser](https://github.com/sverweij/dependency-cruiser) with error severity. Resolve aliases and workspace links. Test an illegal edge and a runtime cycle separately from type-only imports.
- **Structure.** If no policy exists, propose ESLint max-lines at 300, max-lines-per-function at 60 including blanks and comments, and classic complexity at 15. Pin parser and lint versions. Use the existing formatter in check mode.
- **Behaviour.** Run the package runner against a malformed input and a critical successful transaction. Add the web profile for UI flows. Verify full discovery includes packages outside the changed set.
