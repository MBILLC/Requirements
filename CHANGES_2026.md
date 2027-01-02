# Requirements library — changes and additions in 2026

This file summarizes what changed in the Modelica **Requirements** library
(package folder [`Requirements/`](Requirements/)) during 2026, with the release of 2 January 2027. The library went from
**0.7.0** (Feb. 2025) to **0.27.0** (2027-01-02) in thirty-one releases.

The full release notes are in the library itself, under
`Requirements.UsersGuide.ReleaseNotes`. The same summary is in the library documentation,
under `Requirements.UsersGuide.ReleaseNotes.Summary2026`. The regression baselines and the
tool-by-tool measurements are kept beside the library (see `Requirements.UsersGuide`).

| Version | Date | Theme |
|---|---|---|
| 0.7.1 | 2026-09-14 | Rename, MSL 4.1.0, runs in Modelon Impact, three-tool comparison, MA-HS-CSV reader |
| 0.8.0 | 2026-09-15 | Four-valued logic (`Undefined` added to `Property`) |
| 0.9.0 | 2026-09-15 | `margin` output on every check block |
| 0.9.1 | 2026-09-15 | Bug fix: CSV reader derivative at the file's last row |
| 0.10.0 | 2026-09-16 | Step-response metrics (overshoot, rise time, settling time, …) |
| 0.11.0 | 2026-09-16 | Eigenvalue checks over a linearization (`LinearAnalysis`) |
| 0.11.1 | 2026-10-16 | Steady-state check example; the verdict printed once in every tool; self-contained documentation |
| 0.12.0 | 2026-10-19 | Violation statistics: how often, how long and how badly a requirement was violated |
| 0.12.1 | 2026-10-19 | Bug fix: `DelayedRising` stayed true after its input fell, when the fall coincided with the end of the duration |
| 0.13.0 | 2026-10-20 | Three check blocks ported from the Modelica Buildings_Requirements library: `WithinBand`, `GreaterEqual`, `StableSignal` |
| 0.13.1 | 2026-10-21 | Bug fix: the CSV reader stopped (every Boolean and Integer column held) at an event due a few ulps after another |
| 0.13.2 | 2026-10-24 | OpenModelica builds and simulates every example; no block computes anything different |
| 0.14.0 | 2026-10-26 | A file chosen at run time: the CSV reader in an exported FMU |
| 0.15.0 | 2026-11-09 | Display units for the quantities of the MSL's connectors: `deg/s`, `l/min`, `kJ/kg`, `g/kg`, `mH`, `mWb`, ... |
| 0.16.0 | 2026-11-09 | Display units for the quantities of the MSL's components: `kOhm`, `uF`, `kV.A`, `kJ/(kg.K)`, `g/cm3`, `mPa.s`, `mT`, `bar/s`, ... |
| 0.17.0 | 2026-11-09 | Phasors: transformations between the polar and the rectangular form, and the wrapped phase difference |
| 0.18.0 | 2026-11-19 | `StableSignal`: the derivative filter's default `Td` 0.1 s (was 1 s), and how to choose it |
| 0.18.1 | 2026-11-19 | Bug fix: `StableSignal`'s moving average wrong in Dymola (a `delay()` in conditional code); every example runs in Dymola 2027x |
| 0.19.0 | 2026-11-30 | The uncertainty band: `During` and the `When` checks report whether a verdict could flip inside the checked value's uncertainty interval |
| 0.20.0 | 2026-11-30 | Eigenvalue checks over a mode table: a modal run's frequencies and damping checked with no state matrix, and an effective-mass filter |
| 0.20.1 | 2026-12-02 | The CSV reader's `rowEvents`: the solver stops at every row, so a check cannot step over a short excursion in a file |
| 0.20.2 | 2026-12-02 | The mode-table example runs in Modelon Impact, and is a regression case in Dymola, OpenModelica and Impact |
| 0.21.0 | 2026-12-03 | Ratios in percent: `Units.NonSI.Percent`, `Units.Conversions.to_percent` and `from_percent` |
| 0.21.1 | 2026-12-03 | Documentation and coding practice: a description string on every class and component, documentation for every class |
| 0.22.0 | 2026-12-04 | Bug fixes from the 0.21.1 review (FFT checks, sliding window, polygon boundary, OpenModelica); two examples renamed, unused classes removed |
| 0.23.0 | 2026-12-04 | A fraction of a region: `ChecksInFixedWindow.RegionFraction` |
| 0.23.1 | 2026-12-17 | A Claude skill for the library: `Resources/skills/requirements-library` |
| 0.24.0 | 2026-12-29 | Tests that check the library against its definitions (package `Testing`), a credibility report, and the fixes of what the tests found |
| 0.25.0 | 2026-12-30 | Rising edges at the start of a phase count; `AfterUntil` refuses simultaneous edges; tests on Modelon Impact |
| 0.26.0 | 2026-12-31 | The FFT blocks use `evaluationTime` in a tool without `terminal()`; the credibility report shows the results of Modelon Impact, beside Dymola's and OpenModelica's |
| 0.27.0 | 2027-01-02 | New package `ControlResponse`; the step-response blocks move there, with a conversion script; a load step on a loop with a standing offset is judged correctly; new blocks for disturbance rejection and reference tracking |

Up to 0.21.1 no release needs a model conversion: each one declares
`conversion(noneFromVersion=...)` for the version before it. One exception: from 0.8.0 on,
code that reads a stored `Property` result has to accept the value 4. 0.22.0 renames two
examples and removes unused classes: models of every earlier release are converted by
`Resources/Scripts/Conversion/ConvertFromRequirements_0.21.1.mos`. 0.23.0 only adds a block:
`conversion(noneFromVersion="0.22.0")`. 0.23.1 changes no Modelica class:
`conversion(noneFromVersion="0.23.0")`. 0.24.0 changes no interface, but its bug fixes can change
verdicts, margins and counts: `conversion(noneFromVersion="0.23.1")`. 0.25.0 changes no interface either, but it counts
a rising edge at the start of a phase and refuses simultaneous edges in `AfterUntil`: `conversion(noneFromVersion="0.24.0")`.
0.26.0 changes no interface; the FFT blocks
now use the inner `printViolations`: `conversion(noneFromVersion="0.25.0")`. 0.27.0 moves two
blocks: models of 0.22.0 to 0.26.0 are converted by
`Resources/Scripts/Conversion/ConvertFromRequirements_0.26.0.mos`, older ones by the script for 0.21.1.

---

## Origin and rename (2026-09-14)

