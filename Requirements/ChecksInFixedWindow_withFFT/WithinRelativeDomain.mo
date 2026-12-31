within Requirements.ChecksInFixedWindow_withFFT;
model WithinRelativeDomain
  "A rising condition input triggers an FFT calculation. The amplitudes of the FFTs must be below a frequency dependent limit that is defined relative to the amplitude of the base frequency"
  extends Internal.PartialFFT;

  parameter SI.Frequency f_base
    "Base frequency (100 % amplitude = largest amplitude around f_base)";
  parameter Real searchInterval(min=0, max=100) = 5
    "Search interval [%] around base frequency f_base for real base frequency (with largest amplitude)"
    annotation (Dialog(tab="Advanced"));
  parameter Real maxAmplitude[:,2]
    "Maximum allowed amplitude: Real[:,2] array with [frequency in Hz, amplitude[%]]";

  discrete SI.Frequency f_base2
    "Real base frequency (frequency with largest amplitude around f_base)";
  discrete Real A_base2
    "Amplitude at the real base frequency (= largest amplitude around f_base)";
  discrete Real f_base2_line[2,2]
    "Vertical line at the real base frequency in icon coordinates";
  discrete Real A_max_plot
    "Amplitude at the top of the icon plot (= largest scaled limit + 10 % of A_base2)";
  discrete Real A_max_plot_perCent
    "A_max_plot in [%] of A_base2 (shown in the icon)";
  discrete Real maxAmplitude2[size(maxAmplitude,1),2]
    "Maximum allowed amplitude: Real[:,2] array with [frequency in Hz, amplitude]";
  discrete Real maxAmplitudePlot[size(maxAmplitude,1),2]
    "Scaled limit curve maxAmplitude2 in icon coordinates (red line in the icon)";
initial equation
  f_base2       = 0;
  A_base2       = 0;
  f_base2_line  = {{0,0},{0,0}};
  A_max_plot    = 0;
  A_max_plot_perCent = 0;
  maxAmplitude2 = zeros(size(maxAmplitude,1),2);
  maxAmplitudePlot = zeros(size(maxAmplitude,1),2);
