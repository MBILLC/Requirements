# Tool differences and failure signatures

Read from library release 0.25.0: the README ("Tool support" and the change
sections) and the release notes, `Requirements.UsersGuide.ReleaseNotes.Version_x_y_z` (cited
below as "RN x.y.z"). Several entries are bugs fixed in a release: on an older library, the fix
is to update.

Contents: 1. Tool support · 2. Modelon Impact · 3. Dymola · 4. OpenModelica ·
5. Failure signatures.

## 1. Tool support

Every library example builds and simulates in Dymola 2027x, OpenModelica 1.28.0 (and
1.27.1, new and old frontend, since 0.13.2) and Modelon Impact (README, "Tool support"). When a library example
fails in your tool, check the library version first.

## 2. Modelon Impact

| Difference | Effect | What to do | Source |
|---|---|---|---|
| `terminal()` evaluates to false | `PrintViolations` never takes or prints the verdict | `useEvaluationTime = true`, `evaluationTime` = the stop time (Advanced tab). Most examples set `evaluationTime` already; four in `Examples.Elementary` also set `useEvaluationTime = true` | RN 0.7.1 |
| The when-equations that take the verdict are evaluated twice at that instant | Before 0.11.1: every log line written twice, the summary printed twice and counted double ("2 of 6" for three requirements); the satisfaction percentage was right | Library 0.11.1 or later | RN 0.11.1 |
| At a `terminate()` instant only the pre-event state is stored | A verdict taken at the terminating edge is missing from the result | `LogicalBlocks.FallingEdgeTerminate.delay > 0` (Advanced tab); Dymola and OpenModelica need no delay | RN 0.7.1 |
| No access to a model instance in an expression | A model instance passed to a function, or the record cast `R(m)`, does not translate | Build observation records with explicit record constructors (SKILL.md section 4) | RN 0.7.1 |
| A record with parameter components returned by a function is continuous-time | Such a value cannot be used where a parameter is needed | Do not declare the observed values `parameter`; use a `Sources.BooleanExpression` for a limit check, as `Examples.MotorsWithLosses` does | RN 0.7.1 |
| A function is called only when it has an algorithm section (or is external); an impure function may be called in an initial equation, not in an equation | A function that gives its result as a binding of the output, or `LinearAnalysis.hasModeColumn` in an equation, does not translate | Assign the result in an algorithm section; call impure readers in initial equations | RN 0.20.2 |
| `fileName` of `Sources.PartialSignalsFromFile` is resolved when the model is translated | Translation fails when the file does not exist yet, and the path is exported as a constant | `runTimeFileName` (an absolute path, set before initialization; also a parameter of an exported FMU) | RN 0.14.0 |
| A time event due a few ulps after another event is dropped as already past | Before 0.13.1: every Boolean and Integer column of a read file froze for the rest of the run, without an error or a warning | Library 0.13.1 or later; a hand-written reader reads its Boolean and Integer columns in `when {fileEvent, initial()}` | RN 0.13.1, 0.14.0 |
| Order of coincident events | Before 0.12.1: `LogicalBlocks.DelayedRising` stayed true after its input fell at the instant the duration ran out | Library 0.12.1 or later | RN 0.12.1 |
| Many sample events degrade CVode | `ControlResponse.StepResponse.StepResponse` (and `StepResponseCheck`): the peak 0.3 % low under CVode (0.9 % at rtol 1e-4) | Radau5ODE when the peak matters | RN 0.10.0 |
| FMI 3.0 FMUs keep the importer's resource path without copying it | Replacing the file packaged in the FMU's resources does not work in FMPy | `runTimeFileName`, which works with FMI 2.0 and 3.0 | RN 0.14.0 |

## 3. Dymola

| Difference | Effect | What to do | Source |
|---|---|---|---|
| Implements the record cast `R(m)` and accepts a model instance where a record is expected | A model that uses either runs in Dymola only | Explicit record constructors | README, RN 0.7.1 |
| `delay()` in conditional code recorded only while its branch is active | Before 0.18.1: `ChecksInFixedWindow.StableSignal`'s moving average wrong once the window had filled | Library 0.18.1 or later | RN 0.18.1 |
| A license with a model-size limit | Dymola refuses a model with "too complex for the current license"; a limit of that license, not a library error. With a full license Dymola 2027x runs every example | A full license, or another tool | README, RN 0.7.1, 0.18.1 |
| Solver at the regression's rtol 1e-4 | `StepResponse.SecondOrder` and `Margin.StableSignal` trip their own asserts under Cvode | Dassl | RN 0.18.1 |

## 4. OpenModelica