- The library was renamed from `Modelica_Requirements` to **`Requirements`**. It is Model
  Based Innovation LLC's derivative of upstream
  [Modelica_Requirements](https://github.com/modelica-3rdparty/Modelica_Requirements) 0.7.1
  (BSD 3-Clause) and now lives in the public repository
  [MBILLC/Requirements](https://github.com/MBILLC/Requirements).
- The license and the original authors' copyright notices are unchanged.
- The additions serve a **two-run verification** workflow. First the plant is simulated
  on its own and its signals are stored in an MA-HS-CSV file. Then the requirement
  checks run on the stored signals in a second run.

## 0.7.1 — Maintenance and multi-tool support

The release made the library run in Modelon Impact. None of its changes alter
requirement semantics.

- **`uses(Modelica(version="4.1.0"))`**. The library needed no change for MSL 4.1.0.
- **`PrintViolations`** has two new Advanced parameters, `useEvaluationTime` and
  `evaluationTime`. Impact evaluates `terminal()` to `false`, so it never printed the
  verdict. Every example now sets `evaluationTime = StopTime`.
- **`FallingEdgeTerminate`** has a new `delay` parameter (default 0). At a `terminate()`
  instant Impact stores only the pre-event state, so without a delay the final verdict
  was missing from the result.
- **`ChecksInFixedWindow_withFFT` now runs in Impact.** Four separate fixes were needed:
  - The local arrays in `Internal.checkDomain` now have explicit sizes.
  - The FFT sampling start is now explicit: `(condition and not pre(condition)) or (initial() and condition)`.
  - The FFT examples use the new terminate delay.
  - The when-clause chains of `WithinRelativeDomain` and `MaxTotalHarmonicDistortion` were
    replaced by single function calls, `Internal.checkRelativeDomain` and `Internal.checkTHD`.
- **`LogicalFunctions.card*`** reductions are now written over indices, because Impact
  failed to scalarize the element form.
- **No more model instances passed to functions.** `Examples.MotorsWithLosses` and
  `SimplePumpingSystem.CheckPumpingSystem` now build their observation records with
  explicit record constructors.
  - The reason: the record cast `R(m)` allowed by MLS 3.6 §12.6.1 is implemented only by Dymola.
  - `MotorData` and `InertiaData` were made public.
  - `SourceObservation_from_PartialSource` and `Records.PartialSource` were removed.
- **New: `Sources.PartialSignalsFromFile`** reads MA-HS-CSV files: Real, Boolean and
  Integer columns by name, with a time event at every change of a discrete column.
  - It is built on `Internal.CSV` and a header-only C89 reader, `Requirements/Resources/Include/RequirementsCsv.h`.
  - The reader is tested against a Python reader in `Requirements/Resources/C-Sources/test/`.
  - Example: `Examples.Elementary.Sources.SignalsFromFile`.
- **Three tools compared** (68 examples, every `*.y` output):

  | Tool | Simulated | Not simulated |
  |---|---|---|
  | Dymola 2026x | 60 | 8 refused by the license; all run since November 2026 (Dymola 2027x, full license) |
  | OpenModelica 1.27.1 | 48 | 20 don't build (14 sliding-window, 6 FFT); all build since October 2026 |
  | Modelon Impact (Sept. 2026) | 68 | — |

  - Impact vs. Dymola/OpenModelica: all 296 signal checks pass.
  - OpenModelica vs. Dymola: continuous signals agree to better than 1e-4 of their
    range, and discrete signals switch at identical instants.

## 0.8.0 — Four-valued logic

This release changes requirement semantics.

- **`Types.Property = enumeration(Violated, Undecided, Satisfied, Undefined)`**.
  - `Undefined` (value 4) means *not applicable*. `Undecided` now means *applicable but
    not yet decided*.
  - The new value is appended at the end, so the stored values 1–3 stay valid.
  - `Types.Boolean4` is an alias, using CRML's name.
- **`LogicalFunctions`**: new `and4`, `or4`, `not4` (truth tables taken from CRML/ETL),
  `and4All`, `or4All` and `cardUndefined`.
  - `Undefined` is the neutral element of *and* and *or*.
  - `forall3` delegates to `and4All`.
  - `during` and `during3` return `Undefined` while their condition is false.
- **`LogicalBlocks`**: `PropertyAnd`, `PropertyOr` and `PropertyNot` delegate to the new functions.
  - An unconnected `PropertyAnd`/`PropertyOr` now gives `Undefined`.
  - `PropertyToBoolean` has a new `undefined` parameter.
  - `PropertyConstant` and `PropertyTable` accept the fourth value.
- **Every `ChecksInFixedWindow` block outputs `Undefined` while its condition is false.**
  The FFT checks output `Undefined` before their first rising edge and `Undecided` until
  the first FFT is computed.
- **`Verify.Requirement` and `PrintViolations`** still reduce everything to three
  verdicts.
  - They report the new count **`attempts`**: the number of phases in which the property
    was applicable.
  - The log file and the HTML report gain an attempts column.
- **New example `Examples.Elementary.LogicalBlocks.PropertyTable4`** tests all 16 pairs of
  each truth table, plus the laws that hold and the laws that fail.
  - Absorption and distributivity fail wherever `Undefined` is involved.
  - Never simplify `Property` expressions with Boolean rewriting.
- The regression baselines were re-stored on OpenModelica, Dymola and Impact. The only
  differences were Undecided → Undefined.

## 0.9.0 — Margins

- Every check block has a new output **`margin` = robustness / `scale`**.
  - Robustness is the signed distance to the limit; it is ≥ 0 exactly when the check holds.
  - `scale` is the requirement's tolerance (default 1).
  - The connector type is the new **`Interfaces.MarginOutput`** (`unit="1"`).
- `PartialCheck` and the sliding-window partials have two new parameters, `scale` and
  `computeMargin`.
- How each block family gets its robustness:
  - **`During` and `When*`**: from a new input `rho`.
  - **Duration blocks**: from the new output `duration`.
  - **Count blocks**: from the count difference. `countRising` is now an output.
  - **`MaxRisingFrequency`, `WithinDomain`, sliding-window and FFT blocks**: from the
    quantity each block already computes.
- **`LogicalFunctions.marginAnd` and `marginOr`** give the minimum and maximum margin over
  the elements that are not `Undefined`.
- The blocks have no accumulators. The worst margin over a run is taken from the stored
  trajectory.
- **New examples `Examples.Elementary.Margin`**: eight of them, one per block family.
  Each checks the margins against closed-form values and checks the sign invariant.
- No existing output changed. Regression results: OpenModelica 316/316, Dymola 336/336,
  Impact 371/371.

## 0.9.1 — CSV reader fix

- `Internal.CSV.getRealDer` returned 0 at the file's last row. Derived signals therefore
  dropped to 0 at the final stored row, which produced a spurious edge.
- At the last row it now returns the slope of the final segment. Beyond the end of the
  file it still returns 0.
- No stored reference changed.

## 0.10.0 — Step-response metrics

- New block **`SignalAnalysis.StepResponse`** computes the running step-response metrics:
  overshoot, undershoot, rise time, delay time, settling time, steady-state error,
  damping ratio and decay ratio.
  - It detects steps, windows them, and interpolates level crossings between samples.
  - It samples at half-periods. When the sample period equals the result grid,
    OpenModelica's CVODE stalls.
- New block **`ChecksInFixedWindow.StepResponseCheck`** bounds one metric and outputs
  `Property` and `margin`.
- New enumerations `Types.StepTarget` and `Types.StepMetric`.
- New examples `Examples.Elementary.StepResponse` (`SecondOrder`, `Disturbance`), checked
  against closed forms.
- The blocks decide a step-response requirement in the simulation itself. Where the same
  metrics are also evaluated on the stored trajectory after the run, the blocks agree with
  that evaluation to one sampling period.
- **Solver choice:** the millisecond sample events make CVode read the peak about 0.2–0.3 %
  low. The regression lists therefore use dassl on OpenModelica and Radau5ODE on Impact.

## 0.11.0 — Eigenvalue checks over a linearization

- **New package `LinearAnalysis`:**
  - `readStateMatrix` reads the A matrix of a linearization from a MATLAB v4 file. The
    linearization itself is done in whatever tool the user has; the package documentation
    describes the routes.
  - `modes` groups the eigenvalues into modes (conjugate pairs folded, an integrator rule,
    a parasitic cut).
  - **`EigenvalueCheck`** bounds real part, damping, frequency or time constant over every
    mode, with an optional frequency band.
  - **`EigenvaluesWithinRegion`** checks that every eigenvalue lies inside a polygon in the
    (Re, Im) plane.
  - Both blocks output `Property` and `margin`.
- New enumeration `Types.EigenMetric`.
- New example `Examples.Elementary.LinearAnalysis.SecondOrder`, with the data file
  `Requirements/Resources/Data/SecondOrderLinearization.mat`.
- The verdict is printed by `PrintViolations` like that of any other requirement.
- By decision, the frequency-response requirements have no Modelica side.

## 0.11.1 — Steady-state check example, printing fix, documentation

- New example **`Examples.SteadyState.CheckHeatExchanger`**: steady-state requirements of the
  MSL heat exchanger, checked and printed in a plain simulation.
  - Each requirement is written as `during(steady, check)`, so the transient does not count.
  - A separate requirement checks that the run has settled.
- **Bug fix:** `PrintViolations` printed every verdict twice in a tool that evaluates the
  verdict's when-equations twice at the same event (Modelon Impact with
  `useEvaluationTime`). The log file and the summary are now written once. The full Impact
  regression suite passed 488/488 checks afterwards.
- The documentation no longer depends on any external tooling or on one Modelica tool.
  - The relation to the verification framework the library is used in is explained once,
    in the User's Guide.
  - `LinearAnalysis` describes how to linearize and export the state matrix in different
    tools.
- The repository [MBILLC/Requirements](https://github.com/MBILLC/Requirements) is public;
  the User's Guide and the Contact page link to it.

## 0.27.0 — Control response (2027-01-02)

- **New package `ControlResponse`** for requirements on the response of a control loop. The step-response blocks move there:

  | Until 0.26.0 | From 0.27.0 |
  |---|---|
  | `SignalAnalysis.StepResponse` | `ControlResponse.StepResponse.StepResponse` |
  | `ChecksInFixedWindow.StepResponseCheck` | `ControlResponse.StepResponse.StepResponseCheck` |

  A conversion script renames them in a model. Parameters and connectors are unchanged. OpenModelica (1.28) does not rename a class that is
  used through an unqualified import (`import Requirements.SignalAnalysis.*;`), nor links in documentation: change these by hand. Dymola does both.
- The conversion script for 0.21.1 and earlier now also replaces `Types.Event`, removed in 0.22.0, by `Boolean`.
- **Bug fix: `Verify.Requirement` counts the value at the instant of the verdict.** A violation found exactly there, for example by an FFT
  or by a minimum duration missed at the end of the run, was in the output `y` of the block but could be missing from the verdict. The
  value is taken after the event has settled: a violation that the property leaves again within the same event does not count, at any
  instant. Verdicts can change in these two cases. No parameter or connector changes.
- **Bug fix for Modelon Impact: a step of exactly `threshold` was not seen.** Impact compares with a tolerance, so `StepResponse` opened no window
  and the requirement stayed untested. Steps above the threshold, and the default `threshold = 0`, were not affected.
- **Bug fix: a load step on a loop with a standing offset could pass falsely.** With `target = Reference`, a loop without integral
  action rests away from its setpoint. A load that pushed it further away was measured as if the setpoint had stepped, so its deviation
  did not count as overshoot. Example: proportional gain 4, setpoint 1, a load of 2: the deviation grows from 0.2 to 0.6, and a
  bound of 0.25 was reported as satisfied. The block now compares the reference before and after the step. If only `r` stepped, the
  step is a disturbance: the overshoot is the largest deviation from the reference since the step, and a bound in percent is `Undefined`.
- **Verdicts can change** for `target = Reference` when `r` steps, `yRef` does not and the response is away from `yRef` at the step:
  overshoot, and the percent bounds of overshoot, undershoot and steady-state error. All other metrics and all other uses are unchanged.
  This includes a step of a plant input whose response is compared with a constant final value: the distance at the start
  now counts as deviation. Use `target = Stepping`, or a `yRef` that steps with `r`, if that is not meant.
- **Bug fix: a disturbance that moves the response down at its very step was measured with the wrong side.** `StepResponse` took the
  first sample of a disturbance as a deviation upwards, whatever its side, and corrected this only when a later sample deviated at
  least as much. Now the side at the step is that of the deviation there, and a response and its mirror image have the same metrics.
  **Verdicts can change** for a disturbance (the target does not move by a quarter of the largest deviation) whose response falls below
  its target at the sample of the step: with direct feedthrough, or a `samplePeriod` that is coarse for the response. Damping and decay
  ratio missed the first extremum, so their bounds could pass falsely. Undershoot and delay time were too large and could be violated
  falsely; the level crossings and the rise time were affected too. Overshoot, its instant, settling time and steady-state error were
  right, and so is every setpoint step whose response is at that sample less than four times the change away from its target. The fault is in all versions from
  0.10.0, the first one with the block, to 0.26.0.
- **A rise time or a delay time is not applicable to a disturbance.** They count from the change of the target, and a disturbance has none. From rest
  both times were 0, so `StepResponseCheck` reported any bound as satisfied, even if the response never returned. Now the property is
  `Undefined` and the requirement stays untested, as for the bounds in percent. **Verdicts change** from satisfied or violated to untested for
  `metric = RiseTime` and `DelayTime` if only `r` steps and `yRef` does not, or if the response gets four times the change
  or more away from its target before the time is known. Setpoint steps are not affected. Use the recovery time of `DisturbanceResponseCheck`.
- **Bug fix: after a disturbance the level crossings could be found in the wrong direction.** The levels lie between `y0` and the target, but
  `StepResponse` looked for them in the direction of the largest deviation. Once the deviation was four times the one before the step,
  they counted as reached. Now the direction is that of the change `yInf - y0`, and `tLevel1`, `tHalf`, `tLevel2`, `riseTime` and `delayTime`
  are those of the way back. All other outputs, setpoint steps and disturbances from rest are unchanged. The fault is in all versions from 0.10.0 to 0.26.0.
- **Bug fix: after a disturbance a swing could be counted twice, or two swings as one.** When a later swing to the other side became the
  largest, `StepResponse` turned its side but not the sign of the extremum that was open (of two equally large deviations to opposite sides the
  later one gives the side; this is documented now). The swing was then split at the height of the
  earlier one; if it passed that height within one sample, it was merged with the earlier one instead. Now each swing is one extremum, as
  documented, and the undershoot keeps what was seen before the side changed. **Verdicts can change** for a disturbance whose largest
  deviation is not the first one: a growing oscillation, or a small first movement the wrong way. A damping ratio that is negative was 0 or
  a little above it, so a bound of 0 could pass falsely; with merged swings it was 1, so every bound could. A decay ratio was 1 or more
  where there are only two swings, and its bound could be violated falsely. Undershoot was too small if the larger swing came within one
  sample. Peak, settling time, steady-state error and setpoint steps were not affected. The fault is in all versions from 0.10.0 to 0.26.0.
- New output `disturbance` of `StepResponse`.
- **New package `ControlResponse.DisturbanceRejection`** for the deviation from the reference after a disturbance. `DisturbanceResponse`
  computes peak deviation, recovery time, residual deviation and return overshoot, and the peak deviation per unit step of the
  disturbance. `DisturbanceResponseCheck` bounds one of them (`Types.DisturbanceMetric`) and gives a Property and a margin. The
  disturbance is a step of a signal or a rising edge of a Boolean. The window after it must be stated.
  For a step the smallest size that counts must be stated too (`threshold`): a model without it stops with an error.
- If the next disturbance comes before the response is back in its band, the recovery time is `Violated`. If the response was outside
  of its band before the disturbance, the output `outsideAtStart` says so.
- New partial block `Interfaces.PartialResponseWindowCheck`: the decision for one metric in the window after an event.
- New examples `Examples.Elementary.DisturbanceRejection.LoadStep`, a loop that follows its setpoint well and needs 151 s to recover
  from a load, and `LoadConnected`, a disturbance given by an event.
- **New package `ControlResponse.ReferenceTracking`** for a response that follows a moving reference: a setpoint ramp, the speed or
  position of a servo, or a path in two or three dimensions. `TrackingResponse` finds the movements, from a Boolean or from the speed of
  the reference, and computes for each the tracking error, its root mean square, the time lag, the path, speed and orientation error,
  and the overshoot and settling time at the end point. `TrackingResponseCheck` bounds one of them (`Types.TrackingMetric`) and gives a
  Property and a margin.
- The path error is the distance to the reference path, whatever the timing (`PathDistance`). The path is searched from `lookBack` before
  to `lookAhead` after each instant, so the verdict comes `lookAhead` later. A window that is too short only makes the error larger. The
  path error does not notice a response that is late but on its path: state a tracking error or a time lag beside it.
- A late tool still has the last piece of its path to go when the reference stops. With `T_path` the path error is judged for this much
  longer after the end of a movement, or until the next one starts. The default 0 judges the movement only. The verdict comes `T_path` +
  `lookAhead` after the end.
- The angle between two frames is in `OrientationError`.
- Each movement is judged by itself. A movement that is shorter than `settleTime` is not judged.
- New examples in `Examples.Elementary.ReferenceTracking`: `RampLoop`, `ServoSpeed`, `MillingTable`, `DroneGust` and `RobotTool`. The
  two robots are those of the Modelica Standard Library, extended.
- New unit types `Units.NonSI.TemperatureSlope_Kpmin` (heating and cooling rates in K/min) and `Velocity_mmps` (speeds of machine axes in
  mm/s), with the conversions `Units.Conversions.from_Kpmin`, `to_Kpmin`, `from_mmps` and `to_mmps`.
- `Testing` has 721 tests and 71 refusal cases.

---
## 0.26.0 — FFT blocks at a fixed instant, and Modelon Impact in the credibility report

**The FFT blocks now evaluate a partly filled buffer in Modelon Impact too, and the credibility report shows the results of Modelon Impact, the platform on which the library is mainly developed.**

- **FFT blocks** (`WithinAbsoluteDomain`, `WithinRelativeDomain`, `MaxTotalHarmonicDistortion`): when a run ends while the buffer is being
  filled, they evaluate what they have. They waited for `terminal()`, which Impact evaluates to `false`. With `useEvaluationTime = true` in
  the inner `printViolations` they now do it at `evaluationTime`, as the requirement models already did. The default
  (`useEvaluationTime = false`) gives the same results as before.
- **A model with an FFT block now needs a `printViolations` component.** Without one the tool adds a default one, with a message, and it
  writes its log files. The seven examples with FFT blocks have one now.
- Documented, not changed: the result of an FFT at the last instant is in the output `y`, but `Verify.Requirement` takes its verdict from
  the values before that instant, with `terminal()` and with `evaluationTime`.
- `Testing` has 465 tests: six new ones for the evaluation at a fixed instant.
- The report of 0.25.0 had tables for Dymola and OpenModelica only, although all tests also ran on Modelon Impact: the runs there kept only
  whether a test passed. They now also keep how often each check was evaluated, its deviations and the largest one, so every table of
  chapters 3, 5, 6 and 7 covers all three tools.
- Three claims about `terminal()` itself cannot be checked on Impact, which has no such event. The report lists them; Dymola and
  OpenModelica show them. Three new claims cover the evaluation at `evaluationTime`, in all three tools.
- `Testing/Resources/Scripts/run_tests.py` runs the tests on Modelon Impact too. The workflow `regression.yml` does it for the report
  (input `evidence`).
- The counter-test of the refusal cases and the inserted faults (sections 3.9 and 3.10) still ran on Dymola only.

---
## 0.25.0 — Rising edges at the start of a phase, simultaneous edges, tests on Modelon Impact

**The definitions that 0.24.0 had left open are settled, and the tests now also run on Modelon Impact.**
Interfaces and parameters are unchanged. Verdicts, margins and counts can change in the two cases under *Changed behavior*.

### Changed behavior

- **A rising edge at the start of a phase counts.** In `ChecksInFixedWindow.NoRising`, `FixedRising`, `MinRising`, `MaxRising` and
  `BandRising`, a rising edge of `check` at the instant at which `condition` becomes true now belongs to the phase. Before, it was
  not counted, so a limit could be exceeded by one edge without a violation. `MaxRisingFrequency` already worked this way.
  A `check` that is already true at that instant has no rising edge there, and an edge at the instant at which `condition` becomes false does not count.
- **`TimeLocators.AfterUntil` stops with an error when both inputs rise at the same instant.** The output is not defined then; before,
  `u1` silently won. If this can occur, pass the signal that shall act last through `pre()`, for example with
  `Modelica.Blocks.Logical.Pre`. This orders the two edges without a delay in time.
  The example `Examples.Elementary.TimeLocators.AfterUntil` had such a pair of edges at 6 s and now shows this; its result is unchanged.

### Documentation

- **`SignalAnalysis.CrossingMonitoring`** follows the crossings during the simulation, not the state above or below the threshold. A run that starts above
  the threshold gives false until the next upward crossing. The behavior is unchanged; it is now documented and tested.

### Tests and credibility report

- `Testing` has 459 tests and 43 refusal cases: new are the cases above.
- All tests run on Modelon Impact. A release runs every example and every test; a change on the main branch runs the cases it can affect.
- 21 of the refusal cases are models of their own, in `Testing.RefusalCases`, so that Impact can run them. They are invalid on purpose.
- **`delay()` on Modelon Impact.** In a model without any continuous state, Impact's `delay()` returns the value late, by up to one
  output interval. A plant model has states and is not affected, but the two tests of `SignalAnalysis.ApproximateDerivativeWithWindow`
  had none and failed there. They now contain a state that takes no part in the check.
- The families of the credibility report state level CL2, and the library's owner has signed the evidence.

---
## 0.24.0 — Tests against the definitions, credibility report, bug fixes

**Tests that check the library against its definitions, a credibility report, and the fixes of what the tests found**.
Interfaces and parameters are unchanged, but verdicts, margins and counts can change in the cases listed under *Bug fixes*.

### New: the package Testing

The Modelica package `Testing`, at the top level of the library's repository beside `Requirements`, tests
the library. The regression suite compares the examples with stored results, so it shows that something changed; these tests
show whether a result is right.

- 435 tests in 89 suites, one suite per block or function. Each drives one class with known stimuli and compares its outputs
  with values worked out from the documented definition, outside of the library: truth tables, counts, lengths of
  intervals, closed forms. Every test ends with `passed` = true or false; no stored result is needed.
- A suite has a variant for each option and for each condition of the block's decisions (MC/DC, modified
  condition/decision coverage). The coverage is argued from the decision table in the suite's documentation; it was not
  measured on instrumented code.
- 42 refusal cases: an invalid model must stop with the message of the assert that guards against it.
- The suite is tested too: it was run on copies of the library without asserts, and with one fault put in at a time. Tests were
  added for the gaps this showed.
- **Results.** OpenModelica 1.28.0: 435 of 435 tests and 42 of 42 refusal cases pass. Dymola 2027x: 435 of 435 and
  40 of 42; it stops the other two, `FFT_MaximumFrequency` and `FFT_Resolution`, with an error of its own
  before the assert can give its message. The tests have not run on Modelon Impact.

The models are generated from a specification; `Testing/README.md` tells how to run them and how to add a test.

### New: credibility report

- Three notebooks in `Resources/Notebooks` of the repository show, for each of 277 claims about 90 classes, what was
  compared, with what tolerance, and what is not covered. They read the stored results of a test run.
- The claims are stored in the classes as vendor annotations (`__CMP_Evidence`), which Modelica tools ignore. The
  library's owner has not signed the evidence: its families are marked as not evidenced yet.

### Bug fixes

- `ChecksInSlidingWindow.MinRising` and
  `BandRising` give their verdict at the instant
  the first window is complete, also when no edge occurs then. Before, y could stay Undecided.
- In ChecksInSlidingWindow.MinRising, `MaxRising`
  and BandRising, a check that is already true at the start of the simulation no longer counts as a rising edge, as in
  the other blocks.
- `ChecksInFixedWindow.MaxRising` keeps countRising,
  and the margin that follows from it, after the condition phase instead of resetting it to 0.
- `BandDuration` keeps Violated until the end of
  the condition phase, also when check becomes true again after the maximum was exceeded.
- `MinDuration` and BandDuration stop accumulating
  duration when check falls at the exact instant at which the minimum is reached.
- `MaxDuration` and BandDuration report Violated at
  once when check is true with the maximum duration already used up, including durationMax = 0.
- `TimeLocators.Every` gives the correct output in the first
  interval when the simulation does not start at 0.
- `StepResponse` and
  `StepResponseCheck`: from the second step
  on, the peak, undershoot, largest deviation and extrema no longer carry over from the previous step's window.
- StepResponse and StepResponseCheck: the rise time is 0 until the lower level is reached, so dead time no longer counts
  as rise time. A rise time whose upper level, or a delay time whose half change, is not reached when
  the window closes is Violated, and so is a settling time when the signal is outside of the band then.
- `WithinAbsoluteDomain` and
  `WithinRelativeDomain` accept
  limit curves that start above 0 Hz, and the 0.1 % tolerance applies to the amplitudes only.
- FFT amplitudes are corrected for a scaling error in the Modelica Standard Library 4.1.0 (2 % too low at 100 samples),
  so margins close to a limit can change. The total harmonic distortion is not affected.
- `RegionFraction` with all weights zero stops
  with its own message in OpenModelica too, where a division by zero came first. No result changes.

### Regression suite

- The Modelon Impact references of `Margin.FFT` (`fft.margin`) and `Margin.Rising`
  (`maxRising.margin`) are stored again: the fixes changed these two margins, and no other signal of the examples
  that the suite compares.
- OpenModelica 1.28.0 passes 807 of 809 checks (1.27.1: 798). The two left, in `GreaterEqual` and
  `CheckHeatExchanger`, are described in `Resources/ModCheck/README.md`.
- The suite runs on Modelon Impact at every change of the library on the main branch and at every release.

### Library structure and documentation

- The packages of blocks are stored with one class per file. No class path changed.
- The documentation of the fixed classes describes the behaviour above. That of WithinAbsoluteDomain and WithinRelativeDomain
  now states that the check starts at the first frequency point of the limit curve, and gives the right scaledDistance of
  the second examples.

No model conversion is needed: `conversion(noneFromVersion="0.23.1")`.

## 0.23.1 — A Claude skill for the library

- `Resources/skills/requirements-library`: a skill for Claude Code, Anthropic's coding agent, for using the library
  stand-alone: which check block fits the shape of a requirement, how to wire it next to a plant, how to run it and
  how to read the verdict that `Verify.PrintViolations` prints, why a requirement is violated or untested and what its
  margin says. For an agent that iterates a design, and for compliance evidence, it describes the two-run file
  workflow. Its script `scripts/find_examples.py` lists the examples of the library that use a class.
- The skill is a guide: the verdicts stay the Modelica tool's. A verdict printed by the tool is a smoke test, not
  compliance evidence.
- Claude Code does not find a skill inside a library: copy or link the folder into `~/.claude/skills/` (see the
  README).

No Modelica class changed, and no result of any example. No model conversion is needed.

## 0.23.0 — A fraction of a region

[Issue #43](https://github.com/MBILLC/Requirements/issues/43): a new requirement shape, in lock-step with
Chaperone and ChaperoneRequirements.

- `ChecksInFixedWindow.RegionFraction` holds the weighted fraction of `n` places where `checks[i]` holds, at every
  instant, to `fractionMin` .. `fractionMax` (0 and 1 by default). The weights are the places' measures (a
  discretized model's cell volumes, a mesh's tributary volumes or face areas), equal by default. Its `robustness` is
  the distance of `fraction` from the limits it is held to. A limit left at 0 below or 1 above is no limit and
  stays out of the margin. It states requirements such as *the wall temperature shall be at most 600 K over at
  least 95 % of the wall*.
- `Examples.Elementary.ChecksInFixedWindow.RegionFraction`: a rod of ten cells under a travelling hot spot, with
  three requirements (satisfied, violated, satisfied). It is a regression case in the three tools' lists:
  Dymola 2027x's and OpenModelica 1.27.1's references (equal), Dymola's in Impact's composite, 16/16 on Impact.

No existing block changed, and no result of any example. No model conversion is needed.

## 0.22.0 — Bug fixes from the 0.21.1 review

Fixes of [issue #40](https://github.com/MBILLC/Requirements/issues/40):

- `ChecksInFixedWindow_withFFT`: `findBaseFrequency` searches the whole interval around
  `f_base`; `calculateTHD` keeps every harmonic window inside the spectrum and no longer divides
  by a zero base amplitude; the `MaxAmplitude` icon curve is drawn in icon coordinates. The
  results of the examples are unchanged.
- `Internal.SlidingWindow.push` drops the oldest element when the buffer is full.
- `Utilities.isInsidePolygon` / `distancePointToPolygon`: every boundary point is inside.
- `LogicalFunctions.PropertyToBoolean` gains the input `undefined` (default false), like the block.
- `Interfaces.PartialRequirement`: initial equations one per variable, which OpenModelica 1.27.1
  translates without internal errors; in OpenModelica `CheckPumpingSystem` moves slightly after
  about 1280 s (no verdict changes).
- Examples: `CheckAirCircuitSystem` translates in Modelon Impact and OpenModelica; `NbMin` and
  `P_RoClim` are used; `CheckMotorWithLosses` sets `evaluationTime`; the pipe-node texts print
  bar and °C; the documented output of `MainPowerSupplyRequirements` matches a simulation.
- Documentation, typos, unused variables, redundant imports and diagram lines tidied.

**Not backward compatible:** `Examples.Elementary.ChecksInFixedWindow_withFFT.MaxTotalHamonicDistortion1/2`
are renamed `MaxTotalHarmonicDistortion1/2`; `Types.Event`, `Internal.CSV.getRows`,
`getTimeRange` and the FFT functions `set_u`, `prime235Factorization` and `getLastName` are
removed. `Resources/Scripts/Conversion/ConvertFromRequirements_0.21.1.mos` converts models of
every earlier release.

## 0.21.1 — Documentation and coding practice

Every class and every component (parameters, inputs, outputs, variables, protected ones included, and
sub-components) has a description string, and every class has documentation, except the one-line unit types of
`Units.NonSI`, which the package documentation covers. Runnable examples extend `Modelica.Icons.Example`,
functions and records the corresponding `Modelica.Icons` class, every `connect` with diagram positions on both
sides carries a `Line`, and SI types are written `SI.X` with `import SI = Modelica.Units.SI`. Wrong
descriptions and documentation links are corrected. The three binding functions of the examples start with a
lower-case letter (`pipeObservation_from_DynamicPipe`, `tankObservation_from_OpenTank`,
`pumpObservation_from_PrescribedPump`); the library's own functions keep their names. No equation, algorithm or
parameter value changed: every example has the same equations and variables as in 0.21.0 (OpenModelica 1.27.1
`checkModel`). No model conversion: `conversion(noneFromVersion="0.21.0")`.

## 0.21.0 — Ratios in percent

`Units.NonSI.Percent`, `Units.Conversions.to_percent` and `from_percent`, asserted in
`Examples.Elementary.Units.Conversions`: a requirement on a ratio (a mass imbalance, an efficiency) is often written
in percent, and the check compares the ratio (unit 1) with `from_percent` of the value as written. The MSL has no
such conversion. No block changed, and no result of any example. No model conversion:
`conversion(noneFromVersion="0.20.2")`.

## 0.20.2 — The mode-table example runs in Modelon Impact

`Examples.Elementary.LinearAnalysis.ModeTable` built in Dymola 2027x and OpenModelica 1.27.1 but not in Modelon
Impact. The reasons were in the example, none in a block:
- its local function `same` gave its result as a binding of the output, and Impact calls only a function with an
  algorithm section (or an external one);
- its check that the table was read as written called the impure `hasModeColumn` in an equation, and Impact allows
  an impure call in an initial equation only. The check moved there.

The example is now a case in the three regression lists, its 15 blocks' `y` and `margin` stored (Dymola's and
OpenModelica's references, Dymola's in Impact's composite). Each tool passes 30/30 checks; Impact matches Dymola
exactly. No block changed. No model conversion: `conversion(noneFromVersion="0.20.1")`.

## 0.20.1 — The CSV reader stops at every row, on request

`Sources.PartialSignalsFromFile` makes the solver stop only where a Boolean or Integer column changes. A model with
few or slow states could step across a short excursion of a Real column, and a check reading it never saw the limit
crossed. This happened in Modelon Impact on a co-simulation trace: `v <= 10` stayed Satisfied over an excursion to
10.04.

- New parameter `rowEvents` (default `false`). With `true`, every row's time is an event, so a solver sees every
  crossing of a fixed limit in every tool: a Real column has its extremes on rows. The cost is one event per row.
- `Examples.Elementary.Sources.ShortExcursionFromFile` asserts that a 3 ms excursion is caught with row events. With
  `false`, OpenModelica 1.27.1 misses it.
- `Internal.CSV.File`'s constructor and `RequirementsCsv_open` take the new input. With the default, every result
  is unchanged, and no model conversion is needed.

## 0.20.0 — Eigenvalue checks over a mode table

A finite-element modal run, or an experimental modal analysis, gives a mode table: per mode a frequency, often a
damping ratio, and the effective-mass fractions. Until now the eigenvalue blocks read only a state matrix. New in
`LinearAnalysis`:

- `ModeTableCheck`: `EigenvalueCheck`'s predicates over a table's modes. The per-mode functions are the
  state-matrix route's, applied to each mode's eigenvalue `-ζω + jω√(1-ζ²)`, so the margins are identical on the
  same modes.
- `meffMin`, an effective-mass filter. A state matrix cannot carry this.
- `damped = false`, for a table without damping: the frequency predicates are decided, and the damping-dependent
  ones are Undefined, never zero.
- `ModesWithinRegion`, the pole-region predicate over a table.
- `readModeColumn` and `hasModeColumn`, to read a table in plain Modelica; `eigenvaluesOfModes` and
  `stateMatrixOfModes`.

`Examples.Elementary.LinearAnalysis.ModeTable` checks a cantilever's six code_aster modes against the closed forms
and against the state-matrix route. It runs with every assertion holding in Dymola 2027x and OpenModelica 1.27.1.
No existing block changed, and no model conversion is needed.

## 0.19.0 — The uncertainty band

- A checked value with a known uncertainty interval [y − lower, y + upper]: `ChecksInFixedWindow.During`, `WhenRising`, `WhenFalling` and `WhenChanging` extend the new `Interfaces.PartialUncertaintyBand`.
  - Parameter `useUncertainty` (default false).
  - Inputs `rhoLow` and `rhoHigh`: the robustness at the pessimistic and the optimistic end of the interval, exact for comparisons with fixed limits.
  - Output `inBand`: true while the check is decided and `rhoLow < 0 <= rhoHigh`. The When blocks sample it with their decision.
- `LogicalFunctions.bandAnd` and `bandOr`: the band of a combination. A violated conjunction is in band only when no violation is certain; a satisfied one as soon as one element is.
- `y`, `margin` and `Property` are unchanged; the policy for an in-band verdict belongs to the evaluating tool. With `useUncertainty = false` nothing changes.
- `Examples.Uncertainty`: `Levels`, `Ramp`, `WhenRising` and `Fold`, every expected value asserted in closed form. They are in the Dymola and the OpenModelica lists, with references from each tool.
- The full Dymola 2027x suite passes 705/705 checks (95 cases at the 100x rtol spread).
- `Units.Conversions.to_MPa` and `from_MPa`, asserted in `Examples.Elementary.Units.Conversions`: the stresses of finite-element solvers. `Sources.PartialSignalsFromFile` documents how a field solver's KPI series reaches a check.
- `conversion(noneFromVersion="0.18.1")`.

## 0.18.1 — StableSignal's moving average in Dymola

- Bug fix: `StableSignal` took `delay(I, window)` inside an if-expression. Dymola records such a delay only while its branch is active, so the moving average was wrong once the window had filled, and `Examples.Elementary.Margin.StableSignal` failed its own asserts in every Dymola solver. The delay is now an unconditional equation, `I_delayed = delay(I, window)`.
- Dymola 2027x with a full license runs every example. The full Dymola suite passes 649/649 checks (91 cases at the 100x rtol spread). The 20 cases that carried Modelon Impact's reference, among them the 8 the Dymola 2026x license refused, now carry Dymola 2027x's.
- On Modelon Impact the three examples concerned are bit-identical to their stored references.
- `Examples.Elementary.Margin.Gated` and `Margin.StableSignal` now build in OpenModelica 1.27.1: they asserted inside an if-equation within a when-equation, which omc cannot lower (`lowerWhenEqn`). Each assert now carries its own guard, as in the other Margin examples; the checks are the same. omc runs both under dassl.
- `conversion(noneFromVersion="0.18.0")`.

## 0.18.0 — StableSignal's derivative filter

- `StableSignal` approximates du/dt with a first-order filter of time constant `Td`. Its default is now **0.1 s**; it was 1 s, the fixed value of the block's original.
- Why: a filter as long as the window smears every move faster than `Td`, and the check reads the net change rather than the travel. On a level with an inverse response over a 1 s window the block read 0.053 m/s for a travel of 0.109 m/s per second (Chaperone, 2026-11-19): a pass where the signal violated the limit.
- The block's documentation has a new section, *Choosing Td*: at most a tenth of the fastest movement to be counted and a hundredth of the window; the gain `1/sqrt(1 + (w Td)^2)` on a sine; why not smaller than needed (a state the solver resolves, noise passed through).
- Results change for a model that uses `StableSignal` without setting `Td`, and a long run of a slow signal becomes more sensitive to the solver's tolerance. To keep the old results, set `Td = 1`. `Examples.Elementary.ChecksInFixedWindow.StableSignal` does, as the rule gives for its windows of minutes (with the new default its final average moved by 0.26 % at 100 times the rtol, 0.01 % with `Td = 1`): its results and references are unchanged. `conversion(noneFromVersion="0.17.0")`.

## 0.17.0 — Phasors

- The new package `Units.Phasors` transforms a phasor between its two coordinate systems, in both directions:
  - rectangular to polar: `magnitude(re, im)`, `phaseAngle(re, im)` in (-pi, pi];
  - polar to rectangular: `realPart(r, phi)`, `imaginaryPart(r, phi)`;
  - `wrapAngle(phi)` to (-pi, pi], and `phaseDifference(phi1, phi2)`, the wrapped phase angle of one phasor relative to another.
- The magnitude is the one the model carries; the MSL's quasi-static phasors are RMS phasors.
- `Examples.Elementary.Units.Phasors` asserts every function, its agreement with `Modelica.ComplexMath`, and the round trip.
- The functions serve Chaperone's phasor signals. No existing class changed; `conversion(noneFromVersion="0.16.0")`.

## 0.16.0 — Display units for the quantities of the MSL's components

- `Units` gains fifteen non-SI unit types and their `from_`/`to_` conversion functions:
  - electrical: `kOhm`, `MOhm`, `mOhm`; `uF`, `nF`, `pF`; `kV.A`; `kvar`;
  - thermal and fluid properties: `kJ/(kg.K)`, `g/cm3`, `mPa.s`;
  - mechanical: `cm2`, `mm2`;
  - magnetic: `mT`;
  - rates: `bar/s`, the display unit of `SI.PressureSlope`.
- A charge in `A.h` converts through the MSL's own `from_Ah`.
- `Examples.Elementary.Units.Conversions` asserts each factor and round trip.
- The choice follows Chaperone's survey of the units of the MSL's component parameters and variables. No existing class changed; `conversion(noneFromVersion="0.15.0")`.

## 0.15.0 — Display units for the quantities of the MSL's connectors

- `Units` gains nine non-SI unit types and their `from_`/`to_` conversion functions: `deg/s` and `deg/s2`, `l/min` and `m3/h`, `kJ/kg`, `g/kg`, `mH` and `uH`, `mWb`.
- `g/kg` converts to `Modelica.Media.Interfaces.Types.MassFraction` (kg/kg), the type Modelica.Fluid's ports carry.
- `Examples.Elementary.Units.Conversions` asserts each factor and round trip. OpenModelica 1.27.1 simulates it; the Chaperone corpus passes on Modelon Impact with this release.
- No existing class changed; `conversion(noneFromVersion="0.14.0")`.

## 0.14.0 — A file chosen at run time: the CSV reader in an exported FMU

- `Sources.PartialSignalsFromFile` has a new parameter `runTimeFileName`: an absolute path, not evaluated
  (`Evaluate=false`), that replaces `fileName` when it is not empty.
- Why: a tool resolves `fileName` with `loadResource` at translation. Modelon Impact fails the translation when the
  file does not exist yet, and exports a String parameter as a constant. A check model could not be compiled once and
  run on data produced later.
- In an FMU exported by Modelon Impact the new parameter is settable before initialization (FMI 2.0 and 3.0, ME and CS).
- The block's documentation also describes replacing the copy of `fileName` packaged in an FMU's `resources`
  directory, and a header-only placeholder that fails at initialization.
- Bug fix in the example `Examples.Elementary.Sources.SignalsFromFile`: its reader used the time event
  `when {time >= pre(nextTimeEvent), initial()}` that 0.13.1 replaced in the reader; it now uses `when {fileEvent, initial()}`.
- Measured on Modelon Impact (2026-10-26): the full suite passes 649/649 checks (91 cases, 100x rtol spread), the changed example 9/9 with zero deviation; the example's FMU (FMI 2.0 and 3.0, ME and CS) reads another file through `reader.runTimeFileName` in FMPy and PyFMI. Replacing the packaged file works with FMI 2.0 FMUs; Impact's FMI 3.0 FMUs keep the importer's resource path without copying it, so FMPy finds no packaged file there. OpenModelica and Dymola were not run for this release.

## 0.13.2 — OpenModelica builds and simulates every example

- The 21 examples OpenModelica 1.27.1 could not build (the 14 that use a sliding-window block, the 7 that use an FFT
  check) build and simulate in it, with the new and the old frontend.
- `ChecksInSlidingWindow`: the when-clauses that assign the buffer record are in algorithm sections ("No runtime
  support for this record assignment").
- `ChecksInFixedWindow_withFFT.Internal.FFT`: the FFT-computation when-clause is in its algorithm section
  ("lowerWhenEqn: equation not handled").
- No block computes anything different: Dymola 2026x and Modelon Impact pass their full regression suites against the
  stored references, and Impact's trajectories are bit-identical to those before the change on all 91 cases.
  `conversion(noneFromVersion="0.13.1")`.

## 0.13.1 — CSV reader: event rows a few ulps apart

- **The MA-HS-CSV reader** (`Sources.PartialSignalsFromFile`) woke at the file's events on a time event. Due a few ulps
  after another event of the model, OCT dropped it as already past and never retried: every Boolean and Integer column
  held its value for the rest of the run, without an error or a warning (twice in a year of the TIER plant: two rows of
  the file 3.1e-10 s apart, and a timer of the check model 2.3e-8 s before the plant's own timer's row).
- The reader now wakes on `fileEvent` (`clock >= pre(nextTimeEvent)`, `clock` a state equal to `time`): a state event.
  A block extending it reads its Boolean and Integer columns in `when {fileEvent, initial()}`.
- Times within a relative 1e-10 (`Modelica.Blocks.Tables`' tolerance) are one instant: a query a hair before a row is
  at the row, and rows that close are one event group. The file is unchanged.
- The C reader's test checks the new rule against its Python twin, which now lives in Chaperone (`$CHAPERONE_DIR`).

## 0.13.0 — Check blocks from Buildings_Requirements

- Three blocks of LBNL's [Buildings_Requirements](https://github.com/lbl-srg/modelica-buildings-requirements) library are
  ported into `ChecksInFixedWindow`, as check blocks with `Property` and `margin`:
  - `WithinBand`: a Real input within constant limits.
  - `GreaterEqual`: one Real input at least another (a temperature against its set point).
  - `StableSignal`: the moving average of |du/dt| over a window at most a limit; no state events from
    changes of direction.
- Each has a `condition` input and a `delayTime` after each rising edge before the check applies.
- Changes from the originals: check blocks instead of complete requirements; Undefined (not Undecided) while a
  check does not apply; StableSignal's hysteresis a parameter, default 0, so the margin's sign is the verdict; no
  dependency on the Buildings library.
- `MinimumDuration` is not ported: it is `MinDuration(condition = u, check = true)`.
- The originals' validation models are examples now. Run beside the originals in Modelon Impact, all 14
  requirements give the same verdict at 3999 instants each, apart from Undecided → Undefined while inactive.
  `Examples.Elementary.Margin.Gated` and `.StableSignal` assert the margins in closed form. The five examples are
  Impact regression cases.
- The ported code is under the Modelica Buildings library's license (`UsersGuide.BuildingsLicense`, LICENSE).

## 0.12.1 — DelayedRising at coincident events

- **`LogicalBlocks.DelayedRising`** is now `y = u and time >= startTime + duration`. It assigned its output in a
  `when`/`elsewhen` chain; when the input fell at the instant the duration ran out, both branches' conditions became
  true in one event iteration, only the first ran, and the output stayed true until the next rising edge (Modelon
  Impact; the order of the two events decided it). Now it is never true while the input is false.
- `Examples.BackupPowerSupply.MainPowerSupplyRequirements`: R8 is untested on Impact, as documented (it was violated at
  55 s). Its two Impact references were re-stored; the full Impact suite went from 561/563 to 563/563.
- Found by ModCheck's requirements corpus (`TC-SYS-MainPowerSupply`, REQ-8).

## 0.12.0 — Violation statistics

- New block **`Verify.ViolationStatistics`**. From a check's `property` and `margin` it gives:
  - how often the requirement was violated (`nViolations`);
  - for how long in total (`totalDuration`, `violatedFraction`);
  - the longest violation (`longestDuration`, `tLongestStart`);
  - the worst violation and when (`worstMargin`, `tWorst`), also per episode.
- It is meant for long runs such as annual building simulations, where a verdict alone does not say
  enough.
- A violation is a phase with `property = Violated`, so the statistics agree with the verdict.
  `mergeGap` and `minDuration` stop a signal that hovers at its limit from counting as hundreds of
  violations.
- The worst margin is found in one of two ways:
  - The default extends the MSL's `Modelica.Blocks.Math.ContinuousSignalExtrema`, which fires an
    event at every local extremum.
  - A ratchet fires only at a new low, and is cheaper for an oscillating margin: on a year with a
    10-minute ripple it took 31 s against 97 s.
- `Verify.Requirement` and `BooleanRequirement` compute the same statistics when
  `computeStatistics` is set. The statistics are written as a second `Statistics` line in the log
  file and printed by `PrintViolations`.
- The check blocks still have no accumulators. No existing output, log line or regression
  reference changed.
- New examples: `Examples.Elementary.ViolationStatistics`.

---

## Regression baselines

- Case lists generated from the examples' `experiment()` annotations:
  - Dymola 2026x: `regression_cases_requirements.yaml`
  - OpenModelica 1.27.1: `regression_cases_requirements_openmodelica.yaml`
  - Modelon Impact: `Impact/regression_cases_requirements_impact.yaml`
- The Impact list compares against a composite reference: Dymola's results, with
  OpenModelica's filling the gaps. Since 2026-09-15, the 5 cases that neither of those
  tools can run use Impact's own results as reference.
  - The full Impact suite then passed **434/434** with nothing skipped.
- Every new example from 0.8.0–0.11.1 was added as a case. The margin and step-metric
  outputs are stored as references.
- Since 2026-12-04 all three tools are compared with one reference set, stored by Modelon
  Impact. The current case lists (109 cases) and measurements are described in
  `Requirements/Resources/ModCheck/README.md`.
