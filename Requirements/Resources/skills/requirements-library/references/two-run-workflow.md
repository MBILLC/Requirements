# The two-run file workflow (do it yourself)

The route for an agent that iterates a design, and for compliance evidence, when Chaperone is not
available. Chaperone, MBI LLC's proprietary tool named in the library README, automates this
workflow where it is available; there the reported verdicts are taken from the stored
trajectories in Python. This file describes only what the library README, its User's Guide and
its examples describe; read from library release 0.23.1 (Modelica sources of 0.23.0, commit `4fb666b`).

## Why two runs

In the stand-alone use the checks run inside the plant model. The README lists what that costs:
- The when, edge and sample events of the checks change the solver's step sequence, and can
  therefore change the trajectory being verified.
- The verdict depended on the tool (for example `terminal()` evaluates to false in Modelon
  Impact). A verdict printed inside the Modelica tool is therefore never a reported verdict
  (README).
- Only a tool that compiles the library can take part: no FMU, no SSP system.

In the two-run workflow the plant is simulated alone, with no requirement block in it, its
signals are stored in one MA-HS-CSV file, and the check blocks read that file in a second run
through `Sources.PartialSignalsFromFile`. The file is the only interface, so whatever simulates
the plant (a Modelica tool, an FMU in any master, an SSP system) can produce it, and the checks
never alter the simulation they judge (User's Guide, "Two runs, one file").

## Run 1: the plant alone

1. Simulate the plant model with no check block, no `Verify` block and no `PrintViolations` in it.
2. **Choose the recording interval and write it down** with the result. The README makes it a
   required field of every test case (see "The recording interval" below).
3. Store the signals the requirements read in **one MA-HS-CSV file**. The format, as the reader
   documents it:
   - RFC 4180 records; a header row of unique column names; the first column is time, with
     non-decreasing values;
   - consecutive rows with the same time are an event: they carry the values before and after it;
   - Float64 as decimal or scientific notation, `NaN`, `INF`, `-INF`; Boolean as
     `true`/`false`/`1`/`0`; integers as decimals; LF or CR LF; UTF-8;
   - no type row: the extending reader block decides the type of each column through its name
     lists `realNames`, `booleanNames`, `integerNames`; arrays are not supported.

   The library ships no writer: export the result with your tool and convert it. Advice
   (follows from the reader's value semantics): keep the instants of the events in the file
   (both rows), or the Boolean and Integer columns step at the wrong time. Template data: `Requirements/Resources/Data/SignalsFromFile.csv`.

## Run 2: the checks on the file

1. **A reader block** that extends `Sources.PartialSignalsFromFile`. Template:
   `Examples.Elementary.Sources.SignalsFromFile.CabinReader` (and the block's documentation):
   ```modelica
   block MyReader
     extends Requirements.Sources.PartialSignalsFromFile(
       final realNames    = {"T_cabin", "p_cabin"},
       final booleanNames = {"packOn"},
       final integerNames = {"flightPhase"});
     Modelica.Blocks.Interfaces.RealOutput T_cabin =
       Requirements.Internal.CSV.getReal(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
     Modelica.Blocks.Interfaces.RealOutput p_cabin =
       Requirements.Internal.CSV.getReal(file, 2, time, nextTimeEvent, pre(nextTimeEvent));
     Modelica.Blocks.Interfaces.BooleanOutput packOn;
     Modelica.Blocks.Interfaces.IntegerOutput flightPhase;
   equation
     when {fileEvent, initial()} then
       packOn      = Requirements.Internal.CSV.getBoolean(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
       flightPhase = Requirements.Internal.CSV.getInteger(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
     end when;
   end MyReader;
   ```
   The index is the position in the name list of that type. Real outputs are declaration
   equations; Boolean and Integer outputs are assigned in `when {fileEvent, initial()}` (not on
   `time >= pre(nextTimeEvent)`, which a tool can drop; see tools-and-failures.md). A name that
   is not in the header is an error at initialization, not a silent zero.
2. **The reader's parameters**:
   - `fileName`: an absolute path or a `modelica://` URI, resolved when the model is translated.
   - `runTimeFileName` (default `""`): an absolute path read instead of `fileName`, set before
     initialization. Use it to translate the check model once and run it on every new plant
     result (also as a parameter of an exported FMU).
   - `rowEvents` (default `false`): `true` makes the solver stop at every row, so no excursion
     between two solver steps is missed. Set it where the checks must see every row; it costs
     one event per row (a year of hourly rows is 8760 events). See
     `Examples.Elementary.Sources.ShortExcursionFromFile`.
   - `extrapolateHold` (default `true`): hold the first and last row outside the file's time
     range; `false` makes that an error.
3. **The checks** are wired as in SKILL.md section 4, reading the reader's outputs instead of
   plant variables. Template: `Examples.Elementary.Sources.SignalsFromFile` (three checks on
   four columns).
4. **The verdict.** In this workflow the library produces the `Property` (`y`) and `margin`
   trajectories of the check blocks; the reported verdict is taken from those stored
   trajectories, outside the Modelica tool (README). Store `y` and `margin` of every check block
   in the second run's result, with the values at events (advice; follows from a `Property`
   changing only at events: a short `Violated` phase can fall between output points), and apply the rules of SKILL.md
   section 3: violated if `Violated` at any instant (the first such time), untested if
   `Undecided` or `Undefined` throughout (with the number of applicable phases), satisfied
   otherwise; the worst margin over the decided points. A `PrintViolations` in the second run is
   the quick look the README allows ("never a reported verdict"). A sliding-window block with a
   Boolean `y` (marked B in block-map.md) stores only true or false: it is never untested, so
   check from the plot that a full window of the situation was covered (SKILL.md section 3).

## The recording interval

A threshold crossing is located on the stored signal, linear between rows, so **the
first-violation time can move by up to one recording interval** against the one-run model. On
the requirements corpus run with OpenModelica and Modelon Impact, 75 pairs of requirement and
test case gave no differing verdict between the one-run and the two-run route; 45 of 48 violated
pairs had the same first-violation time and the other three moved by at most one interval
(README). Report the first-violation time together with the recording interval. Advice (follows
from the linear interpolation between rows): an excursion of the plant shorter than the
recording interval may not be in the file at all, so choose the interval for the fastest event a
requirement is about.

## Rules

- **Check models generated by a tool are never edited by hand.** Change the requirement text or
  its inputs and generate again (README: check models are "generated ..., committed, and never
  edited by hand").
- Advice (follows from the rule above): in a design loop, change the plant only. The check
  model, its parameters and the recording interval stay fixed between iterations; a check
  changed to make a design pass voids the comparison.
- Keep with each verdict: the library version (and commit), the plant model and the tool that
  ran it, the recording interval, the file, the check model, and per requirement the verdict,
  first-violation time, attempts and worst margin.

Not covered here, and not in the library: the controlled-language requirement text, the parser
that generates check models from it, and the Python verdict evaluation that the README
describes.
