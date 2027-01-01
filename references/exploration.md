# Exploratory testing

Use this where people can reach many states in any order, such as editors, canvases, players and multi-step interfaces. A generator picks random actions and the run checks rules that must always hold. It finds sequences nobody thought to write down. It complements scripted tests, which still own fixed journeys with known results and regressions.

For web and terminal interfaces consider [Bombadil](https://antithesishq.github.io/bombadil/). Its rules are TypeScript and its runs call no AI model. For logic below the interface use the stack's property-based testing library. Either way the seed or recorded trace must allow a replay attempt.

**Write rules, not scripts.** Start with five to ten promises the product already makes: every started note stops, undo then redo restores the document, identifiers stay unique, counts stay within the engine's limit. Cite where each promise comes from. Keep the tool's default checks for uncaught errors and failed requests.

**Give it hands and eyes.** Default actions cover semantic HTML. Canvas controls, drags, held touches and shortcuts need custom actions. Expose a small read-only test probe for state the page does not show. Start from populated data, because random input rarely builds a useful document.

**Prove each rule can fail.** Break a disposable copy, confirm the run reports that rule with a failing exit status, then restore it and confirm recovery. If the break is missed, suspect the spec first. Common causes are an action that never took effect, a timer that later actions keep resetting, and an unrelated action that cleans up the evidence. In Bombadil 0.9.0 a custom action that threw was not reported, so check its effect.

**Measure activity.** No violations means little if nothing happened. Count what the rules depend on, such as notes started, documents edited or screens reached. Fail below an agreed floor. This also catches a spec that an interface change has quietly disabled.

**Schedule it.** Put long runs in the deep tier, nightly or before a release. A run of about 30 seconds in the full tier can show that the spec still works. Random findings should not block an unrelated change. Use local or disposable environments, never production, since actions submit forms and delete data.

**Report without an agent.** A script runs the tool, groups failures by rule so one defect opens one issue, and records the revision, tool version, replay command and trace. Bombadil exits with 2 for a violation and 1 for other errors. Report both, since a stall can be a real defect or the tool's own overhead. Confirm a finding outside the tool before calling it a bug, then add a fixed regression test. Traces and screenshots can contain private data, so review them before attaching them to a public issue.

**Maintain it with the code.** Update the spec when a change adds a kind of interaction or a lasting promise, or when a bug breaks a general rule. Copy, styling and one-off flows need nothing.

**State the limits.** Bombadil drives Chrome, with experimental Firefox support. It does not cover Safari, native hosts, or how something looks or sounds. It is young, so pin the exact version and review upgrades.
