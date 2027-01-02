# Block map: from the shape of a requirement to the class

Read from the Modelica sources of 0.23.0 (commit `4fb666b`); 0.24.0 and 0.25.0 change no class name, parameter or default. One row per class or per group of classes
that differ only in the comparison. Class names are relative to `Requirements.`; example names
are relative to `Requirements.Examples.`.

How to read the columns:
- **Key parameters** are written as in the source. `name = value` is a default. `name(start=v)`
  has no default binding, only a start value: set it. "no default" means that the parameter
  must be set. `check` (a Boolean binding), `scale = 1` and `computeMargin = true` are on every
  check block and are not repeated.
- **Example** is the innermost library model that instantiates the class, as
  `scripts/find_examples.py` reports it, with its experiment. "(called)" marks a function:
  `find_examples.py` finds instances, not calls, so the example was found by a text search for
  the call.
- The interfaces differ by family (see SKILL.md section 4): fixed-window checks have the Boolean
  input `condition`; sliding-window checks have none and are never Undefined; some sliding-window
  checks output a Boolean `y` that goes to `Verify.BooleanRequirement`.

Contents: scope (TimeLocators) · fixed window · FFT · sliding window · signal analysis ·
linear analysis · logic (functions, blocks) · verdict (Verify) · sources.

| Requirement shape | Class | Key parameters (as written) | Example |
|---|---|---|---|
| **Scope: when the requirement applies** (output `y` to a check's `condition`) | | | |
| Periodically, for a part of every period | `TimeLocators.Every` | `interval(start=1)`, `duration(start=0.5)` (< interval) | `Elementary.TimeLocators.Every` (StopTime=11) |
| Until an event first happens | `TimeLocators.Until` | input `u` (Boolean, bound as a modifier) | `Elementary.TimeLocators.Until` (StopTime=8) |
| After an event first happens | `TimeLocators.After` | input `u` | `Elementary.TimeLocators.After` (StopTime=8) |
| For a time after each event | `TimeLocators.AfterFor` | input `u`, `duration(start=1)` | `Elementary.TimeLocators.AfterFor` (StopTime=12) |
| From one event until another | `TimeLocators.AfterUntil` | inputs `u1`, `u2` | `Elementary.TimeLocators.AfterUntil` (StopTime=8) |
| **Fixed window: in every true `condition` phase** (output `y` is a `Property`) | | | |
| While C, X shall hold | `ChecksInFixedWindow.During` | input `rho = if check then 1 else -1` (bind it, e.g. `u - limit`); `useUncertainty = false`, `rhoLow = 0`, `rhoHigh = 0` | `Elementary.ChecksInFixedWindow.During` (StopTime=14) |
| When C becomes true / false / changes, X shall hold at that instant | `ChecksInFixedWindow.WhenRising`, `WhenFalling`, `WhenChanging` | as `During`; `rho` is sampled at the deciding edge | `Elementary.ChecksInFixedWindow.WhenRising` (StopTime=5), `.WhenFalling`, `.WhenChanging` (StopTime=5) |
| While C, X shall hold for at least / at most / between T | `ChecksInFixedWindow.MinDuration`, `MaxDuration`, `BandDuration` | `durationMin(start=1)`; `durationMax(start=1)`; `durationMin(start=1)`, `durationMax(start=2)`. Output `duration` | `Elementary.ChecksInFixedWindow.MinDuration`, `.MaxDuration`, `.BandDuration` (StopTime=14) |
| While C, X shall not become true / exactly n / at least / at most / between times | `ChecksInFixedWindow.NoRising`, `FixedRising`, `MinRising`, `MaxRising`, `BandRising` | none; `nRising = 1`; `nRisingMin = 1`; `nRisingMax = 1`; `nRisingMin = 1`, `nRisingMax = 2`. Output `countRising` | `Elementary.ChecksInFixedWindow.NoRising` (StopTime=5), `.FixedRising`, `.MinRising`, `.MaxRising`, `.BandRising` (StopTime=5) |
| While C, X shall not switch on more often than f | `ChecksInFixedWindow.MaxRisingFrequency` | `freqHzMax` (no default). Output `freqHz` | `Elementary.ChecksInFixedWindow.MaxRisingFrequency` (StopTime=18, Interval=1e-4) |
| While C, a signal shall stay within limits (after a delay) | `ChecksInFixedWindow.WithinBand` | input `u`; `u_max`, `u_min` (no default); `delayTime = 0` | `Elementary.ChecksInFixedWindow.WithinBand` (StopTime=1, Tolerance=1e-06) |
| While C, one signal shall be at least another | `ChecksInFixedWindow.GreaterEqual` | inputs `u_max`, `u_min`; `delayTime = 0` | `Elementary.ChecksInFixedWindow.GreaterEqual` (StopTime=1, Tolerance=1e-06) |
| While C, a signal shall be stable (no oscillation) | `ChecksInFixedWindow.StableSignal` | input `u`; `window = 360`, `upperLimit = 0.01`, `h = 0`, `delayTime = 0`, `Td = 0.1` (see tools-and-failures.md) | `Elementary.ChecksInFixedWindow.StableSignal` (StopTime=3600, Tolerance=1e-06) |
| While C, a point (x, y) shall lie in a region | `ChecksInFixedWindow.WithinDomain` | input `point[2]`; `polygon[:,2]` (no default). Output `distance` | `Elementary.ChecksInFixedWindow.WithinDomain` (StopTime=1.2) |
| While C, X shall hold over a fraction of a region (cells, nodes) | `ChecksInFixedWindow.RegionFraction` | input `checks[n]`; `n = 1`, `weight = fill(1, n)`, `fractionMin = 0`, `fractionMax = 1` | `Elementary.ChecksInFixedWindow.RegionFraction` (StopTime=1, Tolerance=1e-06) |
| After a step, overshoot / undershoot / rise, delay, settling time / steady-state error / damping or decay ratio bounded | `ControlResponse.StepResponse.StepResponseCheck` | inputs `u` (response), `r` (stepping signal), `yRef` if `target == StepTarget.Reference`; `target = StepTarget.Stepping`, `metric = StepMetric.Overshoot`, `bound` (no default), `boundIsPercent = true`, `threshold = 0`, `samplePeriod = 1e-3`, `level1 = 0.1`, `level2 = 0.9`, `band = 0.02`, `bandIsFraction = true`, `T_window = 0` | `Elementary.StepResponse.Disturbance` (StopTime=6, Interval=0.001); also `Elementary.StepResponse.SecondOrder`. With `target = StepTarget.Reference` a step of `r` alone is a disturbance: the overshoot is the peak deviation from `yRef`; a percent bound, a rise time and a delay time are `Undefined` |
| After a disturbance (a load step, a switching event), the deviation from the reference / the recovery time / the residual deviation / the return overshoot bounded | `ControlResponse.DisturbanceRejection.DisturbanceResponseCheck` | inputs `u`, `yRef`, `d` (or `event` with `useEvent = true`); `metric = DisturbanceMetric.PeakDeviation`, `bound`, `T_window`, `band` (no default), `threshold` (must be given for a step of `d`: the smallest step that counts; not with an event), `samplePeriod = 1e-3`. Outputs `value`, `outsideAtStart`. The run must last longer than the window, otherwise the requirement is untested | `Elementary.DisturbanceRejection.LoadStep` (StopTime=215, Interval=0.05); also `.LoadConnected` (event; StopTime=10) |
| While a reference moves (setpoint ramp, servo speed or position, tool or flight path), the tracking error / RMS error / time lag / path error / speed error / orientation error bounded; after it, the end overshoot / end settling time | `ControlResponse.ReferenceTracking.TrackingResponseCheck` | inputs `u[n]`, `r[n]` (`n = 1`: connect to `u[1]`, `r[1]`), `moving` with `useMoving = true`, `T` and `TRef` for `OrientationError`; `metric = TrackingMetric.TrackingError`, `bound` (no default), `speedMin` (needed to detect a movement and for `TimeLag`), `settleTime = 0`, `detectionWindow = samplePeriod` (reference in steps: the time between two steps), `T_end` and `band` (end metrics), `lookBack`, `lookAhead` (`PathError`; too short only enlarges the error), `T_path = 0` (`PathError`: judged for this much longer after the movement, for the last piece of a late response; take it and `lookBack` longer than the lag), `samplePeriod = 1e-3`. `PathError` and `SpeedError` need `n >= 2`, `OrientationError` `n = 3`. State a tracking error or a time lag beside a path error. The run must last beyond the end of the movement (plus `T_path` + `lookAhead`, or `T_end`), otherwise the requirement is untested | `Elementary.ReferenceTracking.RampLoop` (StopTime=170, Interval=0.05); also `.ServoSpeed`, `.MillingTable` (n = 2), `.DroneGust`, `.RobotTool` (n = 3, orientation) |
| **Spectrum: an FFT at each rising edge of `condition`** (inputs `condition`, `u`) | | | |
| Amplitudes below an absolute limit curve | `ChecksInFixedWindow_withFFT.WithinAbsoluteDomain` | `f_max`, `f_resolution` (no default), `storeFFTonFile = true`, `maxAmplitude[:,2]` ([Hz, amplitude]) | `Elementary.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain1` (StopTime=6) |
| Amplitudes below a curve relative to the base frequency's amplitude | `ChecksInFixedWindow_withFFT.WithinRelativeDomain` | as above; `f_base` (no default), `searchInterval = 5` (Advanced), `maxAmplitude[:,2]` ([Hz, %]) | `Elementary.ChecksInFixedWindow_withFFT.WithinRelativeDomain1` (StopTime=6) |
| Total harmonic distortion below a limit | `ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion` | `f_base` (no default), `n_harmonics = 5`, `THDmax = 0.1`, `searchInterval = 5`; `f_max` is final (`n_harmonics*f_base`) | `Elementary.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion1` (StopTime=6) |
| **Sliding window: in every window of length `window`** (`window` has no default; B = Boolean `y`, goes to `Verify.BooleanRequirement`) | | | |
| The longest true phase of X shall be at least / at most / between | `ChecksInSlidingWindow.MinDuration`, `MaxDuration` (B), `BandDuration` | `lowerLimit`; `upperLimit`; both (no default). Output `maxDuration` | `Elementary.ChecksInSlidingWindow.MinDuration`, `.MaxDuration`, `.BandDuration` (StopTime=14) |
| X shall be true in total at least / at most / between | `ChecksInSlidingWindow.MinAccumulatedDuration`, `MinAccumulatedDuration2` (B), `MaxAccumulatedDuration` (B), `BandAccumulatedDuration` | `lowerLimit`; `lowerLimit`; `upperLimit`; both (no default). Output `accumulatedDuration` | `Elementary.ChecksInSlidingWindow.MinAccumulatedDuration`, `.MinAccumulatedDuration2`, `.MaxAccumulatedDuration`, `.BandAccumulatedDuration` (StopTime=14) |
| X shall switch on at least / at most / between n times | `ChecksInSlidingWindow.MinRising`, `MaxRising` (B), `BandRising` | `nRisingMin = 1`; `nRisingMax = 1`; `nRisingMin = 1`, `nRisingMax = 2`. Output `nRising` | `Elementary.ChecksInSlidingWindow.MinRising`, `.MaxRising`, `.BandRising` (StopTime=14) |
| The mean frequency of X, or of its rising edges, shall be at most f | `ChecksInSlidingWindow.MaxFrequency` (B), `MaxRisingFrequency` (B) | `freqHzMeanMax` (no default). Output `freqHzMean` | `Elementary.ChecksInSlidingWindow.MaxFrequency`, `.MaxRisingFrequency` (StopTime=18, Interval=4e-3) |
| A signal shall not increase by more than a value / a percentage | `ChecksInSlidingWindow.MaxIncrease` (B), `MaxPercentageIncrease` (B) | input `u`; `upperLimit`; `upperPercentageLimit` (no default), `u_small = 1e-10`. Output `increase`, `percentageIncrease` | `Elementary.ChecksInSlidingWindow.MaxIncrease`, `.MaxPercentageIncrease` (StopTime=12) |
| **Signal analysis: a quantity to check, not a check** | | | |
| A derivative | `SignalAnalysis.ExactDerivative`, `ApproximateDerivativeWithFilter`, `ApproximateDerivativeWithWindow` | none; `f_cut` (no default), `order = 2`; `dt` (no default) | `Elementary.SignalAnalysis.Derivatives` (StopTime=2) |
| An integral while active (reset at each rising edge of `active`) | `SignalAnalysis.TriggeredIntegrator` | inputs `u`, `active` | `Elementary.SignalAnalysis.Integrator` (StopTime=8) |
| A moving average | `SignalAnalysis.MovingAverage` | `T` (no default), inputs `u`, `active` | `Elementary.SignalAnalysis.MovingAverage` (StopTime=8) |
| How long a Boolean was true | `SignalAnalysis.TimeMonitoring` | input `u` | `Elementary.SignalAnalysis.TimeMonitoring` (StopTime=8) |
| Threshold crossings | `SignalAnalysis.CrossingMonitoring` | `threshold = 0` | `Elementary.SignalAnalysis.CrossingMonitoring` (StopTime=2) |
| Running step-response metrics (no verdict; see `StepResponseCheck`) | `ControlResponse.StepResponse.StepResponse` | as `StepResponseCheck` without `metric`, `bound`; `peakFraction = 0.001` | `Elementary.StepResponse.SecondOrder` (StopTime=6, Interval=0.001) |
| Running disturbance metrics (no verdict; see `DisturbanceResponseCheck`) | `ControlResponse.DisturbanceRejection.DisturbanceResponse` | as `DisturbanceResponseCheck` without `metric`, `bound`. Also `peakPerUnit` | `Elementary.DisturbanceRejection.LoadStep` (StopTime=215, Interval=0.05) |
| Running tracking metrics (no verdict; see `TrackingResponseCheck`) | `ControlResponse.ReferenceTracking.TrackingResponse` | as `TrackingResponseCheck` without `metric`, `bound`; `T_end` has no default. Also the signed `lag`, `nMovements` | `Elementary.ReferenceTracking.RampLoop` (StopTime=170, Interval=0.05) |
| Distance of a point to the path of its reference, whatever the timing | `ControlResponse.ReferenceTracking.PathDistance` | `u[n]`, `r[n]`, `n = 3`, `lookBack`, `lookAhead` (no default); `distance` belongs to the instant `lookAhead` ago, `valid` | inside `Elementary.ReferenceTracking.MillingTable` (StopTime=4, Interval=0.002) |
| Angle between a frame and its reference frame | `ControlResponse.ReferenceTracking.OrientationError` | `T`, `TRef` (e.g. `frame_b.R.T`); `angle` in rad | inside `Elementary.ReferenceTracking.RobotTool` (StopTime=1.8, Interval=0.001) |
| **Linear analysis: eigenvalue requirements, constant over the run** (data read from a file) | | | |
| Every mode's real part / damping / frequency / time constant bounded | `LinearAnalysis.EigenvalueCheck` | `nx`, `A[nx,nx]`, `metric` (`Types.EigenMetric`), `bound` (no default); `fBandLo = 0`, `fBandHi = 0`, `tauSlow = 0`, `tauFast = 0` | `Elementary.LinearAnalysis.SecondOrder`, `Elementary.LinearAnalysis.ModeTable` (StopTime=1) |
| Every mode inside a region of the (Re, Im) plane | `LinearAnalysis.EigenvaluesWithinRegion` | `nx`, `A`, `polygon[:,2]` (no default); `tauSlow = 0`, `tauFast = 0` | `Elementary.LinearAnalysis.SecondOrder`, `.ModeTable` (StopTime=1) |
| The same, from a mode table (frequency, damping, effective mass) | `LinearAnalysis.ModeTableCheck`, `ModesWithinRegion` | `nModes`, `f[nModes]` (no default), `damped = true`, `zeta = zeros(nModes)`; `ModeTableCheck` also `metric`, `bound`, `fBandLo = 0`, `fBandHi = 0`, `meff = ones(nModes)`, `meffMin = 0`; `ModesWithinRegion` `polygon` | `Elementary.LinearAnalysis.ModeTable` (StopTime=1) |
| Read the data | `LinearAnalysis.readStateMatrix(filePath, nx, matrixName = "A")`, `readModeColumn(filePath, nModes, name)`, `hasModeColumn(filePath, name)` | `filePath` resolved with `loadResource` in a parameter of its own | (called) `Elementary.LinearAnalysis.SecondOrder`, `.ModeTable` |
| **Logic: combine and convert** | | | |
| Four-valued and / or / not | functions `LogicalFunctions.and4`, `or4`, `not4`, `and4All`, `or4All` | | `Elementary.LogicalBlocks.PropertyTable4` (StopTime=16) |
| The same as blocks (vector input, `nu` connections) | `LogicalBlocks.PropertyAnd`, `PropertyOr`, `PropertyNot` | `nu = 0` (unconnected: `Undefined`) | `Elementary.LogicalBlocks.PropertyAnd`, `.PropertyOr`, `.PropertyNot` (StopTime=14) |
| Margin or uncertainty band of a combination | functions `LogicalFunctions.marginAnd`, `marginOr`, `bandAnd`, `bandOr` | | `marginAnd`, `marginOr`: none found; `bandAnd`, `bandOr` (called) `Uncertainty.Fold` |
| While C, X (as a function, no memory) | functions `LogicalFunctions.during(condition, check)`, `during3(condition, check)` (check a `Property`) | | (called) `SteadyState.CheckHeatExchanger`; `Elementary.LogicalFunctions.during3` |
| Boolean logic over a vector, implication | functions `LogicalFunctions.card`, `exists`, `forall`, `oneTrue`, `implies`, `first`, `last` | | (called) `Elementary.LogicalFunctions.card`, `.exists`, `.forall`, `.oneTrue`, `.implies` |
| Count the properties of a vector by value | functions `LogicalFunctions.cardSatisfied`, `cardUndecided`, `cardViolated`, `cardUndefined` | | (called) `Elementary.LogicalFunctions.CardProperties` |
| Convert between Boolean, Integer and `Property` | functions `LogicalFunctions.BooleanToProperty`, `IntegerToProperty`, `PropertyToBoolean(u, undecided = false, undefined = false)`, `PropertyToInteger`; blocks of the same names in `LogicalBlocks` | block `PropertyToBoolean`: `undecided = false`, `undefined = false` | blocks: `Elementary.LogicalBlocks.Conversions` (StopTime=5); function `BooleanToProperty` (called) `Elementary.LogicalFunctions.toProperty` |
| A Boolean from a Real and a threshold or band | `LogicalBlocks.GreaterThreshold`, `GreaterEqualThreshold`, `LessThreshold`, `LessEqualThreshold`, `WithinBand` | `threshold = 0`; `WithinBand`: `u_max = 1`, `u_min = -u_max` | `Elementary.LogicalBlocks.ThresholdComparisons` (StopTime=2) |
| Any / all of several Booleans | `LogicalBlocks.AnyTrue`, `AllTrue` | `nu = 0` | `Elementary.LogicalBlocks.AnyTrue`, `.AllTrue` (StopTime=5) |
| True a time after a rising edge, false at the falling edge | `LogicalBlocks.DelayedRising` | input `u`, `duration(start=1)` | `Elementary.LogicalBlocks.DelayedRising` (StopTime=12) |
| Stop the run at a falling edge | `LogicalBlocks.FallingEdgeTerminate` | `text`, `delay = 0` (Advanced; see tools-and-failures.md) | `Elementary.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain1` (StopTime=6) |
| **Verdict** | | | |
| One requirement from a `Property` | `Verify.Requirement` | input `property`; `text = ""`, `computeStatistics = false`, `useMargin = false`, `minDuration = 0`, `mergeGap = 0`, `method = WorstMarginMethod.Continuous`, `T = 0.01`, `resolution = 0.01` | `Elementary.Verify.Requirement` (StopTime=5) |
| One requirement from a Boolean | `Verify.BooleanRequirement` | input `u`; as `Requirement` | `AircraftRequirements.LimitedControlFrequency` (StopTime=8) |
| Print and log the verdicts (one `inner` at the top level) | `Verify.PrintViolations` | `logFile` and `htmlFile` (`<root>_log.txt`, `<root>_log.html`), `useEvaluationTime = false`, `evaluationTime = 1`, `printViolated = true`, `printUntested = true`, `printSatisfied = true` | `Elementary.Verify.Requirement` (StopTime=5) |
| How often, how long and how badly violated over a long run | `Verify.ViolationStatistics` | inputs `property`, `margin` if `useMargin`; `useMargin = true`, `minDuration = 0`, `mergeGap = 0`, `method = WorstMarginMethod.Continuous`, `T = 0.01`, `resolution = 0.01`, `logStatistics = false` | `Elementary.Margin.Gated` (StopTime=20, Interval=0.01); `Elementary.ViolationStatistics.Episodes` |
| **Sources** | | | |
| A constant Real / Integer / Boolean / Property | `Sources.RealConstant`, `IntegerConstant`, `BooleanConstant`, `PropertyConstant` | `c = 0.0`; `c = 0`; `c = true`; `c = Property.Satisfied` | `Elementary.Sources.ConstantsAndExpressions` (StopTime=4) |
| A plant signal as a block output | `Sources.RealExpression`, `IntegerExpression`, `BooleanExpression` | `y` bound to the expression (`= 0.0`, `= 0`, `= false`) | `Elementary.Sources.ConstantsAndExpressions` (StopTime=4) |
| A `Property` over time from a table | `Sources.PropertyTable` | `table[:, 2]` ([time, 1..4], empty by default) | `Elementary.Sources.PropertyTable` (StopTime=8) |
| Signals read from a stored MA-HS-CSV file (two-run workflow) | `Sources.PartialSignalsFromFile` (partial: extend it) | `fileName` (no default), `extrapolateHold = true`, `rowEvents = false`, `runTimeFileName = ""` | not found (extended, not instantiated); the block's documentation names `Elementary.Sources.SignalsFromFile` (StopTime=300); also `Elementary.Sources.ShortExcursionFromFile` (StopTime=2) |

The enumerations used above are in `Types`: `StepTarget` (`Stepping`, `Reference`),
`StepMetric` (`Overshoot`, `Undershoot`, `RiseTime`, `DelayTime`, `SettlingTime`,
`SteadyStateError`, `DampingRatio`, `DecayRatio`), `EigenMetric` (`RealPart`, `Damping`,
`FrequencyMin`, `FrequencyMax`, `TimeConstant`) and `WorstMarginMethod` (`Continuous`,
`Ratchet`).

Not in the table: `Units` (`Units.Conversions.from_<unit>` / `to_<unit>` for non-SI units a
requirement is written in, `Units.Phasors`), `Types`, `Interfaces`, `Utilities` and `Internal`.
