# Codebase Health

Find out which regressions your repository actually blocks. Codebase Health is a manually invoked agent skill that audits existing checks, proposes missing safeguards and helps implement approved changes in your own build and CI. The resulting checks run without an agent.

Start with the [standard](references/standard.md) or use the [skill](SKILL.md). It includes TypeScript/JavaScript, C++ and Rust profiles that combine with web and audio checks, and a guide to [exploratory testing](references/exploration.md) with Bombadil. Other stacks need a project-specific mapping.

## Install

Clone and inspect the source. Run the following in a POSIX shell from the directory where you want the checkout.

```sh
git clone https://github.com/lukephills/codebase-health.git
cd codebase-health
```

Choose one destination. These commands create a personal installation and stop if that skill directory exists. For a project installation use the corresponding directory under the project root instead of your home directory.

### Codex

```sh
dest="$HOME/.agents/skills/codebase-health"
mkdir -p "$(dirname "$dest")" && mkdir "$dest" &&
  cp -R SKILL.md agents references "$dest/"
```

In a fresh session in the target repository, use `$codebase-health audit`. The [Codex policy](https://developers.openai.com/codex/skills) disables implicit invocation.

### Claude Code

```sh
dest="$HOME/.claude/skills/codebase-health"
mkdir -p "$(dirname "$dest")" && mkdir "$dest" &&
  cp -R references "$dest/" &&
  awk 'NR == 2 { print "disable-model-invocation: true" } { print }' SKILL.md > "$dest/SKILL.md"
```

Start a fresh session and use `/codebase-health audit`. This adds [Claude Code's manual-only field](https://code.claude.com/docs/en/skills) to the installed copy, keeping the source compatible with the [portable format](https://agentskills.io/specification). Other clients may ignore invocation controls. Check discovery and permissions in your client before use.

## Use

| Arguments | What happens |
| --- | --- |
| `audit` or no arguments | Find existing controls, gaps and evidence without making changes. |
| `init` | Review a proposal before approving any edits or installations. |
| `check fast`, `check full`, `check deep` | Run existing checks and report elapsed time and gaps in coverage. |
| `review` | Inspect current changes or specify a branch or diff. |

For example, ask `$codebase-health audit focus on workspace boundaries`. If a forbidden import passes CI, follow with `$codebase-health init propose a boundary check using the existing linter`. Review the rule, scope and baseline before approving. Expect a demonstration that a forbidden import fails and the corrected fixture passes.

## Verification

On macOS, Codex CLI 0.166.0 and Claude Code 2.1.340 included the workflow in requests with explicit invocation and omitted it for the same task without invocation. This was checked against a local test endpoint. Other versions may differ.

After reviewing the shell commands above, run `ruby tests/validate.rb` from the checkout to check metadata, local links and both installation recipes with a temporary home. The test executes those commands from this README and does not exercise a live model. Tool availability, platform support and application-specific results must be verified in each target. A passing gate covers only what it checks.

[MIT licence](LICENSE)
