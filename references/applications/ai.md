# Applications that use AI models

Use this when a model reads content from outside the team, or can call tools. Assume that content will sometimes take control of the model. Prompts and detection reduce how often. Only limits on what the model can do reduce the harm.

**State the worst case.** Write down what a hijacked model could read, change, send or spend. Remove any ability the task does not need. Be especially wary of combining private data, outside content and a way to send data out.

**Enforce the limits in code.** Keep the model's code behind an import boundary without file, network or process access. Where the model runs inside an agent program, isolate the whole program with the operating system: deny by default, then allow named files, hosts and ports. Fail if the isolation is unavailable.

**Check what is really sent.** Agent programs add their own tools, and updates change them. Pin the version. Run the real program against a stand-in for the model service, and assert the exact list of tools in the request. Settings that claim to disable a tool are not evidence.

**Test the attack, not the model.** Have the stand-in return the worst answer: a forbidden tool, a path outside the allowed set, markup, or output of the wrong shape. Run a hostile program inside the isolation and assert that every attempt is refused. These tests are repeatable and need no account. Judge answer quality separately, on saved examples.

**Treat answers as untrusted input.** Validate them against a schema, escape them on display, and check quotes against their source. Require a person before anything is sent, paid for, run or merged. Keep unreviewed answers out of later prompts.