| Difference | Effect | What to do | Source |
|---|---|---|---|
| No runtime support for a record equation with array components in a when-equation | Before 0.13.2: the sliding-window examples did not build, "No runtime support for this record assignment" | Library 0.13.2 or later | RN 0.13.2 |
| Cannot lower an if-equation inside a when-equation | Before 0.13.2: the FFT examples did not build, "lowerWhenEqn: equation not handled". The same message for your own model with an `assert` inside an if-equation within a when-equation | Library 0.13.2 or later; guard each assert: `assert(noEvent(not active or check), ...)` | RN 0.13.2, 0.18.1 |
| Reads `R(m)` as a positional constructor call | Wrong record values | Explicit record constructors | RN 0.7.1 |
| A function whose result is a record with an array component, called with parameter variability | Silently returns zeros | Build the record with its constructor at the call site | RN 0.7.1 |
| `Interfaces.PartialRequirement`'s initial equations | Before 0.22.0: internal errors in translation | Library 0.22.0 or later | RN 0.22.0 |
| CVODE with a sampled block whose period equals the result grid | Stalls on an event and an output point 1e-14 s apart; peak 0.2 % low under cvode | The library's blocks sample at the half-periods; dassl when the peak matters | RN 0.10.0 |
| Solver steps across a short excursion of a file column | `Examples.Elementary.Sources.ShortExcursionFromFile` fails its assertion with `rowEvents = false` | `rowEvents = true` | RN 0.20.1 |
| Regression comparison | In the 0.19.0 measurement 11 of 705 checks failed against their references, in 5 examples (`ChecksInSlidingWindow.MaxDuration`, `SteadyState.CheckHeatExchanger`, `ViolationStatistics.Episodes` and `Gating`, `ChecksInFixedWindow.GreaterEqual`), identically on 0.18.1. OpenModelica 1.28.0 with 0.24.0: 2 of 809, in `GreaterEqual` and `CheckHeatExchanger` | Compare a deviating OpenModelica result of these examples with another tool before you read it as a defect of your model | RN 0.19.0, 0.24.0 |

## 5. Failure signatures

Symptom, cause, fix. Upgrade rows name the first release with the fix.

