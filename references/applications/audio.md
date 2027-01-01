# Audio software

For native, browser and plug-in engines, render a small patch offline. Fix initial state, seed, tempo, transport, sample rate, block size and timed MIDI input. Repeat to establish stability. Compare notes, offsets and controllers, including events crossing buffer boundaries. For audio check finite samples, unexpected clipping, levels, spectral bands and aligned waveforms where useful. Document tolerances per platform and DSP flags.

Change a note or gain to prove the comparator fails. Write actual output separately and verify the original inputs and references remain unchanged. Check under random input that every note started is stopped; see [exploratory testing](../exploration.md). Exercise graph edits, save and reload, UI disconnects, engine messaging, concurrent updates, rate changes and different buffer sizes.

Measure callback deadlines under load separately from instrumentation. For supported C++ targets consider [RealtimeSanitizer](https://clang.llvm.org/docs/RealtimeSanitizer.html) on annotated nonblocking callbacks and separate memory and race checks. For AU or VST3 releases try [pluginval](https://github.com/Tracktion/pluginval) headlessly where supported, then smoke-test discovery, playback and state restoration in representative hosts. Offline tests cannot establish host compatibility.
