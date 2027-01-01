# Web applications

Pick a critical journey and a meaningful failure, such as saving, reloading and recovering from a rejected save. Use the existing browser runner or Playwright. Interact by accessible roles, wait for observable state and assert persisted results. Cover service contracts in faster subsystem tests. For interfaces with many possible sequences, add [exploratory testing](../exploration.md).

For [visual comparisons](https://playwright.dev/docs/test-snapshots), pin browser, OS, fonts, viewport, pixel ratio, locale, clock and data. Freeze animation at an intentional frame. Capture only the relevant region. Calibrate tolerances with repeat runs and a deliberate visible change.

Run comparison with updates disabled, including for missing snapshots. Check expected files before and after. Preserve actual and diff images separately. If the environment differs, report that limitation before interpreting pixel noise.
