# C++

For native and cross-compiled targets, inspect build configurations, platform defines, generated headers and compilation databases.

- **Types and hygiene.** Apply warnings as errors on owned targets using compiler-specific flags. Check initialisation, const use, narrowing, RAII, ownership and domain types. Run [clang-tidy](https://clang.llvm.org/extra/clang-tidy/) against real compile commands. Probe with an unused local. Include What You Use diagnoses includes. Confirm dead translation units against target lists, registration, exports and linker maps across configurations.
- **Architecture.** Use target visibility and private includes in CMake or equivalent build rules. Test a forbidden include. Check target cycles separately from header recursion.
- **Structure.** Consider clang-tidy readability-function-size and readability-function-cognitive-complexity. Calibrate cognitive complexity independently of cyclomatic thresholds. If native checks cannot enforce file limits, test a small source-list check at the limit and one line over. Possible starting points are 400 physical lines per implementation and 250 per header including blanks and comments. Use clang-format in dry-run mode where adopted.
- **Runtime and behaviour.** Run CTest with no-tests treated as an error or the existing framework. Exercise public workflows and failure cleanup. Instrument compile and link steps for ASan and UBSan where compatible, with fatal findings. Run TSan separately for concurrent paths. Verify toolchain and runtime support on each target.