equation
  // ONE when-clause with ONE function call for the whole evaluation chain
  // (base frequency -> scaled limit curve -> check -> icon curves). Written
  // as several equations in one when-clause, a tool that evaluates a
  // when-body with the pre-event values of the variables assigned in that
  // same when (Modelon Impact, observed 2026-09-14 with an eleven-line
  // model) checks the FFT against the limit curve scaled by the PREVIOUS
  // base amplitude -- zero before the first FFT -- and reports Violated for
  // a satisfied requirement; split over several when-clauses with the same
  // condition, the same tool builds a nonlinear block around them and fails
  // its initialization in a fraction of the runs. A single call has neither
  // problem: its inputs come only from other when-clauses and parameters.
  // Dymola and OpenModelica give identical results in every form.
  when {iTick == ns, (if printViolations.useEvaluationTime then edge(evaluationTimeReached) else terminal()) and time < nextTime} then
     (f_base2, A_base2, maxAmplitude2, A_max_plot, A_max_plot_perCent, maxAmplitudePlot,
      f_base2_line, fA_plot, yFFT, scaledDistance) = Internal.checkRelativeDomain(
         A_buf, f_resolution, f_base, searchInterval, maxAmplitude, f_max_plot, periods_ok);
  end when;

  annotation (defaultComponentName="fft_relativeDomain1",Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-300,-300},{300,300}})),           Icon(coordinateSystem(preserveAspectRatio=false,
          extent={{-300,-300},{300,300}}), graphics={
        Rectangle(
          extent={{-290,260},{-100,210}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{110,260},{290,210}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{110,245},{290,215}},
          lineColor={0,0,0},
          textString="%f_base Hz"),
        Text(
          extent={{110,290},{290,265}},
          lineColor={95,95,95},
          textString="f_base"),
        Line(
          points=DynamicSelect({{-260,-230},{260,-230}},fA_plot), lineColor={0,0,0}),
        Line(
          points=DynamicSelect({{-260,140},{260,140}},maxAmplitudePlot), color={255,0,0}),
        Text(
          extent={{-252,-215},{-22,-245}},
          lineColor={0,0,255},
          horizontalAlignment=TextAlignment.Left,
          textString="0 Hz"),
        Text(
          extent={{50,-215},{280,-245}},
          lineColor={0,0,255},
          horizontalAlignment=TextAlignment.Right,
          textString=DynamicSelect("???", String(f_max_plot)) + " Hz"),
        Text(
          extent={{-240,185},{-15,155}},
          lineColor={0,0,255},
          horizontalAlignment=TextAlignment.Left,
          textString=DynamicSelect("???", String(A_max_plot_perCent,significantDigits=3)) + " %%"),
        Text(
          extent={{50,185},{280,155}},
          lineColor={0,0,255},
          horizontalAlignment=TextAlignment.Right,
          textString=DynamicSelect("???", String(time)) + " s"),
        Line(points=DynamicSelect({{0,0},{0,0}},f_base2_line),
             color={0,127,0},
             lineThickness=0.5),
        Text(
          extent={{-290,290},{-100,265}},
          lineColor={95,95,95},
          textString="f_max"),
        Text(
          extent={{-290,245},{-100,215}},
          lineColor={0,0,0},
          textString="%f_max Hz"),
        Text(
          extent={{-90,290},{100,265}},
          lineColor={95,95,95},
          textString="f_resolution"),
        Rectangle(
          extent={{-90,260},{100,210}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,245},{100,215}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%f_resolution Hz")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WithinRelativeFFTdomain</b>(condition=..., u=..., f_max=..., f_resolution=..., f_base=...., maxAmplitude=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Whenever the Boolean input <b>condition</b> has a rising edge,
the Real input <b>u</b> is sampled and stored in a buffer.
Once enough values of u are stored in the buffer
(depending on parameters <b>f_max</b> and <b>f_resolution</b>)
a Fast Fourier Transform (FFT) of the buffer u-values is computed.
The amplitudes and frequencies of the computed FFT are stored on file and displayed in the icon.
The amplitudes must be below the polygon defined by parameter <b>maxAmplitude</b> (maxAmplitude[fi,Ai] defines
the maximum amplitude Ai in [% of amplitude at base frequency] at frequency point fi in [Hz]. fi &ge; 0 required). 
The amplitude of the base frequency is defined to be the largest amplitude of the computed FFT around the frequency:
</p>

<pre>   f_base - df &le; f &le; f_base + df</pre>

<p>
and the frequency difference <code>df</code> is computed from the advanced parameter
<b>searchInterval</b> (default = 5 %) as:
</p>

<pre>   df = f_base*searchInterval/100</pre>

<p>
The check is performed in the range:
maxAmplitude[1,1] &le; f &le; min(f_max, maxAmplitude[end,1]) and the maxAmplitude values are linearly
interpolated for this check.
Below the first frequency point of maxAmplitude nothing is checked. The interpolated limits are enlarged by 0.1 %, to tolerate rounding.
</p>

<p>
For more details, see the description of package
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>.
</p>


<h4>Example</h4>

<p>
This block is demonstrated with the following first
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow_withFFT.WithinRelativeDomain1\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red).
The computed amplitude of the base frequency is shown in green (so this amplitude is 100 %)
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the simulation is terminate (via instance <b>terminate1</b> of block 
<a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">FallingEdgeTerminate</a>) once
the FFT has been computed (signaled via the falling edge of FFT_computation).
Since all FFT amplitudes between maxAmplitude[1,1] &le; f &le; min(f_max, maxAmplitude[end,1]) are below the maximally allowed limit,
the block returns Property.Satisfied.
</p>

<p>
A plot of the FFT result file is shown in the next figure:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_FFT.png\">
</blockquote></p>

<p>
This block can be also used to compute several FFTs along a simulation as demonstrated with the following second
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow_withFFT.WithinRelativeDomain2\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain2_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red). At the end of the simulation, one of the amplitudes
is larger as allowed:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain2_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain2_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the first FFT fulfills the check (scaledDistance slightly above 0), whereas the second FFT has amplitudes that are larger than allowed (scaledDistance = -0.138).
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> The whole evaluation at an FFT instant is one function call (<code>Internal.checkRelativeDomain</code>) instead of eight equations in a when-clause: a tool that evaluates a when-body with the pre-event values of the variables assigned in that same when-clause (Modelon Impact) checked the FFT against a limit curve scaled by the previous base amplitude. Results in Dymola and OpenModelica are unchanged (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "934784b2107e1ac4a8e8c36080122b4a80ad6494c6123ca5273cf7c625baf05c",
      effects = {
        __CMP_Effect(id = "spectrum-within-relative-domain.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "spectrum-within-relative-domain.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and 0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, hence the stated tolerance of 0.002 on the margin. The limit is in percent of the line at the base frequency",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_max = 10; f_base = 2",
            evidence = "report sec 3.4; 3 tests in Testing.ChecksInFixedWindow_withFFT.WithinRelativeDomain"),
          __CMP_Claim(id = "spectrum-within-relative-domain.verdict/end-of-run",
            referent = "closed-form",
            statement = "In the last event of a run that ends while a buffer is being filled, the verdict is Undecided unless the partly filled buffer violates the limit. Shown for the first case",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_max = 10; f_base = 2",
            evidence = "report sec 3.4; Testing.ChecksInFixedWindow_withFFT.WithinRelativeDomain.EndsWhileFilling"),
          __CMP_Claim(id = "spectrum-within-relative-domain.verdict/evaluation-time",
            referent = "closed-form",
            statement = "With useEvaluationTime = true in the inner printViolations, a buffer that is being filled at evaluationTime is evaluated there, with the verdict that the last event of a run gives; without an open buffer nothing is evaluated, and a buffer that starts later is not evaluated before it is full. This takes the place of the last event in a tool that has none",
            tolerance = "exact, checked in every establishing test, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_max = 10; f_base = 2; evaluationTime = 2.5, 3.53",
            evidence = "report sec 3.4; 2 tests in Testing.ChecksInFixedWindow_withFFT.WithinRelativeDomain")}),
        __CMP_Effect(id = "spectrum-within-relative-domain.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "spectrum-within-relative-domain.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and 0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, hence the stated tolerance of 0.002 on the margin. The limit is in percent of the line at the base frequency",
            tolerance = "2e-3 absolute, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_max = 10; f_base = 2",
            evidence = "report sec 3.4; 5 tests in Testing.ChecksInFixedWindow_withFFT.WithinRelativeDomain")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "a line between two multiples of f_resolution leaks into its neighbours: exact amplitudes only for multiples of the resolution",
        "the limit curve is raised by 0.1 percent before it is compared"}));
end WithinRelativeDomain;
