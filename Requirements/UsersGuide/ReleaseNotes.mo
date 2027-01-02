within Requirements.UsersGuide;
package ReleaseNotes "Release notes"
  extends Modelica.Icons.ReleaseNotes;

  class Summary2026 "Summary of changes and additions in 2026"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
In 2026 the library went from version 0.7.0 (Feb. 2025) to <b>0.27.0</b> (2027-01-02) in thirty-one
releases. This page summarizes them; the release note of each version has the details.
The same summary is kept as Markdown in
<a href=\"https://github.com/MBILLC/Requirements/blob/HEAD/CHANGES_2026.md\">CHANGES_2026.md</a>
at the top level of the library's repository (beside the <code>Requirements</code> package folder).
The regression baselines and the tool-by-tool measurements are kept beside the library (see the
<a href=\"modelica://Requirements.UsersGuide\">User's Guide</a>).
</p>

<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Version</th><th>Date</th><th>Theme</th></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_7_1\">0.7.1</a></td><td>2026-09-14</td>
    <td>Rename, MSL 4.1.0, runs in Modelon Impact, three-tool comparison, MA-HS-CSV reader</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_8_0\">0.8.0</a></td><td>2026-09-15</td>
    <td>Four-valued logic (<code>Undefined</code> added to <code>Property</code>)</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_9_0\">0.9.0</a></td><td>2026-09-15</td>
    <td><code>margin</code> output on every check block</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_9_1\">0.9.1</a></td><td>2026-09-15</td>
    <td>Bug fix: CSV reader derivative at the file's last row</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_10_0\">0.10.0</a></td><td>2026-09-16</td>
    <td>Step-response metrics (overshoot, rise time, settling time, ...)</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_11_0\">0.11.0</a></td><td>2026-09-16</td>
    <td>Eigenvalue checks over a linearization (<code>LinearAnalysis</code>)</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_11_1\">0.11.1</a></td><td>2026-10-16</td>
    <td>Steady-state check example; the verdict printed once in every tool; self-contained documentation</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_12_0\">0.12.0</a></td><td>2026-10-19</td>
    <td>Violation statistics: how often, how long and how badly a requirement was violated</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_12_1\">0.12.1</a></td><td>2026-10-19</td>
    <td>Bug fix: <code>DelayedRising</code> stayed true after its input fell, when the fall coincided with the end of the duration</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_13_0\">0.13.0</a></td><td>2026-10-20</td>
    <td>Three check blocks ported from the Modelica Buildings_Requirements library: <code>WithinBand</code>, <code>GreaterEqual</code>, <code>StableSignal</code></td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_13_1\">0.13.1</a></td><td>2026-10-21</td>
    <td>Bug fix: the CSV reader stopped (every Boolean and Integer column held) at an event due a few ulps after another</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_13_2\">0.13.2</a></td><td>2026-10-24</td>
    <td>OpenModelica builds and simulates every example; no block computes anything different</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_14_0\">0.14.0</a></td><td>2026-10-26</td>
    <td>A file chosen at run time: the CSV reader in an exported FMU</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_15_0\">0.15.0</a></td><td>2026-11-09</td>
    <td>Display units for the quantities of the MSL's connectors: deg/s, l/min, kJ/kg, g/kg, mH, mWb, ...</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_16_0\">0.16.0</a></td><td>2026-11-09</td>
    <td>Display units for the quantities of the MSL's components: kOhm, uF, kV.A, kJ/(kg.K), g/cm3, mPa.s, mT, bar/s, ...</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_17_0\">0.17.0</a></td><td>2026-11-09</td>
    <td>Phasors: transformations between the polar and the rectangular form, and the wrapped phase difference</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_18_0\">0.18.0</a></td><td>2026-11-19</td>
    <td><code>StableSignal</code>: the derivative filter's default <code>Td</code> 0.1 s (was 1 s), and how to choose it</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_18_1\">0.18.1</a></td><td>2026-11-19</td>
    <td>Bug fix: <code>StableSignal</code>'s moving average wrong in Dymola (a <code>delay()</code> in conditional code); every example runs in Dymola 2027x</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_19_0\">0.19.0</a></td><td>2026-11-30</td>
    <td>The uncertainty band: <code>During</code> and the <code>When</code> checks report whether a verdict could flip inside the checked value's uncertainty interval (<code>useUncertainty</code>, <code>rhoLow</code>, <code>rhoHigh</code>, <code>inBand</code>; <code>bandAnd</code>, <code>bandOr</code>)</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_20_0\">0.20.0</a></td><td>2026-11-30</td>
    <td>Eigenvalue checks over a mode table (<code>ModeTableCheck</code>, <code>ModesWithinRegion</code>, <code>readModeColumn</code>): a modal run's frequencies and damping checked with no state matrix, and an effective-mass filter</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_20_1\">0.20.1</a></td><td>2026-12-02</td>
    <td>The CSV reader's <code>rowEvents</code>: the solver stops at every row, so a check cannot step over a short excursion in a file</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_20_2\">0.20.2</a></td><td>2026-12-02</td>
    <td>The mode-table example runs in Modelon Impact, and is a regression case in Dymola, OpenModelica and Impact</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_21_0\">0.21.0</a></td><td>2026-12-03</td>
    <td>Ratios in percent: <code>Units.NonSI.Percent</code>, <code>Units.Conversions.to_percent</code> and <code>from_percent</code></td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_21_1\">0.21.1</a></td><td>2026-12-03</td>
    <td>Documentation and coding practice: a description string on every class and component, documentation for every class</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_22_0\">0.22.0</a></td><td>2026-12-04</td>
    <td>Bug fixes from the 0.21.1 review (FFT checks, sliding window, polygon boundary, OpenModelica); two examples renamed, unused classes removed</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_23_0\">0.23.0</a></td><td>2026-12-04</td>
    <td>A fraction of a region: <code>ChecksInFixedWindow.RegionFraction</code></td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_23_1\">0.23.1</a></td><td>2026-12-17</td>
    <td>A Claude skill for the library: <code>Resources/skills/requirements-library</code></td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_24_0\">0.24.0</a></td><td>2026-12-29</td>
    <td>Tests that check the library against its definitions (package <code>Testing</code>), a credibility report, and the fixes of what the tests found</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_25_0\">0.25.0</a></td><td>2026-12-30</td>
    <td>Rising edges at the start of a phase count; <code>AfterUntil</code> refuses simultaneous edges; tests on Modelon Impact</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_26_0\">0.26.0</a></td><td>2026-12-31</td>
    <td>The FFT blocks use <code>evaluationTime</code> in a tool without <code>terminal()</code>; the credibility report shows the results of Modelon Impact, beside Dymola's and OpenModelica's</td></tr>
<tr><td><a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_27_0\">0.27.0</a></td><td>2027-01-02</td>
    <td>New package <code>ControlResponse</code>; the step-response blocks move there, with a conversion script; a load step on a loop with a standing offset is judged correctly</td></tr>
</table>

<p>
Up to 0.21.1 no release needs a model conversion: each one declares <code>conversion(noneFromVersion=...)</code>
for the version before it. One exception: from 0.8.0 on, code that reads a stored <code>Property</code> result
has to accept the value 4. 0.22.0 renames two examples and removes unused classes: models of every earlier
release are converted by <code>Resources/Scripts/Conversion/ConvertFromRequirements_0.21.1.mos</code>.
0.23.0 only adds a block: <code>conversion(noneFromVersion=\"0.22.0\")</code>. 0.23.1 changes no Modelica class:
<code>conversion(noneFromVersion=\"0.23.0\")</code>. 0.24.0 changes no interface, but its bug fixes can change verdicts,
margins and counts: <code>conversion(noneFromVersion=\"0.23.1\")</code>. 0.25.0 changes no interface either, but it counts a
rising edge at the start of a phase and refuses simultaneous edges in <code>AfterUntil</code>:
<code>conversion(noneFromVersion=\"0.24.0\")</code>. 0.26.0 changes no interface; the FFT blocks now use the inner <code>printViolations</code>:
<code>conversion(noneFromVersion=\"0.25.0\")</code>. 0.27.0 moves two blocks: models of 0.22.0 to 0.26.0 are converted by
<code>Resources/Scripts/Conversion/ConvertFromRequirements_0.26.0.mos</code>, older ones by the script for 0.21.1.
</p>

<h4>Origin and rename (2026-09-14)</h4>
<ul>
<li> The library was renamed from <code>Modelica_Requirements</code> to <b>Requirements</b>. It is Model
     Based Innovation LLC's derivative of upstream
     <a href=\"https://github.com/modelica-3rdparty/Modelica_Requirements\">Modelica_Requirements</a> 0.7.1
     (BSD 3-Clause) and now lives in the public repository
     <a href=\"https://github.com/MBILLC/Requirements\">MBILLC/Requirements</a>.</li>
<li> The license and the original authors' copyright notices are unchanged.</li>
<li> The additions serve a <b>two-run verification</b> workflow. First the plant is simulated on its own
     and its signals are stored in an MA-HS-CSV file. Then the requirement checks run on the stored
     signals in a second run.</li>
</ul>

<h4>0.7.1 &mdash; Maintenance and multi-tool support</h4>
<p>
The release made the library run in Modelon Impact. None of its changes alter requirement semantics.
</p>
<ul>
<li> <code>uses(Modelica(version=\"4.1.0\"))</code>. The library needed no change for MSL 4.1.0.</li>
<li> <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> has two new Advanced
     parameters, <code>useEvaluationTime</code> and <code>evaluationTime</code>. Impact evaluates
     <code>terminal()</code> to <code>false</code>, so it never printed the verdict. Every example now sets
     <code>evaluationTime = StopTime</code>.</li>
<li> <a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">FallingEdgeTerminate</a> has a new
     <code>delay</code> parameter (default 0). At a <code>terminate()</code> instant Impact stores only the
     pre-event state, so without a delay the final verdict was missing from the result.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a> now runs
     in Impact. Four separate fixes were needed:
     <ul>
     <li>The local arrays in <code>Internal.checkDomain</code> now have explicit sizes.</li>
     <li>The FFT sampling start is now explicit:
         <code>(condition and not pre(condition)) or (initial() and condition)</code>.</li>
     <li>The FFT examples use the new terminate delay.</li>
     <li>The when-clause chains of <code>WithinRelativeDomain</code> and <code>MaxTotalHarmonicDistortion</code>
         were replaced by single function calls, <code>Internal.checkRelativeDomain</code> and
         <code>Internal.checkTHD</code>.</li>
     </ul></li>
<li> The <code>LogicalFunctions.card*</code> reductions are now written over indices, because Impact
     failed to scalarize the element form.</li>
<li> No more model instances passed to functions. <code>Examples.MotorsWithLosses</code> and
     <code>SimplePumpingSystem.CheckPumpingSystem</code> now build their observation records with explicit
     record constructors.
     <ul>
     <li>The reason: the record cast <code>R(m)</code> allowed by MLS 3.6 &sect;12.6.1 is implemented only by Dymola.</li>
     <li><code>MotorData</code> and <code>InertiaData</code> were made public.</li>
     <li><code>SourceObservation_from_PartialSource</code> and <code>Records.PartialSource</code> were removed.</li>
     </ul></li>
<li> New: <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a>
     reads MA-HS-CSV files: Real, Boolean and Integer columns by name, with a time event at every change of
     a discrete column.
     <ul>
     <li>It is built on <a href=\"modelica://Requirements.Internal.CSV\">Internal.CSV</a> and a header-only
         C89 reader, <code>Resources/Include/RequirementsCsv.h</code>.</li>
     <li>The reader is tested against a Python reader in <code>Resources/C-Sources/test/</code>.</li>
     <li>Example: <a href=\"modelica://Requirements.Examples.Elementary.Sources.SignalsFromFile\">Examples.Elementary.Sources.SignalsFromFile</a>.</li>
     </ul></li>
<li> Three tools compared (68 examples, every <code>*.y</code> output):
     <table border=1 cellspacing=0 cellpadding=2>
     <tr><th>Tool</th><th>Simulated</th><th>Not simulated</th></tr>
     <tr><td>Dymola 2026x</td><td>60</td><td>8 refused by the license; all run since November 2026 (Dymola 2027x, full license)</td></tr>
     <tr><td>OpenModelica 1.27.1</td><td>48</td><td>20 don't build (14 sliding-window, 6 FFT); all build since October 2026</td></tr>
     <tr><td>Modelon Impact (Sept. 2026)</td><td>68</td><td>&mdash;</td></tr>
     </table>
     <ul>
     <li>Impact vs. Dymola/OpenModelica: all 296 signal checks pass.</li>
     <li>OpenModelica vs. Dymola: continuous signals agree to better than 1e-4 of their range, and
         discrete signals switch at identical instants.</li>
     </ul></li>
</ul>

<h4>0.8.0 &mdash; Four-valued logic</h4>
<p>
This release changes requirement semantics.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Types.Property\">Types.Property</a> =
     <code>enumeration(Violated, Undecided, Satisfied, Undefined)</code>.
     <ul>
     <li><code>Undefined</code> (value 4) means <em>not applicable</em>. <code>Undecided</code> now means
         <em>applicable but not yet decided</em>.</li>
     <li>The new value is appended at the end, so the stored values 1&ndash;3 stay valid.</li>
     <li><code>Types.Boolean4</code> is an alias, using CRML's name.</li>
     </ul></li>
<li> <a href=\"modelica://Requirements.LogicalFunctions\">LogicalFunctions</a>: new <code>and4</code>,
     <code>or4</code>, <code>not4</code> (truth tables taken from CRML/ETL), <code>and4All</code>,
     <code>or4All</code> and <code>cardUndefined</code>.
     <ul>
     <li><code>Undefined</code> is the neutral element of <em>and</em> and <em>or</em>.</li>
     <li><code>forall3</code> delegates to <code>and4All</code>.</li>
     <li><code>during</code> and <code>during3</code> return <code>Undefined</code> while their condition is false.</li>
     </ul></li>
<li> <a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a>: <code>PropertyAnd</code>,
     <code>PropertyOr</code> and <code>PropertyNot</code> delegate to the new functions.
     <ul>
     <li>An unconnected <code>PropertyAnd</code>/<code>PropertyOr</code> now gives <code>Undefined</code>.</li>
     <li><code>PropertyToBoolean</code> has a new <code>undefined</code> parameter.</li>
     <li><code>PropertyConstant</code> and <code>PropertyTable</code> accept the fourth value.</li>
     </ul></li>
<li> Every <a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a> block outputs
     <code>Undefined</code> while its condition is false. The FFT checks output <code>Undefined</code> before
     their first rising edge and <code>Undecided</code> until the first FFT is computed.</li>
<li> <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> and
     <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> still reduce everything to
     three verdicts.
     <ul>
     <li>They report the new count <b>attempts</b>: the number of phases in which the property was applicable.</li>
     <li>The log file and the HTML report gain an attempts column.</li>
     </ul></li>
<li> New example <a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyTable4\">Examples.Elementary.LogicalBlocks.PropertyTable4</a>
     tests all 16 pairs of each truth table, plus the laws that hold and the laws that fail.
     <ul>
     <li>Absorption and distributivity fail wherever <code>Undefined</code> is involved.</li>
     <li>Never simplify <code>Property</code> expressions with Boolean rewriting.</li>
     </ul></li>
<li> The regression baselines were re-stored on OpenModelica, Dymola and Impact. The only differences were
     Undecided &rarr; Undefined.</li>
</ul>

<h4>0.9.0 &mdash; Margins</h4>
<ul>
<li> Every check block has a new output <b>margin</b> = robustness / <code>scale</code>.
     <ul>
     <li>Robustness is the signed distance to the limit; it is &ge; 0 exactly when the check holds.</li>
     <li><code>scale</code> is the requirement's tolerance (default 1).</li>
     <li>The connector type is the new <a href=\"modelica://Requirements.Interfaces.MarginOutput\">Interfaces.MarginOutput</a>
         (<code>unit=\"1\"</code>).</li>
     </ul></li>
<li> <a href=\"modelica://Requirements.Interfaces.PartialCheck\">PartialCheck</a> and the sliding-window partials
     have two new parameters, <code>scale</code> and <code>computeMargin</code>.</li>
<li> How each block family gets its robustness:
     <ul>
     <li><code>During</code> and <code>When*</code>: from a new input <code>rho</code>.</li>
     <li>Duration blocks: from the new output <code>duration</code>.</li>
     <li>Count blocks: from the count difference. <code>countRising</code> is now an output.</li>
     <li><code>MaxRisingFrequency</code>, <code>WithinDomain</code>, sliding-window and FFT blocks: from the
         quantity each block already computes.</li>
     </ul></li>
<li> <a href=\"modelica://Requirements.LogicalFunctions.marginAnd\">LogicalFunctions.marginAnd</a> and
     <a href=\"modelica://Requirements.LogicalFunctions.marginOr\">marginOr</a> give the minimum and maximum
     margin over the elements that are not <code>Undefined</code>.</li>
<li> The blocks have no accumulators. The worst margin over a run is taken from the stored trajectory
     (or, since 0.12.0, computed during the run by the separate, opt-in
     <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a>).</li>
<li> New examples <a href=\"modelica://Requirements.Examples.Elementary.Margin\">Examples.Elementary.Margin</a>:
     eight of them, one per block family. Each checks the margins against closed-form values and checks
     the sign invariant.</li>
<li> No existing output changed. Regression results: OpenModelica 316/316, Dymola 336/336, Impact 371/371.</li>
</ul>

<h4>0.9.1 &mdash; CSV reader fix</h4>
<ul>
<li> <a href=\"modelica://Requirements.Internal.CSV.getRealDer\">Internal.CSV.getRealDer</a> returned 0 at the
     file's last row. Derived signals therefore dropped to 0 at the final stored row, which produced a
     spurious edge.</li>
<li> At the last row it now returns the slope of the final segment. Beyond the end of the file it still
     returns 0.</li>
<li> No stored reference changed.</li>
</ul>

<h4>0.10.0 &mdash; Step-response metrics</h4>
<ul>
<li> New block <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">SignalAnalysis.StepResponse</a>
     computes the running step-response metrics: overshoot, undershoot, rise time, delay time, settling
     time, steady-state error, damping ratio and decay ratio.
     <ul>
     <li>It detects steps, windows them, and interpolates level crossings between samples.</li>
     <li>It samples at half-periods. When the sample period equals the result grid, OpenModelica's CVODE stalls.</li>
     </ul></li>
<li> New block <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">ChecksInFixedWindow.StepResponseCheck</a>
     bounds one metric and outputs <code>Property</code> and <code>margin</code>.</li>
<li> New enumerations <code>Types.StepTarget</code> and <code>Types.StepMetric</code>.</li>
<li> New examples <a href=\"modelica://Requirements.Examples.Elementary.StepResponse\">Examples.Elementary.StepResponse</a>
     (<code>SecondOrder</code>, <code>Disturbance</code>), checked against closed forms.</li>
<li> The blocks decide a step-response requirement in the simulation itself. Where the same metrics are
     also evaluated on the stored trajectory after the run, the blocks agree with that evaluation to one
     sampling period.</li>
<li> Solver choice: the millisecond sample events make CVode read the peak about 0.2&ndash;0.3 % low. The
     regression lists therefore use dassl on OpenModelica and Radau5ODE on Impact.</li>
</ul>

<h4>0.11.0 &mdash; Eigenvalue checks over a linearization</h4>
<ul>
<li> New package <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a>:
     <ul>
     <li><code>readStateMatrix</code> reads the A matrix of a linearization from a MATLAB v4 file. The
         linearization itself is done in whatever tool the user has; the package documentation describes
         the routes.</li>
     <li><code>modes</code> groups the eigenvalues into modes (conjugate pairs folded, an integrator rule, a
         parasitic cut).</li>
     <li><a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> bounds real part,
         damping, frequency or time constant over every mode, with an optional frequency band.</li>
     <li><a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a>
         checks that every eigenvalue lies inside a polygon in the (Re, Im) plane.</li>
     <li>Both blocks output <code>Property</code> and <code>margin</code>.</li>
     </ul></li>
<li> New enumeration <code>Types.EigenMetric</code>.</li>
<li> New example <a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis\">Examples.Elementary.LinearAnalysis</a>
     (<code>SecondOrder</code>), with the data file <code>Resources/Data/SecondOrderLinearization.mat</code>.</li>
<li> The verdict is printed by <code>PrintViolations</code> like that of any other requirement.</li>
<li> By decision, the frequency-response requirements have no Modelica side.</li>
</ul>

<h4>0.11.1 &mdash; Steady-state check example, printing fix, documentation</h4>
<ul>
<li> New example <a href=\"modelica://Requirements.Examples.SteadyState.CheckHeatExchanger\">Examples.SteadyState.CheckHeatExchanger</a>:
     steady-state requirements of the MSL heat exchanger, checked and printed in a plain simulation.
     <ul>
     <li>Each requirement is written as <code>during(steady, check)</code>, so the transient does not count.</li>
     <li>A separate requirement checks that the run has settled.</li>
     </ul></li>
<li> Bug fix: <code>PrintViolations</code> printed every verdict twice in a tool that evaluates the
     verdict's when-equations twice at the same event (Modelon Impact with <code>useEvaluationTime</code>).
     The log file and the summary are now written once. The full Impact regression suite passed 488/488
     checks afterwards.</li>
<li> The documentation no longer depends on any external tooling or on one Modelica tool.
     <ul>
     <li>The relation to the verification framework the library is used in is explained once, in the
         <a href=\"modelica://Requirements.UsersGuide\">User's Guide</a>.</li>
     <li><a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a> describes how to linearize and export the state matrix
         in different tools.</li>
     </ul></li>
</ul>

<h4>0.26.0 &mdash; FFT blocks at a fixed instant, and Modelon Impact in the credibility report</h4>
<ul>
<li> The FFT blocks evaluate a partly filled buffer at <code>evaluationTime</code> of the inner <code>printViolations</code>, if its
     <code>useEvaluationTime</code> is set, for tools without <code>terminal()</code>. A model with an FFT block now needs a <code>printViolations</code> component.</li>
<li> The credibility report shows the results of Modelon Impact, beside Dymola's and OpenModelica's; see the
     <a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_26_0\">release note</a>.</li>
</ul>

<h4>0.25.0 &mdash; Rising edges at the start of a phase, simultaneous edges, tests on Modelon Impact</h4>
<ul>
<li> The five blocks of <code>ChecksInFixedWindow</code> that count rising edges now count one at the instant at which the phase begins.</li>
<li> <a href=\"modelica://Requirements.TimeLocators.AfterUntil\">TimeLocators.AfterUntil</a> stops with an error when both inputs rise at
     the same instant.</li>
<li> <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">SignalAnalysis.CrossingMonitoring</a>: clearer documentation,
     same behavior.</li>
<li> All 459 tests and 43 refusal cases run on Modelon Impact; see the <a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_25_0\">release note</a>.</li>
</ul>

<h4>0.24.0 &mdash; Tests against the definitions, credibility report, bug fixes</h4>
<ul>
<li> New package <code>Testing</code> beside the library: 435 tests and 42 refusal cases, with expected values worked out from the
     documented definitions instead of stored results. All tests pass in Dymola 2027x and OpenModelica 1.28.0; they have not
     run on Modelon Impact.</li>
<li> New credibility report in <code>Resources/Notebooks</code> of the repository: what was compared for each claim, and what
     is not covered.</li>
<li> Bug fixes of what the tests found, in the duration, rising-edge, step-response and FFT checks and in
     <code>TimeLocators.Every</code>. Verdicts, margins and counts can change in the cases that the
     <a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_24_0\">release note</a> lists.</li>
</ul>

<h4>0.15.0 to 0.23.1</h4>
<p>
See the release note of each version, linked in the table above.
</p>

<h4>0.14.0 &mdash; A file chosen at run time: the CSV reader in an exported FMU</h4>
<ul>
<li> <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> has a new
     parameter <code>runTimeFileName</code>: an absolute path, not evaluated, that replaces <code>fileName</code> when it
     is not empty. A translated model or an exported FMU reads other data without being translated again.</li>
<li> The documentation describes the second way: replacing the copy of <code>fileName</code> that a tool packages
     in an FMU's <code>resources</code> directory.</li>
<li> Nothing changes for a model that does not set the new parameter.</li>
<li> Bug fix in the example <a href=\"modelica://Requirements.Examples.Elementary.Sources.SignalsFromFile\">Examples.Elementary.Sources.SignalsFromFile</a>:
     its reader read the Boolean and Integer columns in <code>when {time &gt;= pre(nextTimeEvent), initial()}</code>, the time
     event that 0.13.1 replaced in the reader with the state event <code>fileEvent</code>. It now uses <code>fileEvent</code>,
     so a model copied from the example cannot freeze its discrete columns.</li>
</ul>

<h4>0.13.2 &mdash; OpenModelica builds and simulates every example</h4>
<ul>
<li> The 21 examples OpenModelica 1.27.1 could not build (the 14 that use a sliding-window block, the 7 that use an FFT
     check) build and simulate in it, with the new and the old frontend. Two code-generation limits of omc are worked
     around in <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> and
     <code>ChecksInFixedWindow_withFFT.Internal.FFT</code>.</li>
<li> No block computes anything different: the stored references of all three tools stand. Every example now runs in
     Dymola (within its license), OpenModelica and Modelon Impact.</li>
</ul>

<h4>0.13.1 &mdash; CSV reader: event rows a few ulps apart</h4>
<ul>
<li> The MA-HS-CSV reader behind <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a>
     wakes on a state event (<code>fileEvent</code>) instead of a time event, and treats times within a relative 1e-10 as
     one instant. A time event of the reader due a few ulps after another event of the model was dropped by OCT as
     already past, and every Boolean and Integer column held its value for the rest of the run.</li>
</ul>

<h4>0.13.0 &mdash; Check blocks from Buildings_Requirements</h4>
<ul>
<li> Three blocks of LBNL's <a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">Buildings_Requirements</a>
     library are ported into <code>ChecksInFixedWindow</code> as check blocks with <code>Property</code> and <code>margin</code>:
     <code>WithinBand</code> (a signal within constant limits), <code>GreaterEqual</code> (one signal at least another) and
     <code>StableSignal</code> (the moving average of |du/dt| at most a limit), each with an activation delay.</li>
<li> An inactive check is Undefined, where the originals reported Undecided. The ported validation models give the
     originals' verdicts otherwise, at every instant compared.</li>
<li> The fourth block, <code>MinimumDuration</code>, is not ported: it is <code>MinDuration(condition = u, check = true)</code>.</li>
</ul>

<h4>0.12.1 &mdash; DelayedRising at coincident events</h4>
<ul>
<li> <a href=\"modelica://Requirements.LogicalBlocks.DelayedRising\">LogicalBlocks.DelayedRising</a> is now
     <code>y = u and time &gt;= startTime + duration</code>. Before, when the input fell at the instant the duration ran out,
     the result depended on the tool's order of the two events, and in Modelon Impact the output stayed true until the
     next rising edge. One stored reference moved, to the behaviour the example documents.</li>
</ul>

<h4>0.12.0 &mdash; Violation statistics</h4>
<ul>
<li> New block <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a>. From a
     check's <code>property</code> and <code>margin</code> it gives how often the requirement was violated, for how long
     in total, the longest violation, and the worst violation and when. Meant for long runs such as annual building
     simulations, where a verdict alone does not say enough.</li>
<li> The worst margin is found with
     <a href=\"modelica://Modelica.Blocks.Math.ContinuousSignalExtrema\">Modelica.Blocks.Math.ContinuousSignalExtrema</a>,
     which the block extends, or with a cheaper ratchet for a margin that oscillates.</li>
<li> <code>Verify.Requirement</code> and <code>BooleanRequirement</code> compute the same statistics when
     <code>computeStatistics</code> is set. They are written to the log file and printed in the summary.</li>
<li> The check blocks still have no accumulators, and every existing output and log line is unchanged.</li>
</ul>

<h4>Regression baselines</h4>
<ul>
<li> Case lists generated from the examples' <code>experiment()</code> annotations:
     <ul>
     <li>Dymola 2026x: <code>regression_cases_requirements.yaml</code></li>
     <li>OpenModelica 1.27.1: <code>regression_cases_requirements_openmodelica.yaml</code></li>
     <li>Modelon Impact: <code>Impact/regression_cases_requirements_impact.yaml</code></li>
     </ul></li>
<li> The Impact list compares against a composite reference: Dymola's results, with OpenModelica's filling
     the gaps. Since 2026-09-15, the 5 cases that neither of those tools can run use Impact's own results as
     reference. The full Impact suite then passed <b>434/434</b> with nothing skipped.</li>
<li> Every new example from 0.8.0&ndash;0.11.1 was added as a case. The margin and step-metric outputs are
     stored as references.</li>
<li> Since 2026-12-04 all three tools are compared with one reference set, stored by Modelon Impact. The current case
     lists (109 cases) and measurements are described in <code>Resources/ModCheck/README.md</code>.</li>
</ul>
</html>"));
  end Summary2026;

  class Version_0_27_0 "Version 0.27.0 (Jan. 2, 2027)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<ul>
<li> <b>New package <a href=\"modelica://Requirements.ControlResponse\">ControlResponse</a></b> for requirements on the response of a control loop. The step-response blocks move there:
     <code>SignalAnalysis.StepResponse</code> is now <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">ControlResponse.StepResponse.StepResponse</a>, and
     <code>ChecksInFixedWindow.StepResponseCheck</code> is now <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">ControlResponse.StepResponse.StepResponseCheck</a>.
     A conversion script renames them in a model. Parameters and connectors are unchanged. OpenModelica (1.28) does not rename a class that is used through an unqualified import
     (<code>import Requirements.SignalAnalysis.*;</code>), nor links in documentation: change these by hand. Dymola does both.</li>
<li> The conversion script for 0.21.1 and earlier now also replaces <code>Types.Event</code>, removed in 0.22.0, by <code>Boolean</code>.</li>
<li> <b>Bug fix: <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> counts the value at the instant of the
     verdict.</b> A violation found exactly there, for example by an FFT or by a minimum duration missed at the end of the run, was in the
     output <code>y</code> of the block but could be missing from the verdict. The value is taken after the event has settled: a violation
     that the property leaves again within the same event does not count, at any instant. Verdicts can change in these two cases.
     No parameter or connector changes.</li>
<li> <b>Bug fix for Modelon Impact: a step of exactly <code>threshold</code> was not seen.</b> Impact compares with a tolerance, so
     <code>StepResponse</code> opened no window and the requirement stayed untested. Steps above the threshold, and the default
     <code>threshold = 0</code>, were not affected.</li>
<li> <b>Bug fix: a load step on a loop with a standing offset could pass falsely.</b> With <code>target = Reference</code>, a loop without integral action rests away from its setpoint. A load that pushed it further away was
     measured as if the setpoint had stepped, so its deviation did not count as overshoot. The block now compares the reference before and after the step. If only <code>r</code> stepped, the step is a disturbance: the overshoot is the
     largest deviation from the reference since the step, and a bound in percent is <code>Undefined</code>.</li>
<li> <b>Verdicts can change</b> for <code>target = Reference</code> when <code>r</code> steps, <code>yRef</code> does not and the response is away from <code>yRef</code> at the step: overshoot, and the percent bounds of overshoot, undershoot and
     steady-state error. All other metrics and uses are unchanged. This includes a step of a plant input whose response is compared with a constant final value: the distance at the start now counts as deviation.
     Use <code>target = Stepping</code>, or a <code>yRef</code> that steps with <code>r</code>, if that is not meant.</li>
<li> <b>Bug fix: a disturbance that moves the response down at its very step was measured with the wrong side.</b> <code>StepResponse</code> took the first sample of a disturbance as a deviation upwards, whatever its side, and corrected this only
     when a later sample deviated at least as much. Now the side at the step is that of the deviation there, and a response and its mirror image have the same metrics. <b>Verdicts can change</b> for a disturbance (the target does not move by a quarter of
     the largest deviation) whose response falls below its target at the sample of the step: with direct feedthrough, or a <code>samplePeriod</code> that is coarse for the response. Damping and decay ratio missed the first extremum, so their bounds could
     pass falsely. Undershoot and delay time were too large and could be violated falsely; the level crossings and the rise time were affected too. Overshoot, its instant, settling time and steady-state error were right, and so is every setpoint step whose
     response is at that sample less than four times the change away from its target. The fault is in all versions from 0.10.0, the first one with the block, to 0.26.0.</li>
<li> <b>A rise time or a delay time is not applicable to a disturbance.</b> They count from the change of the target, and a disturbance has none. From rest
     both times were 0, so <code>StepResponseCheck</code> reported any bound as satisfied, even if the response never returned. Now the property is
     <code>Undefined</code> and the requirement stays untested, as for the bounds in percent. <b>Verdicts change</b> from satisfied or violated to untested for
     <code>metric = RiseTime</code> and <code>DelayTime</code> if only <code>r</code> steps and <code>yRef</code> does not, or if the response gets four times the change
     or more away from its target before the time is known. Setpoint steps are not affected. Use the recovery time of <code>DisturbanceResponseCheck</code>.</li>
<li> <b>Bug fix: after a disturbance the level crossings could be found in the wrong direction.</b> The levels lie between <code>y0</code> and the target, but
     <code>StepResponse</code> looked for them in the direction of the largest deviation. Once the deviation was four times the one before the step,
     they counted as reached. Now the direction is that of the change <code>yInf - y0</code>, and <code>tLevel1</code>, <code>tHalf</code>, <code>tLevel2</code>, <code>riseTime</code> and <code>delayTime</code>
     are those of the way back. All other outputs, setpoint steps and disturbances from rest are unchanged. The fault is in all versions from 0.10.0 to 0.26.0.</li>
<li> <b>Bug fix: after a disturbance a swing could be counted twice, or two swings as one.</b> When a later swing to the other side became the largest, <code>StepResponse</code> turned its side but not the sign of the extremum that was
     open (of two equally large deviations to opposite sides the later one gives the side; this is documented now). The swing was then split at the height of the earlier one; if it passed that height within one sample, it was merged with the earlier one instead. Now each swing is one extremum, as documented, and the undershoot keeps what
     was seen before the side changed. <b>Verdicts can change</b> for a disturbance whose largest deviation is not the first one: a growing oscillation, or a small first movement the wrong way. A damping ratio that is negative was 0 or
     a little above it, so a bound of 0 could pass falsely; with merged swings it was 1, so every bound could. A decay ratio was 1 or more where there are only two swings, and its bound could be violated falsely. Undershoot was too
     small if the larger swing came within one sample. Peak, settling time, steady-state error and setpoint steps were not affected. The fault is in all versions from 0.10.0 to 0.26.0.</li>
<li> New output <code>disturbance</code> of <code>StepResponse</code>.</li>
<li> <b>New package <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection\">ControlResponse.DisturbanceRejection</a></b> for the deviation from the reference after a disturbance. <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse\">DisturbanceResponse</a> computes
     peak deviation, recovery time, residual deviation and return overshoot, and the peak deviation per unit step of the disturbance. <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck\">DisturbanceResponseCheck</a> bounds one of them
     (<a href=\"modelica://Requirements.Types.DisturbanceMetric\">Types.DisturbanceMetric</a>) and gives a Property and a margin. The disturbance is a step of a signal or a rising edge of a Boolean. The window after it must be stated.
     For a step the smallest size that counts must be stated too (<code>threshold</code>): a model without it stops with an error.</li>
<li> If the next disturbance comes before the response is back in its band, the recovery time is <code>Violated</code>. If the response was outside of its band before the disturbance, the output <code>outsideAtStart</code> says so.</li>
<li> New partial block <a href=\"modelica://Requirements.Interfaces.PartialResponseWindowCheck\">Interfaces.PartialResponseWindowCheck</a>: the decision for one metric in the window after an event.</li>
<li> New examples <a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection.LoadStep\">DisturbanceRejection.LoadStep</a>, a loop that follows its setpoint well and needs 151 s to recover from a load, and
     <a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection.LoadConnected\">DisturbanceRejection.LoadConnected</a>, a disturbance given by an event.</li>
<li> <b>New package <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking\">ControlResponse.ReferenceTracking</a></b> for a response that follows a moving reference: a setpoint ramp, the speed or position of a servo, or a path in two or three dimensions.
     <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponse\">TrackingResponse</a> finds the movements, from a Boolean or from the speed of the reference, and computes for each the tracking error, its root mean square, the time lag, the path, speed and
     orientation error, and the overshoot and settling time at the end point. <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck\">TrackingResponseCheck</a> bounds one of them
     (<a href=\"modelica://Requirements.Types.TrackingMetric\">Types.TrackingMetric</a>) and gives a Property and a margin.</li>
<li> The path error is the distance to the reference path, whatever the timing (<a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.PathDistance\">PathDistance</a>). The path is searched from <code>lookBack</code> before to <code>lookAhead</code> after each instant, so
     the verdict comes <code>lookAhead</code> later. A window that is too short only makes the error larger. The path error does not notice a response that is late but on its path: state a tracking error or a time lag beside it.</li>
<li> A late tool still has the last piece of its path to go when the reference stops. With <code>T_path</code> the path error is judged for this much longer after the end of a movement, or until the next one starts.
     The default 0 judges the movement only. The verdict comes <code>T_path</code> + <code>lookAhead</code> after the end.</li>
<li> The angle between two frames is in <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.OrientationError\">OrientationError</a>.</li>
<li> Each movement is judged by itself. A movement that is shorter than <code>settleTime</code> is not judged.</li>
<li> New examples in <a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking\">Examples.Elementary.ReferenceTracking</a>: <code>RampLoop</code>, <code>ServoSpeed</code>, <code>MillingTable</code>, <code>DroneGust</code> and <code>RobotTool</code>. The two robots are those of the
     Modelica Standard Library, extended.</li>
<li> New unit types <a href=\"modelica://Requirements.Units.NonSI.TemperatureSlope_Kpmin\">Units.NonSI.TemperatureSlope_Kpmin</a> (heating and cooling rates in K/min) and <a href=\"modelica://Requirements.Units.NonSI.Velocity_mmps\">Velocity_mmps</a> (speeds of machine axes in mm/s), with the conversions
     <a href=\"modelica://Requirements.Units.Conversions.from_Kpmin\">from_Kpmin</a>, <a href=\"modelica://Requirements.Units.Conversions.to_Kpmin\">to_Kpmin</a>, <a href=\"modelica://Requirements.Units.Conversions.from_mmps\">from_mmps</a> and <a href=\"modelica://Requirements.Units.Conversions.to_mmps\">to_mmps</a>.</li>
<li> <code>Testing</code> has 721 tests and 71 refusal cases.</li>
</ul>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Version_0_27_0;

  class Version_0_26_0 "Version 0.26.0 (Dec. 31, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>The FFT blocks now evaluate a partly filled buffer in Modelon Impact too, and the credibility report shows the results of Modelon Impact, the platform on which the library is mainly developed.</b>
</p>
<ul>
<li> <b>FFT blocks</b> (<code>WithinAbsoluteDomain</code>, <code>WithinRelativeDomain</code>, <code>MaxTotalHarmonicDistortion</code>): when a run ends while the buffer is being filled, they evaluate what they have. They waited for <code>terminal()</code>, which Impact evaluates to <code>false</code>. With <code>useEvaluationTime = true</code> in the inner <code>printViolations</code> they now do it at <code>evaluationTime</code>, as the requirement models already did. The default (<code>useEvaluationTime = false</code>) gives the same results as before.</li>
<li> <b>A model with an FFT block now needs a <code>printViolations</code> component.</b> Without one the tool adds a default one, with a message, and it writes its log files. The seven examples with FFT blocks have one now.</li>
<li> Documented, not changed: the result of an FFT at the last instant is in the output <code>y</code>, but <code>Verify.Requirement</code> takes its verdict from the values before that instant, with <code>terminal()</code> and with <code>evaluationTime</code>.</li>
<li> <code>Testing</code> has 465 tests: six new ones for the evaluation at a fixed instant.</li>
<li> The report of 0.25.0 had tables for Dymola and OpenModelica only, although all tests also ran on Modelon Impact: the runs there kept only whether a test passed. They now also keep how often each check was evaluated, its deviations and the largest one, so the tables cover all three tools.</li>
<li> Three claims about <code>terminal()</code> itself cannot be checked on Impact, which has no such event. The report lists them; Dymola and OpenModelica show them. Three new claims cover the evaluation at <code>evaluationTime</code>, in all three tools.</li>
<li> The scripts of <code>Testing</code> run the tests on Modelon Impact too.</li>
<li> The counter-test of the refusal cases and the inserted faults still ran on Dymola only.</li>
</ul>
</html>"));
  end Version_0_26_0;

  class Version_0_25_0 "Version 0.25.0 (Dec. 29, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>The definitions that 0.24.0 had left open are settled, and the tests now also run on Modelon Impact.</b> Interfaces and parameters are unchanged. Verdicts, margins and counts can change in the two cases under <em>Changed behavior</em>.
</p>

<h4>Changed behavior</h4>
<ul>
<li> <b>A rising edge at the start of a phase counts.</b> In <code>ChecksInFixedWindow.NoRising</code>, <code>FixedRising</code>, <code>MinRising</code>, <code>MaxRising</code> and <code>BandRising</code>, a rising edge of <code>check</code> at the instant at which <code>condition</code> becomes true now belongs to the phase. Before, it was not counted, so a limit could be exceeded by one edge without a violation. <code>MaxRisingFrequency</code> already worked this way. A <code>check</code> that is already true at that instant has no rising edge there, and an edge at the instant at which <code>condition</code> becomes false does not count.</li>
<li> <b><code>TimeLocators.AfterUntil</code> stops with an error when both inputs rise at the same instant.</b> The output is not defined then; before, <code>u1</code> silently won. If this can occur, pass the signal that shall act last through <code>pre()</code>, for example with <code>Modelica.Blocks.Logical.Pre</code>. This orders the two edges without a delay in time. The example <code>Examples.Elementary.TimeLocators.AfterUntil</code> had such a pair of edges at 6 s and now shows this; its result is unchanged.</li>
</ul>

<h4>Documentation</h4>
<ul>
<li> <b><code>SignalAnalysis.CrossingMonitoring</code></b> follows the crossings during the simulation, not the state above or below the threshold. A run that starts above the threshold gives false until the next upward crossing. The behavior is unchanged; it is now documented and tested.</li>
</ul>

<h4>Tests and credibility report</h4>
<ul>
<li> <code>Testing</code> has 459 tests and 43 refusal cases: new are the cases above.</li>
<li> All tests run on Modelon Impact. A release runs every example and every test; a change on the main branch runs the cases it can affect.</li>
<li> 21 of the refusal cases are models of their own, in <code>Testing.RefusalCases</code>, so that Impact can run them. They are invalid on purpose.</li>
<li> <b><code>delay()</code> on Modelon Impact.</b> In a model without any continuous state, Impact's <code>delay()</code> returns the value late, by up to one output interval. A plant model has states and is not affected, but the two tests of <code>SignalAnalysis.ApproximateDerivativeWithWindow</code> had none and failed there. They now contain a state that takes no part in the check.</li>
<li> The families of the credibility report state level CL2, and the library's owner has signed the evidence.</li>
</ul>
</html>"));
  end Version_0_25_0;

  class Version_0_24_0 "Version 0.24.0 (Dec. 29, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Tests that check the library against its definitions, a credibility report, and the fixes of what the tests found</b>.
Interfaces and parameters are unchanged, but verdicts, margins and counts can change in the cases listed under <em>Bug fixes</em>.
</p>

<h4>New: the package Testing</h4>
<p>
The Modelica package <code>Testing</code>, at the top level of the library's repository beside <code>Requirements</code>, tests
the library. The regression suite compares the examples with stored results, so it shows that something changed; these tests
show whether a result is right.
</p>
<ul>
<li> 435 tests in 89 suites, one suite per block or function. Each drives one class with known stimuli and compares its outputs
     with values worked out from the documented definition, outside of the library: truth tables, counts, lengths of
     intervals, closed forms. Every test ends with <code>passed</code> = true or false; no stored result is needed.</li>
<li> A suite has a variant for each option and for each condition of the block's decisions (MC/DC, modified
     condition/decision coverage). The coverage is argued from the decision table in the suite's documentation; it was not
     measured on instrumented code.</li>
<li> 42 refusal cases: an invalid model must stop with the message of the assert that guards against it.</li>
<li> The suite is tested too: it was run on copies of the library without asserts, and with one fault put in at a time. Tests were
     added for the gaps this showed.</li>
<li> <b>Results.</b> OpenModelica 1.28.0: 435 of 435 tests and 42 of 42 refusal cases pass. Dymola 2027x: 435 of 435 and
     40 of 42; it stops the other two, <code>FFT_MaximumFrequency</code> and <code>FFT_Resolution</code>, with an error of its own
     before the assert can give its message. The tests have not run on Modelon Impact.</li>
</ul>
<p>
The models are generated from a specification; <code>Testing/README.md</code> tells how to run them and how to add a test.
</p>

<h4>New: credibility report</h4>
<ul>
<li> Three notebooks in <code>Resources/Notebooks</code> of the repository show, for each of 277 claims about 90 classes, what was
     compared, with what tolerance, and what is not covered. They read the stored results of a test run.</li>
<li> The claims are stored in the classes as vendor annotations (<code>__CMP_Evidence</code>), which Modelica tools ignore. The
     library's owner has not signed the evidence: its families are marked as not evidenced yet.</li>
</ul>

<h4>Bug fixes</h4>
<ul>
<li> <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">ChecksInSlidingWindow.MinRising</a> and
     <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandRising\">BandRising</a> give their verdict at the instant
     the first window is complete, also when no edge occurs then. Before, y could stay Undecided.</li>
<li> In ChecksInSlidingWindow.MinRising, <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxRising\">MaxRising</a>
     and BandRising, a check that is already true at the start of the simulation no longer counts as a rising edge, as in
     the other blocks.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.MaxRising\">ChecksInFixedWindow.MaxRising</a> keeps countRising,
     and the margin that follows from it, after the condition phase instead of resetting it to 0.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.BandDuration\">BandDuration</a> keeps Violated until the end of
     the condition phase, also when check becomes true again after the maximum was exceeded.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.MinDuration\">MinDuration</a> and BandDuration stop accumulating
     duration when check falls at the exact instant at which the minimum is reached.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.MaxDuration\">MaxDuration</a> and BandDuration report Violated at
     once when check is true with the maximum duration already used up, including durationMax = 0.</li>
<li> <a href=\"modelica://Requirements.TimeLocators.Every\">TimeLocators.Every</a> gives the correct output in the first
     interval when the simulation does not start at 0.</li>
<li> <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">StepResponse</a> and
     <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">StepResponseCheck</a>: from the second step
     on, the peak, undershoot, largest deviation and extrema no longer carry over from the previous step's window.</li>
<li> StepResponse and StepResponseCheck: the rise time is 0 until the lower level is reached, so dead time no longer counts
     as rise time. A rise time whose upper level, or a delay time whose half change, is not reached when
     the window closes is Violated, and so is a settling time when the signal is outside of the band then.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">WithinAbsoluteDomain</a> and
     <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a> accept
     limit curves that start above 0 Hz, and the 0.1 % tolerance applies to the amplitudes only.</li>
<li> FFT amplitudes are corrected for a scaling error in the Modelica Standard Library 4.1.0 (2 % too low at 100 samples),
     so margins close to a limit can change. The total harmonic distortion is not affected.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.RegionFraction\">RegionFraction</a> with all weights zero stops
     with its own message in OpenModelica too, where a division by zero came first. No result changes.</li>
</ul>

<h4>Regression suite</h4>
<ul>
<li> The Modelon Impact references of <code>Margin.FFT</code> (<code>fft.margin</code>) and <code>Margin.Rising</code>
     (<code>maxRising.margin</code>) are stored again: the fixes changed these two margins, and no other signal of the examples
     that the suite compares.</li>
<li> OpenModelica 1.28.0 passes 807 of 809 checks (1.27.1: 798). The two left, in <code>GreaterEqual</code> and
     <code>CheckHeatExchanger</code>, are described in <code>Resources/ModCheck/README.md</code>.</li>
<li> The suite runs on Modelon Impact at every change of the library on the main branch and at every release.</li>
</ul>

<h4>Library structure and documentation</h4>
<ul>
<li> The packages of blocks are stored with one class per file. No class path changed.</li>
<li> The documentation of the fixed classes describes the behaviour above. That of WithinAbsoluteDomain and WithinRelativeDomain
     now states that the check starts at the first frequency point of the limit curve, and gives the right scaledDistance of
     the second examples.</li>
</ul>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.23.1\")</code>.
</p>
</html>"));
  end Version_0_24_0;

  class Version_0_23_1 "Version 0.23.1 (Dec. 17, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>A Claude skill for the library</b>.
</p>
<ul>
<li> <code>Resources/skills/requirements-library</code>: a skill for Claude Code, Anthropic's coding agent, for using
     the library stand-alone: which check block fits the shape of a requirement, how to wire it next to a plant,
     how to run it and how to read the verdict that
     <a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a> prints, why a requirement
     is violated or untested and what its margin says. For an agent that iterates a design, and for compliance
     evidence, it describes the two-run file workflow. Its script <code>scripts/find_examples.py</code> lists the
     examples of the library that use a class.</li>
<li> The skill is a guide: the verdicts stay the Modelica tool's. A verdict printed by the tool is a smoke test,
     not compliance evidence.</li>
<li> Claude Code does not find a skill inside a library: copy or link the folder into
     <code>~/.claude/skills/</code> (see the README).</li>
</ul>
<p>
No Modelica class changed, and no result of any example. No model conversion is needed:
<code>conversion(noneFromVersion=\"0.23.0\")</code>.
</p>
</html>"));
  end Version_0_23_1;

  class Version_0_23_0 "Version 0.23.0 (Dec. 4, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>A fraction of a region</b>
(<a href=\"https://github.com/MBILLC/Requirements/issues/43\">issue #43</a>, a new requirement shape in
lock-step with Chaperone and ChaperoneRequirements).
</p>
<ul>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.RegionFraction\">ChecksInFixedWindow.RegionFraction</a>:
     the weighted fraction of <code>n</code> places where <code>checks[i]</code> holds, at every instant, held to
     <code>fractionMin</code> .. <code>fractionMax</code> (0 and 1 by default). The weights are the places'
     measures, such as a discretized model's cell volumes or a mesh's tributary volumes or face areas; equal by
     default. Its <code>robustness</code> is the distance of <code>fraction</code> from the limits it is held to.
     A limit left at 0 below or 1 above is no limit and stays out of the margin. It states requirements such as
     <i>the wall temperature shall be at most 600 K over at least 95 % of the wall</i>.</li>
<li> <a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.RegionFraction\">Examples.Elementary.ChecksInFixedWindow.RegionFraction</a>:
     a rod of ten cells under a travelling hot spot, three requirements (satisfied, violated, satisfied). It is a
     regression case in the three tools' lists, its <code>y</code>, <code>margin</code> and <code>fraction</code>
     stored: Dymola 2027x's and OpenModelica 1.27.1's references (equal), Dymola's in Impact's composite, 16/16 on
     Impact.</li>
</ul>
<p>
No existing block changed, and no result of any example. No model conversion is needed:
<code>conversion(noneFromVersion=\"0.22.0\")</code>.
</p>
</html>"));
  end Version_0_23_0;

  class Version_0_22_0 "Version 0.22.0 (Dec. 4, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Bug fixes from the review of 0.21.1</b>
(<a href=\"https://github.com/MBILLC/Requirements/issues/40\">issue #40</a>).
</p>
<ul>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>:
     <code>findBaseFrequency</code> searches the whole interval around <code>f_base</code> (the upper end was
     computed from the lower one); <code>calculateTHD</code> keeps every harmonic's search window inside the
     spectrum and returns 0 (or a huge value) instead of dividing by a zero base amplitude; the icon curve of
     <code>MaxAmplitude</code> is drawn in icon coordinates when the first limit point is beyond
     <code>f_max</code>. The results of the examples are unchanged.</li>
<li> <code>Internal.SlidingWindow.push</code> drops the oldest element when the buffer is full (it kept
     counting past the buffer before), and the sliding-window checks count their durations from there.</li>
<li> <a href=\"modelica://Requirements.Utilities.isInsidePolygon\">Utilities.isInsidePolygon</a> and
     <code>distancePointToPolygon</code> treat every point on the boundary as inside, as documented (some edges
     and vertices gave outside before).</li>
<li> The function <a href=\"modelica://Requirements.LogicalFunctions.PropertyToBoolean\">LogicalFunctions.PropertyToBoolean</a>
     gains the input <code>undefined</code> (default false, today's result), like the block of the same name.</li>
<li> <a href=\"modelica://Requirements.Interfaces.PartialRequirement\">Interfaces.PartialRequirement</a> writes its
     initial equations one per variable (same values), which OpenModelica 1.27.1 translates without internal errors.
     In OpenModelica the generated equation order changes, which moves
     <code>Examples.SimplePumpingSystem.CheckPumpingSystem</code> slightly after about 1280 s (no verdict changes).</li>
<li> Examples: <code>AirCircuitSystem.CheckAirCircuitSystem</code> builds its observation record at the call site and
     now translates in Modelon Impact and OpenModelica; <code>AircraftRequirements.TriggerAPUStartSequence</code> and
     <code>MaximumCabinDissipatedPowerIncrease</code> use their parameters <code>NbMin</code> and <code>P_RoClim</code>
     (same values); <code>MotorsWithLosses.CheckMotorWithLosses</code> sets <code>evaluationTime</code> to its stop time;
     the pipe-node requirement texts print bar and &deg;C; the documented output of
     <code>BackupPowerSupply.MainPowerSupplyRequirements</code> is the one a simulation prints.</li>
<li> Documentation, typos, unused protected variables, redundant imports, the diagram position of the
     <code>margin</code> input and 48 connection lines of the elementary examples are tidied.</li>
</ul>
<p>
<b>Not backward compatible.</b>
<code>Examples.Elementary.ChecksInFixedWindow_withFFT.MaxTotalHamonicDistortion1</code> and <code>...2</code> are
renamed <code>MaxTotalHarmonicDistortion1</code> and <code>...2</code>. Removed because nothing used them:
<code>Types.Event</code>, <code>Internal.CSV.getRows</code> and <code>getTimeRange</code>, and the functions
<code>set_u</code>, <code>prime235Factorization</code> and <code>getLastName</code> of ChecksInFixedWindow_withFFT.
Models of every earlier release are converted by
<code>Resources/Scripts/Conversion/ConvertFromRequirements_0.21.1.mos</code>:
<code>conversion(from(version={\"0.7.1\", ..., \"0.21.1\"}, script=...))</code>.
</p>
</html>"));
  end Version_0_22_0;

  class Version_0_21_1 "Version 0.21.1 (Dec. 3, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Documentation and coding practice.</b> Every class and every component (parameters, inputs, outputs,
variables, protected ones included, and sub-components) has a description string, and every class has
documentation, except the one-line unit types of
<a href=\"modelica://Requirements.Units.NonSI\">Units.NonSI</a>, which the package documentation covers.
Runnable examples extend <code>Modelica.Icons.Example</code>, functions and records the corresponding
<code>Modelica.Icons</code> class, every <code>connect</code> that has diagram positions on both sides carries a
<code>Line</code>, and SI types are written <code>SI.X</code> with <code>import SI = Modelica.Units.SI</code>.
Descriptions and documentation links that were wrong are corrected.
</p>
<p>
The three binding functions of the examples are renamed to start with a lower-case letter:
<code>Examples.AirCircuitSystem.Components.Bindings.pipeObservation_from_DynamicPipe</code>,
<code>Examples.SimplePumpingSystem.Components.Bindings.tankObservation_from_OpenTank</code> and
<code>pumpObservation_from_PrescribedPump</code>. The functions of the library itself keep their names.
</p>
<p>
No equation, algorithm or parameter value changed: every example has the same equations and variables as in
0.21.0 (OpenModelica 1.27.1 <code>checkModel</code>). No model conversion is needed:
<code>conversion(noneFromVersion=\"0.21.0\")</code>.
</p>
</html>"));
  end Version_0_21_1;

  class Version_0_21_0 "Version 0.21.0 (Dec. 3, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Ratios in percent.</b> <a href=\"modelica://Requirements.Units.NonSI.Percent\">Units.NonSI.Percent</a> and
<a href=\"modelica://Requirements.Units.Conversions.to_percent\">Units.Conversions.to_percent</a> and
<a href=\"modelica://Requirements.Units.Conversions.from_percent\">from_percent</a>, asserted in
<a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a>:
a requirement on a ratio (a mass imbalance, an efficiency) is often written in percent, and the check compares the
ratio (unit 1) with <code>from_percent</code> of the value as written. The MSL has no such conversion.
</p>
<p>
No existing block changed, and no result of any example. No model conversion is needed:
<code>conversion(noneFromVersion=\"0.20.2\")</code>.
</p>
</html>"));
  end Version_0_21_0;

  class Version_0_20_2 "Version 0.20.2 (Dec. 2, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>The mode-table example runs in Modelon Impact, and is a regression case in every tool.</b>
<a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis.ModeTable\">Examples.Elementary.LinearAnalysis.ModeTable</a>
built in Dymola 2027x and OpenModelica 1.27.1 but not in Modelon Impact, for two reasons in the example, none in a block:
</p>
<ul>
<li> Its local function <code>same</code> gave its result as a binding of the output. Impact calls only a function
     with an algorithm section (or an external one), so the result is now assigned in one.</li>
<li> Its check that the table was read as written called the impure
     <a href=\"modelica://Requirements.LinearAnalysis.hasModeColumn\">hasModeColumn</a> in an equation. Impact allows an
     impure call in an initial equation, not in an equation, and the check is about the data read at initialization,
     so it moved to the initial equations.</li>
</ul>
<p>
The example is now a case in the three regression lists, its 15 blocks' <code>y</code> and <code>margin</code> stored:
Dymola 2027x's and OpenModelica 1.27.1's references, and Dymola's in Impact's composite. Each tool passes 30/30 checks
against its reference, Impact against Dymola's with every difference exactly 0. No block changed, and no result of
any other example. No model conversion is needed: <code>conversion(noneFromVersion=\"0.20.1\")</code>.
</p>
</html>"));
  end Version_0_20_2;

  class Version_0_20_1 "Version 0.20.1 (Dec. 2, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>The CSV reader can stop the solver at every row.</b>
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">PartialSignalsFromFile</a> interpolates a Real
column linearly between rows. It makes the solver stop only where a Boolean or Integer column changes, or inside
a same-time group. A model that reads a file and has few or slow states can therefore take one step across a short
excursion of a Real column. A check reading that column never sees the limit crossed, although the value at an
output point inside the excursion is above it.
In Modelon Impact the requirement <code>v &le; 10</code> on a co-simulation trace stayed Satisfied over an excursion
to 10.04 lasting a few milliseconds, while its margin at the output point was &minus;0.079 (2026-12-02).
</p>
<ul>
<li> New parameter <code>rowEvents</code> (default <code>false</code>): with <code>true</code> every row's time is an
     event of the file. A Real column has its extremes on rows, and between two rows it crosses a fixed limit at
     most once, as does the difference of two columns. So a solver that stops at every row sees every crossing of a
     fixed limit, in every tool. The cost is one event per row. The default stays <code>false</code> so that a long
     file (a year of hourly rows) is not slowed down where no check needs it.</li>
<li> <a href=\"modelica://Requirements.Examples.Elementary.Sources.ShortExcursionFromFile\">Examples.Elementary.Sources.ShortExcursionFromFile</a>
     asserts that a 3 ms excursion is Violated with <code>rowEvents=true</code>. With <code>false</code> OpenModelica
     1.27.1 misses it, and its assertion fails. Like <code>LinearAnalysis.ModeTable</code>, it is checked by its
     assertion and is not a regression case.</li>
<li> The C reader's tests (<code>Resources/C-Sources/test</code>) check the event list with and without row events.</li>
</ul>
<p>
Internal: <code>Internal.CSV.File</code>'s constructor has a new input, <code>rowEvents</code>, and so does
<code>RequirementsCsv_open</code>. A model that calls the constructor directly, rather than through
<code>PartialSignalsFromFile</code>, must pass it. No model of the library and none of Chaperone's generated
readers does. With the default, every result is unchanged. No model conversion is needed:
<code>conversion(noneFromVersion=\"0.20.0\")</code>.
</p>
</html>"));
  end Version_0_20_1;

  class Version_0_20_0 "Version 0.20.0 (Nov. 30, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Eigenvalue checks over a mode table.</b> A finite-element modal run, or an experimental modal analysis, gives a
<em>mode table</em>: per mode a natural frequency, often a damping ratio, and the effective-mass fractions. Until
now the eigenvalue blocks read only a state matrix, so a mode table had to be turned into one, whose eigenvalues
were then recomputed. New in <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a>:
</p>
<ul>
<li> <a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a>: the predicates of
     <code>EigenvalueCheck</code> (real part, damping, frequency, time constant, optionally in a band) over the modes
     of a table. Its per-mode functions are the state-matrix route's, applied to each mode's eigenvalue
     <code>-&zeta;&omega; + j&omega;&radic;(1-&zeta;&sup2;)</code>, so the two routes give identical margins on the
     same modes.</li>
<li> <code>meffMin</code>: only the modes carrying at least that effective-mass fraction are checked. This is
     information a state matrix cannot carry.</li>
<li> A table without damping (<code>damped = false</code>): the frequency predicates are decided, and the real-part,
     damping and time-constant predicates are Undefined. The damping is unknown, and zero is never used in its
     place.</li>
<li> <a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">ModesWithinRegion</a>: the pole-region
     predicate over a table.</li>
<li> <a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a> and
     <a href=\"modelica://Requirements.LinearAnalysis.hasModeColumn\">hasModeColumn</a> read a mode table (an MA-HS-CSV
     file whose first column is the mode's number), in plain Modelica.
     <a href=\"modelica://Requirements.LinearAnalysis.eigenvaluesOfModes\">eigenvaluesOfModes</a> and
     <a href=\"modelica://Requirements.LinearAnalysis.stateMatrixOfModes\">stateMatrixOfModes</a> give a table's
     eigenvalues and its block-diagonal state matrix.</li>
</ul>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis.ModeTable\">Examples.Elementary.LinearAnalysis.ModeTable</a>
checks the six modes of a cantilever from a code_aster modal run (<code>Resources/Data/CantileverModes.csv</code>).
It asserts every block against its closed form, and the same property and margin as the state-matrix route on the
same modes. It runs with every assertion holding in Dymola 2027x and OpenModelica 1.27.1 (2026-11-30). Like
<code>LinearAnalysis.SecondOrder</code>, it is checked by its assertions and is not a regression case.
</p>
<p>
No existing block changed. No model conversion is needed: <code>conversion(noneFromVersion=\"0.19.0\")</code>.
</p>
</html>"));
  end Version_0_20_0;

  class Version_0_19_0 "Version 0.19.0 (Nov. 30, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>The uncertainty band.</b> A checked value often carries a known uncertainty: the discretisation error of a
field solver's KPI (a CFD wall temperature, an FE peak stress), or the interval of an uncertainty-quantification
study. Taken as an interval [y &minus; lower, y + upper], its question is whether the verdict could flip inside
it. The check blocks that compare with fixed limits answer it:
<a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a>,
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenRising\">WhenRising</a>,
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenFalling\">WhenFalling</a> and
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenChanging\">WhenChanging</a> extend the new
<a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">Interfaces.PartialUncertaintyBand</a>:
</p>
<ul>
<li> parameter <b>useUncertainty</b> (default false), inputs <b>rhoLow</b> and <b>rhoHigh</b>: the block's robustness
     at the pessimistic and the optimistic end of the interval. For a comparison with fixed limits the robustness
     is monotone in every value it reads, so these extremes are exact; the caller computes them (for
     <em>u &le; limit</em>: <code>rhoLow = limit &minus; (u + upper)</code>, <code>rhoHigh = limit &minus; (u &minus; lower)</code>).</li>
<li> output <b>inBand</b> (present if useUncertainty = true): true while the check is decided and
     rhoLow &lt; 0 &le; rhoHigh; the When blocks sample it with their decision.</li>
<li> Functions <a href=\"modelica://Requirements.LogicalFunctions.bandAnd\">bandAnd</a> and
     <a href=\"modelica://Requirements.LogicalFunctions.bandOr\">bandOr</a>: the band of a combination. A violated
     conjunction is in band only when no violation is certain; a satisfied one as soon as one element is.</li>
</ul>
<p>
Output y, output margin and Property are unchanged: the band is additional information. What to report for a
verdict inside its band is the evaluating tool's policy, not the model's. With useUncertainty = false (the
default) every block computes exactly what it did in 0.18.1. The examples are in
<a href=\"modelica://Requirements.Examples.Uncertainty\">Examples.Uncertainty</a>, every expected value asserted in
closed form.
</p>
<p>
Measured on 0.19.0 (2026-11-30):
</p>
<ul>
<li> Dymola 2027x: the full suite passes <b>705/705</b> checks (95 cases at the 100x rtol spread; <code>YearSmooth</code>
     disabled, as in every list): every example as before, and the four new ones against their Dymola references.</li>
<li> OpenModelica 1.27.1: the four new examples build, simulate and pass against their OpenModelica references.
     Over the whole list, 694/705 checks pass; the 11 that fail, in 5 cases (<code>ChecksInSlidingWindow.MaxDuration</code>,
     <code>SteadyState.CheckHeatExchanger</code>, <code>ViolationStatistics.Episodes</code> and <code>Gating</code>,
     <code>ChecksInFixedWindow.GreaterEqual</code>), fail identically on 0.18.1: none of these blocks changed, and the
     failures are not this release's.</li>
<li> Modelon Impact: the four new examples, and Chaperone's corpus with the band switched on (transient checks,
     When checks), in a workspace that holds this release.</li>
</ul>
<p>
<b>Stresses in MPa.</b> <a href=\"modelica://Requirements.Units.Conversions.to_MPa\">Units.Conversions.to_MPa</a> and
<a href=\"modelica://Requirements.Units.Conversions.from_MPa\">from_MPa</a>, asserted in
<a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a>:
the unit of the stresses a finite-element solver reports. The documentation of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> says how a
field solver's KPI series reaches a check.
</p>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.18.1\")</code>.
</p>
</html>"));
  end Version_0_19_0;

  class Version_0_18_1 "Version 0.18.1 (Nov. 19, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Bug fix: StableSignal's moving average in Dymola.</b>
<a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">StableSignal</a> computed its moving average as
<code>if windowFilled.y then (I - delay(I, window))/window else 0</code>. A tool may record the history of a
<code>delay()</code> in conditional code only while its branch is active; Dymola does (and warns), so the first
window's delayed values were missing and the average was wrong once the window had filled.
<a href=\"modelica://Requirements.Examples.Elementary.Margin.StableSignal\">Examples.Elementary.Margin.StableSignal</a>
failed its own closed-form asserts in every Dymola solver. The delay is now an unconditional equation,
<code>I_delayed = delay(I, window)</code>, and the if-expression uses <code>I_delayed</code>. Nothing else changed.
</p>
<p>
Measured on 0.18.0 with the fix:
</p>
<ul>
<li> Dymola 2027x with a full license runs every example. The full Dymola regression suite passes <b>649/649</b> checks
     (91 cases at the 100x rtol spread; <code>YearSmooth</code> disabled, as in every list), and every case now has a
     Dymola reference. The 8 examples the Dymola 2026x license refused, <code>SignalsFromFile</code>,
     <code>StepResponse_SecondOrder</code>, <code>CheckHeatExchanger</code> and the examples of 0.12.0/0.13.0, 20 in
     all, carried Modelon Impact's reference until now and carry Dymola 2027x's (2026-11-19).</li>
<li> <code>StepResponse.SecondOrder</code> and <code>Margin.StableSignal</code> run under Dassl in the Dymola list: at the
     regression's rtol of 1e-4 Cvode trips their own asserts. <code>CheckPumpingSystem</code> compares its relay
     signals by accumulated |difference|, and <code>CheckHeatExchanger</code> has a tolerance for its two rate signals,
     which end near zero. Each setting has its measured reason in the case list.</li>
<li> Modelon Impact: the three examples that use the block (<code>ChecksInFixedWindow.StableSignal</code>,
     <code>Margin.StableSignal</code>) or changed below (<code>Margin.Gated</code>) give trajectories bit-identical to
     their stored Impact references, with no assert violated (2026-11-20).</li>
<li> <b>Margin.Gated and Margin.StableSignal now build in OpenModelica 1.27.1.</b> They asserted inside an if-equation
     within a when-equation, which omc cannot lower (\"BackendDAECreate.lowerWhenEqn: equation not handled\"). Each assert
     now carries its own guard, <code>assert(noEvent(not active or check), ...)</code>, the form the other Margin examples
     use; the checks are the same. In omc both run under dassl (cvode restarts at every sample of the asserts and crawls)
     and pass against their references.</li>
</ul>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.18.0\")</code>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Version_0_18_1;

  class Version_0_18_0 "Version 0.18.0 (Nov. 19, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>StableSignal's derivative filter.</b> <a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">StableSignal</a>
approximates du/dt with a first-order filter of time constant <code>Td</code>. Its default is now <b>0.1 s</b>; it was 1 s,
the fixed value of the block's original. A filter as long as the window smears every move faster than Td, and the check
then reads the net change rather than the travel: on a level with an inverse response over a 1 s window the block read
0.053 m/s for a travel of 0.109 m/s per second (Chaperone, 2026-11-19), a pass where the signal violated the limit.
The block's documentation has a new section, <em>Choosing Td</em>: Td at most a tenth of the fastest movement to be counted
and a hundredth of the window, the gain on a sine, and why not smaller than needed.
</p>
<p>
Results change for a model that uses StableSignal without setting <code>Td</code>, by the filter's gain
<code>1/sqrt(1 + (&omega; Td)&sup2;)</code> on its movements, and a long run of a slow signal becomes more sensitive to the
solver's tolerance. To keep the old results, set <code>Td = 1</code>.
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.StableSignal\">Examples.Elementary.ChecksInFixedWindow.StableSignal</a>
does so, as the rule gives for its windows of minutes: with the new default its final average moved by 0.26 % at 100 times
the rtol (0.01 % with Td = 1 s; Modelon Impact, 2026-11-19), so its results and references are unchanged.
</p>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.17.0\")</code>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Version_0_18_0;

  class Version_0_17_0 "Version 0.17.0 (Nov. 9, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Phasors.</b> The new package <a href=\"modelica://Requirements.Units.Phasors\">Units.Phasors</a> transforms a phasor
between its two coordinate systems, in both directions, so that a requirement can name a phasor's magnitude, phase angle,
real part or imaginary part whichever form the model carries it in:
</p>
<ul>
<li> rectangular to polar: <code>magnitude(re, im)</code> and <code>phaseAngle(re, im)</code>, in (-pi, pi];</li>
<li> polar to rectangular: <code>realPart(r, phi)</code> and <code>imaginaryPart(r, phi)</code>;</li>
<li> <code>wrapAngle(phi)</code>, to (-pi, pi], and <code>phaseDifference(phi1, phi2)</code>, the phase angle of one
     phasor relative to another, wrapped.</li>
</ul>
<p>
The magnitude is the one the model carries: the MSL's quasi-static phasors are RMS phasors.
<a href=\"modelica://Requirements.Examples.Elementary.Units.Phasors\">Examples.Elementary.Units.Phasors</a> asserts every
function, its agreement with <code>Modelica.ComplexMath.abs</code> and <code>arg</code>, and the round trip. The functions
follow Chaperone's phasor signals (Chaperone, <code>Planning/MSL_PHRASEBOOK_SURVEY.md</code>, step 5). No existing class
changed.
</p>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.16.0\")</code>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Version_0_17_0;

  class Version_0_16_0 "Version 0.16.0 (Nov. 9, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Display units for the quantities of the MSL's components.</b>
<a href=\"modelica://Requirements.Units\">Units</a> gains fifteen non-SI unit types and their conversion functions
(<code>from_&lt;unit&gt;</code> and <code>to_&lt;unit&gt;</code>), for units an engineer writes a requirement in. The
Modelica Standard Library defines none of them:
</p>
<ul>
<li> Electrical: <code>kOhm</code>, <code>MOhm</code> and <code>mOhm</code> (resistance); <code>uF</code>, <code>nF</code>
     and <code>pF</code> (capacitance); <code>kV.A</code> (apparent power); <code>kvar</code> (reactive power).</li>
<li> Thermal and fluid properties: <code>kJ/(kg.K)</code> (specific heat capacity); <code>g/cm3</code> (density);
     <code>mPa.s</code> (dynamic viscosity).</li>
<li> Mechanical: <code>cm2</code> and <code>mm2</code> (area).</li>
<li> Magnetic: <code>mT</code> (magnetic flux density).</li>
<li> Rates: <code>bar/s</code> (a pressure slope, <code>Modelica.Units.SI.PressureSlope</code>, whose display unit it is).</li>
</ul>
<p>
A charge in ampere hours needs no new function: <code>Modelica.Units.Conversions.from_Ah</code> converts it.
<a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a>
asserts each factor and each round trip. The choice follows a survey of the units of the parameters and variables of
the MSL's components (Chaperone, <code>Planning/MSL_PHRASEBOOK_SURVEY.md</code>, step 4). No existing class changed.
</p>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.15.0\")</code>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Version_0_16_0;

  class Version_0_15_0 "Version 0.15.0 (Nov. 9, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Display units for the quantities of the MSL's connectors.</b>
<a href=\"modelica://Requirements.Units\">Units</a> gains nine non-SI unit types and their conversion functions
(<code>from_&lt;unit&gt;</code> and <code>to_&lt;unit&gt;</code>), for units an engineer writes a requirement in. The
Modelica Standard Library defines none of them:
</p>
<ul>
<li> <code>deg/s</code> and <code>deg/s2</code>: angular velocity and acceleration in degrees.</li>
<li> <code>l/min</code> and <code>m3/h</code>: volume flow rates.</li>
<li> <code>kJ/kg</code>: specific enthalpy.</li>
<li> <code>g/kg</code>: mass fraction (humidity ratios). It converts to
     <code>Modelica.Media.Interfaces.Types.MassFraction</code> (kg/kg), the type Modelica.Fluid's ports carry.</li>
<li> <code>mH</code> and <code>uH</code>: inductance.</li>
<li> <code>mWb</code>: magnetic flux.</li>
</ul>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a>
asserts each factor and each round trip. The choice follows a survey of the units the MSL's connectors carry
(Chaperone, <code>Planning/MSL_PHRASEBOOK_SURVEY.md</code>). No existing class changed.
</p>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.14.0\")</code>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Version_0_15_0;

  class Version_0_14_0 "Version 0.14.0 (Oct. 26, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>A file chosen at run time: the CSV reader in an exported FMU.</b>
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> has a new
parameter, <code>runTimeFileName</code> (default <code>\"\"</code>). When it is not empty, the reader opens that file
(an absolute path) instead of <code>fileName</code>.
</p>
<ul>
<li> <b>Why.</b> A tool resolves <code>fileName</code> with <code>loadResource</code> when it translates the model, and
     evaluates a String parameter. Modelon Impact (OCT) fails the translation when the file does not exist yet, and
     exports <code>fileName</code> as a constant. A check model could therefore not be compiled once and run on data
     produced later.</li>
<li> <b>How.</b> <code>runTimeFileName</code> carries <code>Evaluate=false</code>. In an FMU exported by Modelon Impact
     it is <code>causality=\"parameter\" variability=\"fixed\"</code> (FMI 2.0 and 3.0, Model Exchange and
     Co-Simulation) and is set before initialization.</li>
<li> <b>The other way</b>, documented in the block: a tool that exports an FMU copies the file named by
     <code>fileName</code> into the FMU's <code>resources</code> directory and reads it from there at run time;
     replacing that copy changes the data. A file with the header row only fails at initialization, so a
     packaged placeholder never yields a result.</li>
<li> <b>Bug fix in an example.</b> The hand-written reader of
     <a href=\"modelica://Requirements.Examples.Elementary.Sources.SignalsFromFile\">Examples.Elementary.Sources.SignalsFromFile</a>
     still read its Boolean and Integer columns in <code>when {time &gt;= pre(nextTimeEvent), initial()}</code>, the time event that
     0.13.1 replaced in <code>PartialSignalsFromFile</code> because OCT can drop it as already past and then hold every discrete
     column for the rest of the run. It now uses the base block's state event, <code>when {fileEvent, initial()}</code>, as the
     reader's documentation and Chaperone's generated readers do. The example's own data has no near-coincident events, so
     its result does not move.</li>
</ul>
<p>
<b>Measured on Modelon Impact (2026-10-26).</b> The library's full suite passes 649/649 checks (91 cases, 100x rtol spread) on 0.14.0; the changed example's case passes 9/9 with zero deviation. The example <code>SignalsFromFile</code>, exported as an FMU by Impact (FMI 2.0 and 3.0, Model Exchange and Co-Simulation), reads another file through <code>reader.runTimeFileName</code> in FMPy 0.3.32 and PyFMI 2.23: on a file whose cabin temperature stays at or below 26 degC its first requirement turns satisfied, as it must. Replacing the packaged file works with FMI 2.0 FMUs. Impact's FMI 3.0 FMUs keep the importer's resource path without copying it, so an importer that frees it (FMPy) finds no packaged file; <code>runTimeFileName</code> does not use that path and works with both versions. OpenModelica and Dymola were not run for this release (neither is in the test container); the change adds a parameter and an if-expression in a parameter binding only.
</p>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.13.2\")</code>.
</p>
</html>"));
  end Version_0_14_0;

  class Version_0_13_2 "Version 0.13.2 (Oct. 24, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>OpenModelica builds and simulates every example.</b> The 21 examples OpenModelica 1.27.1 could not build (the 14 that use a
sliding-window block, the 7 that use an FFT check) build and simulate in it, with the new and the old frontend. Two
code-generation limits of omc are worked around without changing what any block computes:
</p>
<ul>
<li> <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>: the 12 when-clauses that assign
     the sliding-window buffer record (array fields) are in algorithm sections. omc has no runtime support for a record
     equation with array components in a when-equation (\"No runtime support for this record assignment\"); the
     assignment form is supported.</li>
<li> <code>ChecksInFixedWindow_withFFT.Internal.FFT</code>: the FFT-computation when-clause is in the block's algorithm
     section, after the statement that stores the last sample, the order the equation sorting gave it before. omc could
     not lower the if-equation around <code>saveFFTonFile</code> inside a when-equation
     (\"lowerWhenEqn: equation not handled\").</li>
</ul>
<p>
No result moves: Dymola 2026x passes its full regression suite (317/317) against the stored references, and Modelon
Impact passes its full suite (649/649 checks, 91 cases at the 100x rtol spread), with trajectories bit-identical to those
before the change on all 91 cases (2026-10-23). Every example now runs in Dymola (within its license), OpenModelica and
Modelon Impact. The version is raised to mark the change of code, not of capability.
</p>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.13.1\")</code>.
</p>
</html>"));
  end Version_0_13_2;

  class Version_0_13_1 "Version 0.13.1 (Oct. 21, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Bug fix: the CSV reader stopped at an event due a few ulps after another.</b>
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> woke at the file's
events with <code>when {time &gt;= pre(nextTimeEvent), initial()}</code>, a time event. When that time event was due a few
ulps after another event of the model, OCT treated it as already past, did not schedule it, and never evaluated the
condition again: the reader stopped, and every Boolean and Integer column held its value for the rest of the run, without
an error or a warning. Real columns were unaffected. In a year of the TIER plant it happened twice:
</p>
<ul>
<li> at 28248 s, between two rows of the file 3.1e-10 s apart (two events of the plant in one instant, written with
     times that differ in the last digits);</li>
<li> at 1322822 s, between a timer of the check model (10 min after an event of the file) and the file's row of the
     plant's own timer for the same instant, 2.3e-8 s later: the two timers started from times that differ in the last
     digits. No change to the file can prevent this one.</li>
</ul>
<p>
Three changes:
</p>
<ul>
<li> The reader wakes on <code>fileEvent = clock &gt;= pre(nextTimeEvent)</code>, with <code>clock</code> a state equal to
     <code>time</code>: a state event, which the integrator locates whatever other events are due. A block extending
     <code>PartialSignalsFromFile</code> reads its Boolean and Integer columns in <code>when {fileEvent, initial()}</code>
     (the documented pattern; Chaperone generates it). The old condition still compiles but has the old weakness.</li>
<li> A state event is located only to the integrator's tolerance, possibly a hair before the row: a query time within a
     relative 1e-10 of a row's time (the tolerance of <code>Modelica.Blocks.Tables</code>) is that row's time.</li>
<li> Rows within a relative 1e-10 of the first row of their group are one event group at that row's time. The file
     itself is not changed.</li>
</ul>
<p>
A file without such rows reads as before, and events, values on either side of an event and slopes follow from the
groups as before.
</p>
<h4>Where it showed</h4>
<ul>
<li> The TIER plant study (Chaperone, two-run workflow): over a year, every requirement condition read from a Boolean
     column froze, first after 28248 s and, with only the grouping fixed, after 1322822 s. The week's file has no such
     instant.</li>
<li> <code>Resources/C-Sources/test/test_requirements_csv.py</code> checks the C reader against its Python twin
     (Chaperone's <code>mahscsv.py</code>, which has the same rules): a corpus file with rows a few ulps apart, probes just
     before and after every event, the TIER case, and a query a hair before an event. It found the twin through
     ModCheck, where it no longer is; it now looks in Chaperone (<code>$CHAPERONE_DIR</code> or the sibling checkout).</li>
</ul>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.13.0\")</code>.
</p>
</html>"));
  end Version_0_13_1;

  class Version_0_13_0 "Version 0.13.0 (Oct. 20, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Check blocks from the Modelica Buildings_Requirements library.</b> LBNL's
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">Buildings_Requirements</a> library (D. Blum,
E. Zanetti, M. Wetter) builds templates for HVAC requirements on this library's predecessor. Three of its four blocks are
ported into <a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>:
</p>
<ul>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a>: a Real input within constant limits.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.GreaterEqual\">GreaterEqual</a>: one Real input at least another,
     for example a temperature against its set point.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">StableSignal</a>: a signal does not oscillate,
     measured by the moving average of |du/dt| over a window, without the state events of a test on changes of direction.</li>
</ul>
<p>
Each has a <code>condition</code> input and a <code>delayTime</code> after each of its rising edges before the check applies,
which skips the transient after a plant switches on. Changes from the originals:
</p>
<ul>
<li> They are check blocks: they output <code>Property</code> and <code>margin</code> (with <code>scale</code>) like every other
     check block, and feed <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> and its violation
     statistics. The originals contained a complete requirement each, with its own <code>inner ObservationID</code>.</li>
<li> Four-valued logic: an inactive check is Undefined; the originals reported Undecided. StableSignal is Undecided during
     the first window of a phase, while its average does not yet cover a full window.</li>
<li> StableSignal's hysteresis is a parameter <code>h</code>, default 0, so that the sign of the margin is the verdict;
     the original fixed it to a twentieth of the limit. The derivative filter's time constant is a parameter.</li>
<li> StableSignal's moving average is the difference of the integral of |du/dt| over the window, not
     <a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">SignalAnalysis.MovingAverage</a>, which integrates
     <code>u - delay(u, T)</code> and keeps every numerical error: at the regression's loose tolerance (rtol 1e-4) the
     original's average drifted by up to 3e-3 1/s on a value of 3e-3 under a pulsed condition; the difference of the
     integral moved by 1e-4 on 0.018.</li>
<li> StableSignal's derivative filter always sees u and starts in steady state. The original held its input at 0
     while inactive; the step at the start of each phase left a derivative spike at the edge of the first full window,
     and a temperature in kelvin read as unstable (0.8 K/s over 6 min) for a few seconds after every start. Found on
     the TIER plant study.</li>
<li> No dependency on the Buildings library: the blocks use the MSL and this library only.</li>
</ul>
<p>
The fourth block, <code>MinimumDuration</code>, is not ported. It is
<a href=\"modelica://Requirements.ChecksInFixedWindow.MinDuration\">MinDuration</a> with <code>condition = u</code> and
<code>check = true</code>: every true phase of <code>u</code> must last at least <code>durationMin</code>.
</p>
<h4>Examples and verification</h4>
<ul>
<li> <code>Examples.Elementary.ChecksInFixedWindow.WithinBand</code>, <code>.GreaterEqual</code> and <code>.StableSignal</code> are the
     originals' validation models with the same instances, each check feeding a requirement with statistics. Both were run
     in Modelon Impact and the verdicts compared at 3999 instants per requirement: identical for all 14 requirements, except
     Undecided &rarr; Undefined while a check does not apply.</li>
<li> <code>Examples.Elementary.Margin.Gated</code> asserts WithinBand's and GreaterEqual's margins in closed form behind a pulsed
     condition and a delay, and the statistics of the violations; <code>Examples.Elementary.Margin.StableSignal</code> asserts
     the moving average of a sine's |du/dt| and the margin, and shows the hysteresis.</li>
<li> The five examples are cases of the Impact regression list, with Impact references.</li>
</ul>
<p>
The ported code is covered by the Buildings library's license; see
<a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
No model conversion is needed: <code>conversion(noneFromVersion=\"0.12.1\")</code>; no existing block changed.
</p>
</html>"));
  end Version_0_13_0;

  class Version_0_12_1 "Version 0.12.1 (Oct. 19, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Bug fix: DelayedRising at coincident events.</b>
<a href=\"modelica://Requirements.LogicalBlocks.DelayedRising\">LogicalBlocks.DelayedRising</a> assigned its output in a
<code>when</code>/<code>elsewhen</code> chain: a rising edge of <code>u</code> started the duration, the end of the
duration set <code>y = true</code>, a falling edge set <code>y = false</code>. When <code>u</code> fell at the instant the
duration ran out, both conditions became true in the same event iteration, only the first branch ran, and since
<code>not u</code> was then already true it never had a rising edge: <code>y</code> stayed true while <code>u</code> was
false, until the next rising edge of <code>u</code>. Whether this happened depended on the order in which the tool handled
the two events. Modelon Impact did it; Dymola did not.
</p>
<p>
The block is now <code>y = u and time &gt;= startTime + duration</code>, with <code>startTime</code> the instant of the
last rising edge of <code>u</code>. <code>y</code> is never true while <code>u</code> is false, in any tool, and an input
that is true for exactly <code>duration</code> does not make <code>y</code> true. The interface and every other behaviour
are unchanged.
</p>
<h4>Where it showed</h4>
<ul>
<li> <a href=\"modelica://Requirements.Examples.BackupPowerSupply.MainPowerSupplyRequirements\">Examples.BackupPowerSupply.MainPowerSupplyRequirements</a>:
     the on phases of the main power supply are exactly 10 s long, and R8 (<em>available again when on for more than 10
     consecutive seconds</em>) uses <code>DelayedRising(On, 10 s)</code>. The example's documented verdict is untested; on
     Modelon Impact R8 was violated at 55 s, because <code>during4</code>'s condition stayed true from 50 s to 60 s. It is
     untested now.</li>
<li> The regression references of that example on Impact (the composite list and the Impact-only list; it has no Dymola
     or OpenModelica reference, which recorded the faulty behaviour) were re-stored: <code>MPS.during4.y</code> and
     <code>MPS.duringAny4.y</code> moved, nothing else. The full Impact suite passed 561/563 before, with exactly those two
     failing, and 563/563 after; the Impact-only list 61/63 before and 63/63 after.</li>
<li> Found by ModCheck's requirements corpus: <code>TC-SYS-MainPowerSupply</code>'s REQ-8 is untested again on Impact.
     The other two corpus items with <code>DelayedRising</code> are unchanged.</li>
</ul>
<p>
No model conversion is needed: <code>conversion(noneFromVersion=\"0.12.0\")</code>.
</p>
</html>"));
  end Version_0_12_1;

  class Version_0_12_0 "Version 0.12.0 (Oct. 19, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Violation statistics.</b> For a long run a verdict is not enough: a requirement violated once for a second and one
violated every summer afternoon are both <em>violated</em>. The new block
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> answers three questions per
requirement: how often was it violated, what was the worst violation and when, and what was the longest violation.
No existing output, log line or regression reference changed.
</p>
<h4>The block</h4>
<ul>
<li> Inputs: the check's <code>property</code>, and optionally its <code>margin</code> (new connector
     <a href=\"modelica://Requirements.Interfaces.MarginInput\">Interfaces.MarginInput</a>).</li>
<li> Outputs: <code>nViolations</code>, <code>totalDuration</code>, <code>violatedFraction</code>,
     <code>longestDuration</code> and <code>tLongestStart</code>, <code>worstMargin</code> and <code>tWorst</code>, the same
     for the current episode, and <code>currentDuration</code>. Every output holds its final value without
     <code>terminal()</code>.</li>
<li> A violation is a phase with <code>property = Violated</code>, not one with a negative margin. A margin is
     provisional while the check is <code>Undecided</code>, so the worst margin is taken over the decided phases only.
     This is the rule the verdict follows.</li>
<li> <code>mergeGap</code> and <code>minDuration</code> stop a signal that hovers at its limit from counting as hundreds
     of violations. They change the count and the longest episode, never the total.</li>
<li> Counting and timing cost no extra events: the property only changes at events the check produces anyway.</li>
</ul>
<h4>The worst margin</h4>
<ul>
<li> <b>Continuous</b> (default): <a href=\"modelica://Requirements.Internal.ContinuousWorst\">Internal.ContinuousWorst</a>
     extends <a href=\"modelica://Modelica.Blocks.Math.ContinuousSignalExtrema\">Modelica.Blocks.Math.ContinuousSignalExtrema</a>.
     A state event fires at every local extremum of the margin, without sampling. Three changes from the MSL block:
     <ul>
     <li>only the decided phases count;</li>
     <li>the worst value is also tracked per episode;</li>
     <li>the final value does not depend on <code>terminal()</code>, which Modelon Impact evaluates to false.</li>
     </ul>
     The filter time constant <code>T</code> defaults to 0.01 s, not the MSL block's 1 &micro;s. At 1 &micro;s the
     event indicator near an extremum is below the solver tolerance, and the solver reports chattering. Choose
     <code>T</code> as about a thousandth of the margin's time scale (60 s for a year).</li>
<li> <b>Ratchet</b>: an event only when the margin falls a <code>resolution</code> (default 0.01) below the least value
     so far. The result is within <code>resolution</code> of the exact value.
     <a href=\"modelica://Modelica.Blocks.Math.SignalExtrema\">Modelica.Blocks.Math.SignalExtrema</a> was considered and
     not used: it samples, and is no more accurate than the stored result.</li>
<li> Measured on Impact, a year with hourly output and a 0.1 K, 10-minute ripple on a room temperature
     (<code>Examples.Elementary.ViolationStatistics.YearRipple*</code>):
     <table border=1 cellspacing=0 cellpadding=2>
     <tr><th>Model</th><th>Run time</th><th>State events</th><th>Episodes</th><th>Worst margin</th></tr>
     <tr><td>no statistics</td><td>9.0 s</td><td>2,804</td><td>&mdash;</td><td>&mdash;</td></tr>
     <tr><td>continuous</td><td>96.7 s</td><td>219,103</td><td>374</td><td>&minus;3.0844</td></tr>
     <tr><td>ratchet</td><td>31.1 s</td><td>64,991</td><td>374</td><td>&minus;3.0800</td></tr>
     </table>
     On a smooth margin the continuous method is cheap: two events a day. On an oscillating one the ratchet is three
     times cheaper.</li>
</ul>
<h4>Statistics in the log</h4>
<ul>
<li> <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> and
     <a href=\"modelica://Requirements.Verify.BooleanRequirement\">BooleanRequirement</a> have a new tab Statistics:
     <code>computeStatistics</code> (default false), <code>useMargin</code> with a conditional <code>margin</code>
     input, and the block's parameters.</li>
<li> A requirement with statistics writes a second line to the log file beside its verdict:
     <code>Statistics,&lt;observation&gt;,&lt;requirement&gt;,&lt;n&gt;,&lt;total&gt;,&lt;fraction&gt;,&lt;longest&gt;,&lt;longest
     from&gt;,&lt;worst&gt;,&lt;worst at&gt;,&lt;minDuration&gt;,&lt;mergeGap&gt;</code>. The worst-margin fields are empty without
     margin. The two filters are included so that a reader can recompute the statistics from the stored result. It is a separate line, not columns added to the verdict line,
     because the verdict line ends with free text, and a reader would take any added columns for part of the text.</li>
<li> <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> prints a <em>Violation
     statistics</em> section in its summary, on the console and in the HTML report.</li>
<li> <code>Internal.printViolationsToLogFile</code> no longer takes a <code>Statistics</code> line of the same
     requirement for its own verdict line when it checks whether that line is already written.</li>
</ul>
<h4>Examples</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics\">Examples.Elementary.ViolationStatistics</a>:
</p>
<ul>
<li> <code>Sine</code>, <code>Episodes</code> and <code>Gating</code> assert every output against closed-form values.</li>
<li> <code>RequirementLog</code> shows the log and the summary.</li>
<li> The <code>Year*</code> models run a year and measure the cost of the two methods.</li>
</ul>
<p>
The first four are cases in the Impact regression list, with Impact's own references. <code>YearSmooth</code> is in
the list but disabled: its stored result has every event row and would be as large as the rest of the list. Full
Impact suite afterwards: 563/563 checks, every existing case unchanged.
</p>
<h4>Changes</h4>
<ul>
<li> New: <code>Verify.ViolationStatistics</code>, <code>Interfaces.MarginInput</code>,
     <code>Types.WorstMarginMethod</code>, <code>Internal.ContinuousWorst</code>, <code>Internal.RatchetWorst</code>,
     <code>Internal.StatisticsLogger</code>, <code>Internal.printStatisticsToLogFile</code>,
     <code>Examples.Elementary.ViolationStatistics</code>.</li>
<li> <code>Interfaces.PartialRequirement</code>: the Statistics tab (no change while <code>computeStatistics = false</code>).</li>
<li> <code>Internal.printViolationsToLogFile</code>, <code>Internal.printViolationsToOutput</code>: as above.</li>
<li> <code>conversion(noneFromVersion=\"0.11.1\")</code>: no model needs conversion.</li>
</ul>
</html>"));
  end Version_0_12_0;

  class Version_0_11_1 "Version 0.11.1 (Oct. 16, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>A steady-state check example, the verdict printed once, self-contained documentation.</b>
No requirement semantics changed.
</p>
<h4>New example</h4>
<p>
<a href=\"modelica://Requirements.Examples.SteadyState.CheckHeatExchanger\">Examples.SteadyState.CheckHeatExchanger</a> checks the
steady-state requirements of the MSL heat exchanger in a plain simulation and prints them with
<a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a>, in any Modelica tool. It extends
<code>HeatExchangerSimulation</code>, which stays a plant without requirement blocks.
</p>
<ul>
<li> A requirement block reports a violation if its property is <code>Violated</code> at any instant, but a
     steady-state requirement is about the settled operating point. Each requirement is therefore written as
     <code>during(steady, check)</code>: <code>Undefined</code> (not applicable) while the run is still moving.</li>
<li> <code>steady</code> holds in the last quarter of the run while both outlet temperatures change by less than
     <code>dTdtMax</code>; the rates come from <code>SignalAnalysis.ApproximateDerivativeWithFilter</code>.</li>
<li> <code>R0_settled</code> checks that the run has settled. If it has not, R0 is violated and the other
     requirements stay untested instead of being judged on a transient value.</li>
<li> The standard <code>PrintViolations</code> suffices: a steady-state verdict is taken at the end of the run
     like any other.</li>
</ul>
<h4>Bug fix: the verdict printed twice</h4>
<p>
Modelon Impact evaluates the when-equations that take the verdict twice at the event instant (with
<code>useEvaluationTime = true</code>, at <code>evaluationTime</code>; observed 2026-10-16, also with
<code>evaluationTime</code> before the stop time). Every requirement then wrote its line to the log file twice and
<code>PrintViolations</code> printed the summary twice, the second time with every requirement counted double
(\"2 of 6\" for three requirements). The satisfaction percentage was not affected. Both writes are now idempotent:
</p>
<ul>
<li> <code>Internal.printViolationsToLogFile</code> skips a requirement whose line is already in the log file.</li>
<li> <code>Internal.initializeLogFile</code> also removes the HTML report of an earlier run (new input
     <code>htmlFile</code>, default <code>\"\"</code> = none), and <code>Internal.printViolationsToOutput</code>
     returns at once when the report already exists: the summary is printed once per run.</li>
</ul>
<p>
A tool that evaluates the when-equations once (Dymola, OpenModelica, and every tool at <code>terminal()</code>)
behaves as before. No stored regression signal moved: the full Impact suite passed 488/488 checks afterwards.
</p>
<h4>Documentation</h4>
<ul>
<li> The documentation is self-contained. The relation to the verification framework the library is used in is
     explained once, in the <a href=\"modelica://Requirements.UsersGuide\">User's Guide</a>; the rest of the documentation does not refer to it.</li>
<li> <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a> explains the two steps of a linear-analysis requirement
     (linearize in a tool, check in Modelica), the routes for producing the state-matrix file in different Modelica
     tools, from an FMU and from Python, and gives a template check model.</li>
<li> The repository <a href=\"https://github.com/MBILLC/Requirements\">MBILLC/Requirements</a> is public; the
     User's Guide and the Contact page link to it.</li>
</ul>
<h4>Changes</h4>
<ul>
<li> <code>Examples.SteadyState.CheckHeatExchanger</code>: new example.</li>
<li> <code>Internal.initializeLogFile</code>: new input <code>htmlFile</code> (default <code>\"\"</code>);
     <code>Verify.PrintViolations</code> passes its <code>htmlFile</code>.</li>
<li> <code>Internal.printViolationsToLogFile</code>, <code>Internal.printViolationsToOutput</code>: idempotent.</li>
<li> <code>conversion(noneFromVersion=\"0.11.0\")</code>: no model needs conversion.</li>
</ul>
</html>"));
  end Version_0_11_1;

  class Version_0_11_0 "Version 0.11.0 (Sept. 16, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Eigenvalue predicates over a linearization.</b> A linearization is a tool operation, not a simulation,
so no check model computes a plant's eigenvalues inside the run that produces them. The new package
<a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a> therefore reads the state matrix from a MATLAB v4
file written after the linearization (<code>readStateMatrix</code>, through
<code>Modelica.Utilities.Streams.readRealMatrix</code>), folds its eigenvalues into modes with an integrator rule and
a parasitic cut (<code>modes</code>, the plant's expected slowest and fastest time constants), and evaluates the
predicates as constants over a nominal run:
<a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> (a real-part, damping,
frequency or time-constant bound over every mode, optionally in a frequency band;
<code>Types.EigenMetric</code>) and
<a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a> (a polygon of
the (Re, Im) plane), each with <code>Property</code> and <code>margin</code>. The package documentation describes how
to produce the file in different Modelica tools, from an FMU, or from Python. The frequency-response family has no
Modelica side, by decision (see the package's documentation).
<a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis\">Examples.Elementary.LinearAnalysis</a> asserts
the blocks on a shipped second-order matrix against its closed forms.
</p>
<h4>Changes</h4>
<ul>
<li> <code>Types.EigenMetric</code>: new enumeration.</li>
<li> <code>LinearAnalysis</code>: new package (<code>readStateMatrix</code>, <code>modes</code>, <code>EigenvalueCheck</code>,
     <code>EigenvaluesWithinRegion</code> and their functions).</li>
<li> <code>Examples.Elementary.LinearAnalysis</code>: <code>SecondOrder</code>; <code>Resources/Data/SecondOrderLinearization.mat</code>.</li>
<li> <code>conversion(noneFromVersion=\"0.10.0\")</code>: no model needs conversion; no existing block changed.</li>
</ul>
</html>"));
  end Version_0_11_0;

  class Version_0_10_0 "Version 0.10.0 (Sept. 16, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Step-response metrics.</b> The classic control requirements -- overshoot, undershoot, rise time, delay
time, settling time, steady-state error, damping ratio, decay ratio -- as blocks:
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">SignalAnalysis.StepResponse</a> computes the
running metrics of a response <code>u</code> after a step of a signal <code>r</code>, sampled at
<code>samplePeriod</code> (at the half-periods, off a result grid of the same period): the step as a change of
<code>r</code> between two samples (of at least <code>threshold</code>), its window to the next step or
<code>T_window</code> after it, the target the stepping signal after the step or a reference input
(<code>Types.StepTarget</code>), the peak and its instant, the level crossings interpolated between samples,
the last exit from the settling band, the current deviation, the extrema beyond the target and the damping
and decay ratios from them;
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">ChecksInFixedWindow.StepResponseCheck</a>
bounds one metric (<code>Types.StepMetric</code>) and emits <code>Property</code> and <code>margin</code>:
Undefined before the first step, Undecided from the step to the earliest sample the bound is provably met or
broken, decided at the window's close otherwise, the margin following the running metric. Where the same metrics are
also evaluated on the stored trajectory after the run, the blocks agree with that evaluation to one sampling
period.
<a href=\"modelica://Requirements.Examples.Elementary.StepResponse\">Examples.Elementary.StepResponse</a>
asserts the blocks against the closed forms of a second-order step response and a disturbance.
</p>
<p>
Measured on the way: a sampled block whose period equals the result grid makes OpenModelica's CVODE runtime
stall on an event and an output point 1e-14 s apart (an endless <em>desired step too small</em>); the blocks
therefore sample at the half-periods. The 6000 sample events of a 6 s run restart the solver every
millisecond and its accumulated error is what the sampled block sees: the second-order example's peak reads
0.2 % low against the closed form under OpenModelica's cvode and 0.3 % low under Modelon Impact's CVode (0.9 % at
rtol 1e-4), where dassl, ida and Impact's Radau5ODE reproduce it at every tolerance (measured; the
tolerances of the example's asserts say so, and the regression lists run it under dassl on OpenModelica and under
Radau5ODE on Impact). Choose a solver that is not degraded by frequent sample events when the peak matters. The example's two states carry
<code>nominal</code> values (0.1 and 0.5) so the absolute tolerance is scaled to the 0.1 m step; it helps CVode a
little at 1e-6 and not at 1e-4. When the block reads a plant's stored trajectory in a second run (through
<code>Sources.PartialSignalsFromFile</code>, with no solver error between plant and check), it agrees with an
evaluation on that trajectory on both tools.
</p>
<h4>Changes</h4>
<ul>
<li> <code>Types.StepTarget</code>, <code>Types.StepMetric</code>: new enumerations.</li>
<li> <code>SignalAnalysis.StepResponse</code>, <code>ChecksInFixedWindow.StepResponseCheck</code>: new blocks.</li>
<li> <code>Examples.Elementary.StepResponse</code>: <code>SecondOrder</code>, <code>Disturbance</code>.</li>
<li> <code>conversion(noneFromVersion=\"0.9.1\")</code>: no model needs conversion; no existing block changed.</li>
</ul>
</html>"));
  end Version_0_10_0;

  class Version_0_9_1 "Version 0.9.1 (Sept. 15, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>The MA-HS-CSV reader's derivative at the file's last row.</b>
<a href=\"modelica://Requirements.Internal.CSV.getRealDer\">Internal.CSV.getRealDer</a> (the <code>derivative</code>
annotation of <code>getReal</code>, in <code>Resources/Include/RequirementsCsv.h</code>) returned 0 at the file's last
row, as it does beyond the file's range where the last row is held. A check model that reads a file to its end is
evaluated at exactly that instant, so every derived signal (<code>SignalAnalysis.ExactDerivative</code> on a reader
output) dropped to 0 in the run's final stored row and a check on a derivative could read a spurious edge there
(a zero-length excursion out of an altitude-rate envelope at the stop time, for instance). At the last row the function now returns the slope of the segment ending at it (at the
first row of a final event group), as the left side of an event does; beyond the file's range it is still 0. The
ctypes test (<code>Resources/C-Sources/test</code>) probes every row instant, the last included, against the Python
reader, which changed the same way. No other behaviour changes; no stored reference of this library moves.
</p>
</html>"));
  end Version_0_9_1;

  class Version_0_9_0 "Version 0.9.0 (Sept. 15, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Margins.</b> Every check block exposes how far the check is from its limit: output <b>margin</b> =
<em>robustness</em>/<b>scale</b>, with <em>robustness</em> the signed distance of the check to its limit in the
quantity's unit (&ge; 0 exactly when the check holds) and <b>scale</b> a new parameter, the requirement's
tolerance (default 1: the raw robustness). A margin of 1 is one tolerance of headroom, &lt; 0 a violation by that
many tolerances; margins of different requirements compare only when their scales are set. The block emits the
instantaneous value; the worst value over a run and its instant are taken from the stored trajectory -- there are no accumulators in the library, by design.
</p>

<h4>Changes</h4>
<ul>
<li> <a href=\"modelica://Requirements.Interfaces.MarginOutput\">Interfaces.MarginOutput</a>, an
     <code>output Real(unit=\"1\")</code> connector of its own type, so a margin cannot be connected to a
     physical-unit signal by mistake and every margin of a model is found by type.</li>

<li> <a href=\"modelica://Requirements.Interfaces.PartialCheck\">PartialCheck</a> and the two sliding-window
     partials gain <code>parameter Real scale(min = eps) = 1</code>, <code>parameter Boolean computeMargin = true</code>
     and the conditional output <code>MarginOutput margin = robustness/scale if computeMargin</code> over a
     protected <code>robustness</code> that each block defines:
     <ul>
     <li><code>During</code> and <code>WhenRising</code> / <code>WhenFalling</code> / <code>WhenChanging</code> take
         the robustness as a new input <code>rho</code> (default <code>if check then 1 else -1</code>, the
         uninformative sign; a caller writes <code>u - limit</code> for <code>check = u &gt; limit</code>);
         the <code>When*</code> blocks sample it at the edge that decides the property and hold it with the
         verdict.</li>
     <li><code>MinDuration</code> / <code>MaxDuration</code> / <code>BandDuration</code> gain the output
         <code>duration</code>, the running accumulated duration of the current (or last) phase, and the
         robustness <code>duration - durationMin</code>, <code>durationMax - duration</code>, the band's minimum.</li>
     <li><code>FixedRising</code> / <code>MinRising</code> / <code>MaxRising</code> / <code>BandRising</code> /
         <code>NoRising</code>: <code>countRising</code> is an output (NoRising gains the counter); the robustness
         is the count difference (<code>-abs(count - nRising)</code> for the exact count, 0 when satisfied).</li>
     <li><code>MaxRisingFrequency</code>: <code>freqHzMax - freqHz</code>; <code>WithinDomain</code>:
         <code>distance</code>; the sliding-window blocks: the limit minus their window quantity
         (<code>maxDuration</code>, <code>accumulatedDuration</code>, <code>nRising</code>, <code>freqHzMean</code>,
         <code>increase</code>, <code>percentageIncrease</code>), the band blocks the minimum of both sides; the
         FFT blocks <code>scaledDistance/scale</code>.</li>
     </ul>
     A block that is still Undecided (a duration not yet reached, a sliding window not yet full) has a
     provisional margin; a consumer takes the worst value over the decided points.</li>

<li> <a href=\"modelica://Requirements.LogicalFunctions.marginAnd\">LogicalFunctions.marginAnd</a> /
     <a href=\"modelica://Requirements.LogicalFunctions.marginOr\">marginOr</a>: the minimum / maximum of the
     margins over the elements whose property is not Undefined -- the margin of <code>and4All</code> /
     <code>or4All</code>, an inapplicable element dropping out as it does there; 0 (no NaN) when nothing is
     applicable.</li>

<li> <a href=\"modelica://Requirements.Examples.Elementary.Margin\">Examples.Elementary.Margin</a>: eight examples,
     one per block family, asserting the margins against closed-form values at every instant and the sign
     invariant (satisfied &hArr; margin &ge; 0) continuously -- a ramp against a threshold, a sine against a band,
     the three duration blocks on one phase, the five count blocks on one edge train, a 2 Hz train against
     <code>MaxRisingFrequency</code>, a point crossing a square, a ramp against <code>MaxIncrease</code>, and the
     FFT example with a scale. Each is a case in the regression lists beside the library, with the margins stored.</li>

<li> <code>conversion(noneFromVersion=\"0.8.0\")</code>: no model needs conversion; every existing output is
     unchanged (the regression references of version 0.8.0 stand), the new outputs and parameters have defaults.</li>
</ul>
</html>"));
  end Version_0_9_0;

  class Version_0_8_0 "Version 0.8.0 (Sept. 15, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
<b>Four-valued logic.</b> <a href=\"modelica://Requirements.Types.Property\">Types.Property</a> gains a
fourth value, <code>Undefined</code>: the property is <em>not applicable</em> (its condition, time locator
or scope is false, or the component it is stated for is absent), as distinct from <code>Undecided</code>,
which now means <em>applicable but not yet decided</em> (a duration not yet reached, a count still below
its minimum, a sliding window not yet full, an FFT with too few periods). The operators follow the
extended temporal logic (ETL) of EDF's ReqSysPro and the CRML language: Undefined is the neutral element
of <em>and</em> and <em>or</em>, so a check that is outside its period, or a component to which a
requirement does not apply, drops out of a combination instead of holding it Undecided. This is a change
of requirement semantics; the library's version is raised accordingly.
</p>

<h4>Changes</h4>
<ul>
<li> <code>Types.Property = enumeration(Violated, Undecided, Satisfied, Undefined)</code>. Undefined is
     <b>appended</b> (Integer value 4): the values 1, 2, 3 of every stored result stay valid, and a consumer
     that knows three values fails on a 4 instead of misreading it. <code>Types.Boolean4</code> is CRML's
     name for the same type. The value order carries no meaning (the algebra has two different orders);
     a combination is never a <code>min</code> or <code>max</code> over the values.</li>

<li> <a href=\"modelica://Requirements.LogicalFunctions\">LogicalFunctions</a>: <code>and4</code>,
     <code>or4</code>, <code>not4</code> (the 16-entry tables, transcribed from the CRML specification),
     <code>and4All</code>, <code>or4All</code> (the folds over a vector, seeded with Undefined; the empty
     vector gives Undefined) and <code>cardUndefined</code>. <code>forall3</code> is superseded by
     <code>and4All</code> and delegates to it for a non-empty vector. <code>IntegerToProperty</code>
     accepts 4; <code>during</code> and <code>during3</code> return Undefined, not Undecided, while their
     condition is false.</li>

<li> <a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a>: <code>PropertyAnd</code>,
     <code>PropertyOr</code> and <code>PropertyNot</code> delegate to the functions; an unconnected
     PropertyAnd / PropertyOr (<code>nu = 0</code>) is Undefined, the neutral element (was Satisfied /
     Violated). <code>PropertyToBoolean</code> gains <code>parameter Boolean undefined = false</code>
     beside <code>undecided</code>. <code>IntegerToProperty</code> accepts 4; <code>Sources.PropertyConstant</code>
     offers the fourth literal and <code>Sources.PropertyTable</code> accepts 4 in its table.</li>

<li> <b>Every check block of <a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>
     emits Undefined while its condition is false</b>, and before the first true condition phase (the
     value was Undecided): <code>During</code>, <code>WithinDomain</code>, <code>WhenRising</code>,
     <code>WhenFalling</code>, <code>WhenChanging</code>, <code>MaxRising</code>,
     <code>MaxRisingFrequency</code> outside the phase; the initial value of <code>MinDuration</code>,
     <code>MaxDuration</code>, <code>BandDuration</code>, <code>NoRising</code>, <code>FixedRising</code>,
     <code>MinRising</code>, <code>BandRising</code> when the condition is false at initialization. Inside a
     true condition phase Undecided keeps its meaning (not yet decidable), and a block that decides at the
     end of a phase keeps that verdict on its output after the phase, as before. The FFT checks
     (<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>) are
     Undefined before the first rising edge of their condition and Undecided from that edge until the first
     FFT is computed (the output is now an equation over the internal <code>yFFT</code> and the FFT counter,
     no longer assigned in the when-clause; the blocks' results at and after the FFT instants are unchanged).
     The sliding-window checks have no condition input and never emit Undefined.</li>

<li> <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> (through
     <a href=\"modelica://Requirements.Interfaces.PartialRequirement\">PartialRequirement</a>) and
     <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> collapse the four values to
     the three verdicts: a property that was Undefined or Undecided throughout is <em>untested</em>; the
     <code>status</code> stays 0 / 1 / 2 and the satisfaction percentage is unchanged. New beside every
     verdict: <b>attempts</b>, the number of phases in which the property was applicable (not Undefined);
     an untested requirement with 0 attempts was never applicable, one with attempts &gt; 0 was applicable
     but never decided. The log file gains the attempts as a column before the text
     (<code>Violated,&lt;observation&gt;,&lt;requirement&gt;,&lt;first failure time&gt;,&lt;attempts&gt;,&lt;text&gt;</code>;
     <code>Untested,...,&lt;attempts&gt;,&lt;text&gt;</code>), the printed summary and the HTML log show them.</li>

<li> <a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyTable4\">Examples.Elementary.LogicalBlocks.PropertyTable4</a>
     asserts every entry of the three tables through the blocks (all 16 pairs over 16 s) and the functions,
     the laws that hold (commutativity, associativity, involution, De Morgan), and the laws that <b>fail</b>
     with counterexamples: absorption (12 of 64 triples) and distributivity (6 of 64) fail wherever
     Undefined is involved, in addition to the complements law the CRML paper acknowledges. The algebra is
     not a lattice; <b>an expression over Property values must never be simplified</b> by Boolean rewriting.</li>

<li> <code>conversion(noneFromVersion=\"0.7.1\")</code>: no model needs conversion. A model that reads a
     stored Property result as three values must be updated to accept 4.</li>
</ul>

<h4>Effect on the examples' results</h4>
<p>
Wherever a check block's condition is false, its output moves from Undecided (2) to Undefined (4); the
Satisfied and Violated phases, and the Undecided phases inside a true condition, are unchanged, and so
is every verdict printed by PrintViolations. The regression baselines beside this library
were re-established on OpenModelica, Dymola and Modelon Impact for this
version, with the changed references explained as Undecided &rarr; Undefined.
</p>
</html>"));
  end Version_0_8_0;

  class Version_0_7_1 "Version 0.7.1 (Sept. 14, 2026)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
Maintenance release. The library now runs in a third Modelica tool, Modelon Impact, and
its examples have been simulated with Dymola, OpenModelica and Modelon Impact and compared
tool against tool. No requirement semantics changed: every change below was checked to
leave the Dymola and OpenModelica results of every example unchanged.
</p>

<h4>Changes</h4>
<ul>
<li> <code>uses(Modelica(version=\"4.1.0\"))</code>. No change in the library was needed for
     the Modelica Standard Library 4.1.0.</li>

<li> <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> has two new parameters on its Advanced tab,
     <code>useEvaluationTime</code> (default <code>false</code>) and <code>evaluationTime</code>.
     The verdict of a requirement model is taken and printed at <code>terminal()</code>; a tool that
     does not support <code>terminal()</code> (Modelon Impact evaluates it to <code>false</code>) never
     printed it. With <code>useEvaluationTime = true</code> the verdict is taken at
     <code>evaluationTime</code> instead. <a href=\"modelica://Requirements.Interfaces.PartialVerify\">PartialVerify</a> passes both
     parameters through and <a href=\"modelica://Requirements.Interfaces.PartialRequirement\">PartialRequirement</a> reads them from the
     inner <code>printViolations</code>. Every example sets <code>evaluationTime</code> to its StopTime,
     so switching the option on is all such a tool needs; with the default the behaviour is as before.</li>

<li> <a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">FallingEdgeTerminate</a> has a new parameter
     <code>delay</code> (default 0, Advanced tab): the simulation terminates that long after the falling
     edge instead of at it. A tool that stores only the pre-event state at a <code>terminate()</code>
     instant (Modelon Impact) otherwise drops the verdict a requirement block takes at that very
     edge from its result. Dymola and OpenModelica record the edge's values and need no delay.</li>

<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a> did not run in
     Modelon Impact at all (the branch of an earlier port notes this). Four independent causes, each
     fixed in a form that leaves Dymola and OpenModelica bit-identical:
     <ol>
     <li> <code>Internal.checkDomain</code> declared local arrays <code>diff[:]</code>, <code>f[:]</code>.
          A function's local array needs a size that follows from its inputs; Impact refuses an
          undefined size. Both are now sized <code>size(A,1)</code>, the checked band is the slice
          <code>1:n</code>, and the division by the limit curve's maximum is guarded against an
          all-zero curve.</li>
     <li> <code>Internal.PartialFFT</code> starts its sampling chain through the edge
          <code>condition and not pre(condition)</code>, relying on the initial equation
          <code>pre(condition) = false</code> for a condition that is already true at
          initialization. A tool that initializes <code>pre(condition)</code> to the condition's own
          value never sees that edge, and the block was dead for the whole run. The start is now
          explicit: <code>(condition and not pre(condition)) or (initial() and condition)</code>.</li>
     <li> The FFT examples stop through <code>FallingEdgeTerminate</code> at the instant their
          FFT is evaluated; without the new <code>delay</code>, Impact's result did not contain the
          verdict.</li>
     <li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a> and
          <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a> evaluated
          their chain (base frequency, scaled limit curve or THD, check, icon curves) as eight
          equations in one when-clause. A tool that evaluates a when-body with the pre-event values
          of the variables assigned in that same when-clause (Impact, measured with an eleven-line
          model) checked the FFT against a limit curve scaled by the previous base amplitude, zero
          before the first FFT, and reported Violated for a satisfied requirement. Split over
          several when-clauses with the same condition, the same tool built a nonlinear block around
          them and failed its initialization in a fraction of the runs. The chain is now one
          function call, <code>Internal.checkRelativeDomain</code> and <code>Internal.checkTHD</code>.</li>
     </ol></li>

<li> <a href=\"modelica://Requirements.LogicalFunctions.card\">card</a>, <code>cardSatisfied</code>,
     <code>cardUndecided</code>, <code>cardViolated</code>: the reduction is written over the indices,
     <code>sum(if p[i] == ... then 1 else 0 for i in 1:size(p, 1))</code>, instead of over the elements.
     The same count; Modelon Impact fails to scalarize the element form (\"Exception caught while
     scalarizing function cardSatisfied\"), which took
     <code>Examples.AircraftRequirements.MinimumOperationalServiceLife</code> down with it.</li>

<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses\">Examples.MotorsWithLosses</a> and
     <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.CheckPumpingSystem\">Examples.SimplePumpingSystem.CheckPumpingSystem</a>
     passed model instances to their binding functions (<code>watchDCMotor(obj=dcpm1)</code>,
     <code>TankObservation_from_OpenTank(reservoir)</code> and the like) where the function input is a record.
     That is a Dymola extension; the form the Modelica Language Specification allows (3.6, section 12.6.1,
     the record cast <code>R(m)</code>) turned out to be implemented by Dymola alone: OpenModelica 1.27.1 reads
     it as a positional constructor call and Modelon Impact refuses any access to a model instance in an
     expression, in the implicit and the explicit form alike. The call sites now build the observation
     records with explicit record constructors, nested and vectorized where the instance was
     (<code>MotorData(VaNominal=dcpm1.VaNominal, ..., inertiaRotor=InertiaData(w=dcpm1.inertiaRotor.w))</code>),
     which all three tools run; <code>MotorData</code> and <code>InertiaData</code> moved out of the
     function's protected section so the call site can name them. Two consequences of the same measurement:
     <code>DCMotorWatching</code>'s nominal values lost their <code>parameter</code> prefix and the current
     limit in <code>DCMotorRequirements</code> became a <code>BooleanExpression</code> like the speed limit
     (a record with parameter components returned by a function is continuous-time to Impact and
     over-determined to OpenModelica); and the source and sink observations are built with the
     <code>Source</code> record constructor directly, <code>SourceObservation_from_PartialSource</code> and
     <code>Records.PartialSource</code> being removed, because OpenModelica 1.27.1 silently returns zeros
     from a function whose result is a record with an array component when the call has parameter
     variability, as a fixed boundary's pressures have. Both examples now simulate in OpenModelica and
     Modelon Impact with agreeing results.</li>
</ul>

<h4>Three tools compared</h4>
<p>
All 68 example models under <a href=\"modelica://Requirements.Examples\">Examples</a> that carry an
<code>experiment</code> annotation were simulated with each tool with that annotation's StopTime and
Interval, CVode, a relative tolerance of 1e-6 (the annotation's Tolerance where it has one), and every
block output <code>*.y</code> was compared between tools on the output grid (an absolute
tolerance of 1e-3 of each signal's range, or its switching instants for a Boolean or Property
signal). The case lists, the stored results of the three tools and the reports belong to the
regression baselines, not to the library's packages.
</p>

<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Tool</th><th>Examples simulated</th><th>Not simulated, and why</th></tr>
<tr><td valign=\"top\">Dymola 2026x</td>
    <td valign=\"top\">60</td>
    <td valign=\"top\">8 refused by the license used for the comparison (\"the model is too
        complex for the current license\", about 1000 unknowns): <code>MainPowerSupplyRequirements</code>,
        <code>LimitedCabinAltitudeRateOfChange</code>, four of the six FFT examples,
        <code>CheckMotorWithLosses</code>, <code>CheckPumpingSystem</code>. Not a library problem.
        Since November 2026 all of them run, in Dymola 2027x with a full license.</td></tr>
<tr><td valign=\"top\">OpenModelica 1.27.1</td>
    <td valign=\"top\">48</td>
    <td valign=\"top\">20 do not build: the 14 examples using a sliding-window block
        (\"No runtime support for this record assignment\" for the buffer record returned by
        <code>Internal.SlidingWindow.push</code>) and the 6 FFT examples
        (\"Internal error BackendDAECreate.lowerWhenEqn: equation not handled\").
        Since October 2026 all of them build (see the
        <a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Summary2026\">2026 summary</a>).</td></tr>
<tr><td valign=\"top\">Modelon Impact (Sept. 2026)</td>
    <td valign=\"top\">68 (63 of them with a reference to compare against)</td>
    <td valign=\"top\">&mdash;</td></tr>
</table>

<p>
<b>OpenModelica against Dymola</b>, on the 45 examples both simulate: every continuous signal
agrees to better than 1e-4 of its range (most to 1e-13 or exactly), and every Boolean and Property
signal switches at identical instants in both tools; the only grid points that differ are those
instants themselves, sampled on opposite sides of the event. One example,
<code>SimplePumpingSystem.Components.PumpingSystem</code>, is an on-off pressure controller over
2000 s whose switching instants move with the tolerance, within one tool as between two.
</p>

<p>
<b>Modelon Impact against Dymola</b> (and against OpenModelica for the three examples Dymola's license
refuses and OpenModelica builds): on the 63 examples with a reference, all 296 signal checks pass. The 85 continuous signals lie inside their tolerance tube everywhere (a funnel error of exactly 0); of the 208 signals compared at their final value, 205 are identical and the other three agree to 5e-9; the relay signals of <code>PumpingSystem</code> agree by accumulated difference within the tolerance measured for Dymola against itself. The other 5 examples Impact simulates (<code>MainPowerSupplyRequirements</code> and four FFT examples) have no reference from either other tool.
</p>

<h4>Tool support for the record cast</h4>
<p>
The Modelica Language Specification (3.6, section 12.6.1) lets a record constructor take a model, block or
connector instance as its single argument, <code>R(m)</code>, copying the public components whose names
match, recursively and vectorized. Of the three tools compared here, only Dymola implements it (measured
2026-09-14 on a probe library); Dymola also accepts the instance itself where a record is expected, which
this library relied on until this release. The explicit record constructor,
<code>R(a=m.a, sub=S(w=m.sub.w))</code>, is what all three run, and it is what the examples now use.
</p>

<h4>New: reading signals from a MA-HS-CSV file</h4>
<p>
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> reads a file in the
Modelica Association's MA-HS-CSV format &mdash; Real, Boolean and Integer columns by name, same-time rows as events,
a time event scheduled at every instant a discrete column changes &mdash; through the external object and functions of
<a href=\"modelica://Requirements.Internal.CSV\">Internal.CSV</a> and a header-only C reader
(<code>Resources/Include/RequirementsCsv.h</code>, C89, tested against a Python reader in
<code>Resources/C-Sources/test/</code>). The block is the seam of a two-run verification: the plant is simulated alone,
its outputs are stored, and the requirement checks run on the stored signals in a second run.
Example: <a href=\"modelica://Requirements.Examples.Elementary.Sources.SignalsFromFile\">Examples.Elementary.Sources.SignalsFromFile</a>,
simulated in OpenModelica 1.27.1 and Modelon Impact with identical results. Dymola 2026x's current license refuses any user-defined
<code>ExternalObject</code> (\"too complex for the current license\", observed 2026-09-14), so the example was skipped there. Dymola 2027x with a full license runs it (since November 2026).
</p>
</html>"));
  end Version_0_7_1;

  class Version_0_7_0 "Version 0.7.0 (Feb. 13, 2025)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
Updated implementation to Modelica 4.0.0.
</p>
</html>"));
  end Version_0_7_0;

  class Version_0_6_1 "Version 0.6.1 (Feb. 3, 2025)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
License changed to BSD 3-Clause license.
</p>
</html>"));
  end Version_0_6_1;

  class Version_0_6 "Version 0.6 (April 19, 2016)"
  extends Modelica.Icons.ReleaseNotes;

    annotation (Documentation(info="<html>
<p>
First version of the library provided to the public.
</p>
</html>"));
  end Version_0_6;

 annotation (Documentation(info="<html>

<p>
This section summarizes the changes that have been performed
on package Requirements. An overview of all changes and additions made in 2026
(versions 0.7.1 to 0.14.0) is given in
<a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Summary2026\">Summary of 2026</a>.
</p>
</html>"));
end ReleaseNotes;
