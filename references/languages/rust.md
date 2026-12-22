# Rust

For Cargo workspaces, enumerate members, supported targets, feature combinations and build scripts. Test mutually exclusive features separately.

- **Types and hygiene.** Start with cargo check --workspace --all-targets and selected [Clippy](https://doc.rust-lang.org/clippy/) lints under the pinned toolchain. Apply warning policy to owned code. Exercise an unused binding with warnings denied. Review Result and Option handling, ownership, visibility and unsafe contracts. Confirm [cargo-machete](https://github.com/bnjbvr/cargo-machete) candidates against build, macro and feature use.
- **Architecture.** Use crate dependencies and module privacy. Test a forbidden import. Cargo dependency checks alone cannot detect unwanted coupling inside a crate.
- **Structure.** Use rustfmt check mode and calibrate Clippy too_many_lines and cognitive_complexity on representative functions. Agree distinct file limits for modules and tests. If needed, check physical lines from tracked sources, testing exclusions and an unterminated last line.
- **Runtime and behaviour.** Run cargo test --workspace plus applicable integration and application tests under the supported features. Exercise invalid inputs and cleanup. Consider Miri for compatible unsafe paths on a supported toolchain. Native FFI may need separate integration coverage.