| Symptom | Cause | Fix | Source |
|---|---|---|---|
| No verdict printed, no log line (Modelon Impact) | `terminal()` is false in Impact | `useEvaluationTime = true`, `evaluationTime` = stop time | RN 0.7.1 |
| No verdict printed (any tool) | The run stopped before `evaluationTime`, or failed; or the requirement has no `Verify.Requirement` | Check the run log; set `evaluationTime` within the run | SKILL.md section 3 |
| Every verdict twice; "2 of 6" for three requirements | Impact, library before 0.11.1 | 0.11.1 | RN 0.11.1 |
| `... warning: buffer of sliding window too small at time = <t> s (results will be for smaller sliding time window)` | More than `Internal.SlidingWindow.nBuffer = 20` changes (or rising edges) in one window. Since 0.22.0 the oldest change is dropped and durations count from there; before, the block kept counting past the buffer | Report that verdict as unreliable, with the time. Advice (follows from the README's "might then not be correct"): `nBuffer` is a constant, so this block cannot decide the requirement reliably at this rate of changes; never change the requirement's window to make it pass | README, RN 0.22.0 |
| A check outside its condition is `Undefined` where it was `Undecided` | Since 0.8.0 `Undefined` means not applicable; the three blocks ported from Buildings_Requirements report `Undefined` where their originals reported `Undecided` | Expected; `Undefined` outside the condition does not by itself make the requirement untested (untested: `Undecided` or `Undefined` all the time, SKILL.md section 3). `StableSignal` is `Undecided` during the first window of each phase | RN 0.8.0, 0.13.0 |
| Code reading a stored `Property` fails on the value 4 | `Undefined` (4) since 0.8.0 | Accept 4 | RN 0.8.0 |
| `StableSignal` passes although the signal moves faster than the limit; or results change after an update to 0.18.0 | The derivative filter `Td` smears every move faster than `Td`; its default is 0.1 s since 0.18.0, 1 s before | `Td` at most a tenth of the fastest movement to be counted and a hundredth of `window` (block documentation, "Choosing Td"); `Td = 1` keeps the old results | RN 0.18.0 |
| `StableSignal` wrong after the first window (Dymola) | `delay()` in conditional code | 0.18.1 | RN 0.18.1 |
| A requirement read from a file stays Satisfied over a short excursion beyond its limit (the margin at an output point inside it is negative) | `rowEvents = false`: the solver stops only where a Boolean or Integer column changes and can step across the excursion | `rowEvents = true` (one event per row; costly on a long file) | RN 0.20.1 |
| Boolean and Integer columns read from a file hold their value for the rest of the run, no error | A time event dropped (reader before 0.13.1, or a hand-written reader on `time >= pre(nextTimeEvent)`) | 0.13.1; read in `when {fileEvent, initial()}` | RN 0.13.1, 0.14.0 |
| Error at initialization when opening the file | A name not in the header, a header name twice, a file with the header row only (no rows), or a numeric field with a space | Fix the file or the name lists; a header-only file fails on purpose | `Sources.PartialSignalsFromFile` documentation |
| Error during the run, when time leaves the file's time range | `extrapolateHold = false` | A file that covers the whole run, or `extrapolateHold = true` (holds the first and last row) | `Sources.PartialSignalsFromFile` documentation |
| Translation fails because the file does not exist yet; or a compiled model or FMU keeps reading the old file | `fileName` resolved at translation | `runTimeFileName` | RN 0.14.0 |
| A derived signal drops to 0 at the file's last row | `Internal.CSV.getRealDer` before 0.9.1 | 0.9.1 | RN 0.9.1 |
| Observation function fails in OpenModelica or Impact; or returns zeros in OpenModelica | Model instance passed, `R(m)` cast, or a record with an array component at parameter variability | Explicit record constructors at the call site | RN 0.7.1 |
| `BackendDAECreate.lowerWhenEqn: equation not handled` (OpenModelica) | An assert in an if-equation inside a when-equation | `assert(noEvent(not active or check), ...)` | RN 0.18.1 |
| A verdict taken at a `FallingEdgeTerminate` edge missing (Impact) | Only the pre-event state stored at `terminate()` | `delay > 0` | RN 0.7.1 |
| `DelayedRising` stays true after its input fell (Impact) | Coincident events, before 0.12.1 | 0.12.1 | RN 0.12.1 |
| The solver reports chattering with `ViolationStatistics` (or `computeStatistics`) | `method = Continuous` with a filter time constant `T` far below the margin's time scale | `T` about a thousandth of the margin's time scale (60 s for a year); default 0.01 s | RN 0.12.0 |
| A long run with statistics is slow | `Continuous` fires a state event at every local extremum of the margin (a year with a 10-minute ripple: 96.7 s against 9.0 s without statistics, measured on Impact) | `method = WorstMarginMethod.Ratchet` (31.1 s there), within `resolution` of the exact worst margin | RN 0.12.0 |
| A step-response peak a few tenths of a percent low | Many sample events degrade CVode | dassl, ida or Radau5ODE | RN 0.10.0 |
| A mode-table check `Undefined` (reported untested) for real part, damping or time constant | `damped = false`: the damping is unknown, never taken as zero | Supply the damping column | RN 0.20.0 |
| A model refers to `MaxTotalHamonicDistortion1`, `Types.Event`, `Internal.CSV.getRows` or `getTimeRange` | Renamed or removed in 0.22.0 | The conversion script `Resources/Scripts/Conversion/ConvertFromRequirements_0.21.1.mos` converts the first two; the two CSV functions have no replacement | RN 0.22.0 |
| A sliding-window `MinRising` or `BandRising` stays `Undecided` after its first window, or a check already true at the start counts as a rising edge | Library before 0.24.0 | 0.24.0 | RN 0.24.0 |
| `BandDuration` returns from `Violated` to another verdict within one `condition` phase; `MaxDuration` or `BandDuration` stays `Satisfied` while `check` is true and the maximum is used up (also with `durationMax = 0`) | Library before 0.24.0 | 0.24.0 | RN 0.24.0 |
| `TimeLocators.Every` wrong in its first interval when the run does not start at 0 | Library before 0.24.0 | 0.24.0 | RN 0.24.0 |
| Step-response metrics of a second step still show the first step's peak; or a rise, delay or settling time that is never completed is not `Violated` when the window closes | Library before 0.24.0 | 0.24.0 | RN 0.24.0 |
| `SignalAnalysis.StepResponse` or `ChecksInFixedWindow.StepResponseCheck` not found | Moved to `ControlResponse.StepResponse` | Convert the model with the library's conversion script, or rename | RN 0.27.0 |
| A load step on a loop with a standing offset: `Overshoot` with `target = Reference` is `Satisfied` although the deviation exceeds the bound | Library before 0.27.0 | 0.27.0; before, check the deviation with `WithinBand` | RN 0.27.0 |
| An FFT check stops with "u out of range" for a limit curve that starts above 0 Hz | Library before 0.24.0 | 0.24.0; nothing is checked below the curve's first frequency | RN 0.24.0 |
| FFT amplitudes and margins differ slightly after an update to 0.24.0 | Before, the amplitudes were too low (2 % at 100 samples), an error of the MSL 4.1.0 that the library now corrects | Expected; a signal just below its limit can now be `Violated` | RN 0.24.0 |
| A count of a fixed-window rising-edge check is one higher after an update to 0.25.0 | A rising edge of `check` at the instant at which `condition` becomes true now counts | Expected | RN 0.25.0 |
| "AfterUntil: u1 and u2 have a rising edge at the same instant" | The output is not defined then | Pass the signal that shall act last through `Modelica.Blocks.Logical.Pre` | RN 0.25.0 |
| `CrossingMonitoring` is false although the signal is above the threshold | It follows crossings during the run; the run started above the threshold | Use the expression `u >= threshold` for the state | RN 0.25.0 |
