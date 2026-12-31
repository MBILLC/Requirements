within Requirements.ChecksInFixedWindow_withFFT;
model MaxTotalHarmonicDistortion
  "A rising condition input triggers an FFT calculation. The Total Harmonic Distortion (THD) of the FFTs must be below the given limit."
  import Requirements.Types.Property;
  extends Internal.PartialFFT(final f_max=n_harmonics*f_base);

  parameter SI.Frequency f_base
    "Base frequency (100 % amplitude = largest amplitude around f_base)";
  parameter Integer n_harmonics=5
    "Number of harmonics to treat for THD (f_max = n_harmonics*f_base; sampling frequency >= 10*f_max)";
  parameter Real THDmax=0.1 "Total harmonic distortion limit";
  parameter Real searchInterval(min=0, max=100) = 5
    "Search interval [%] around base frequency f_base for real base frequency (with largest amplitude)"
    annotation (Dialog(tab="Advanced"));

  discrete SI.Frequency f_base2
    "Real base frequency (frequency with largest amplitude around f_base)";
  discrete Real A_base2
    "Amplitude at the real base frequency (= largest amplitude around f_base)";
  discrete Real A_max_plot "Maximum amplitude of the FFT";
  discrete Real THD "THD value";
  discrete Real f_base2_line[2,2]
    "Vertical line at the real base frequency in icon coordinates";
protected
  discrete Integer index_base2(start=1, fixed=true)
    "Index of the real base frequency in the amplitude buffer A_buf";
initial equation
  f_base2 = 0;
  A_base2 = 0;
  A_max_plot = 0;
  THD = 0;
  f_base2_line = {{0,0},{0,0}};
equation
  // ONE when-clause with ONE function call for the whole evaluation chain
  // (base frequency -> THD -> check -> icon curves). Written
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
     (f_base2, A_base2, index_base2, A_max_plot, f_base2_line, fA_plot, THD, scaledDistance, yFFT) =
        Internal.checkTHD(A_buf, f_resolution, f_base, searchInterval, n_harmonics, THDmax, f_max_plot, periods_ok);
  end when;

  annotation (defaultComponentName="maxTHD1",Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-300,-300},{300,300}})),           Icon(coordinateSystem(preserveAspectRatio=false,
          extent={{-300,-300},{300,300}}), graphics={
        Rectangle(
          extent={{-130,260},{-10,210}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{-290,260},{-140,210}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{0,260},{150,210}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-290,245},{-140,215}},
          lineColor={0,0,0},
          textString="%f_base Hz"),
        Text(
          extent={{-290,290},{-150,265}},
          lineColor={95,95,95},
          textString="f_base"),
        Line(
          points=DynamicSelect({{-260,-230},{260,-230}},fA_plot), lineColor={0,0,0}),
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
          extent={{-240,177},{-15,147}},
          lineColor={0,0,255},
          horizontalAlignment=TextAlignment.Left,
          textString=DynamicSelect("???", String(A_max_plot,significantDigits=3))),
        Text(
          extent={{50,185},{280,155}},
          lineColor={0,0,255},
          horizontalAlignment=TextAlignment.Right,
          textString=DynamicSelect("???", String(time)) + " s"),
        Text(
          extent={{50,125},{280,155}},
          lineColor={0,0,255},
          horizontalAlignment=TextAlignment.Right,
          textString="THD = " + DynamicSelect("???", String(THD,format=".3f"))),
        Line(points=DynamicSelect({{0,0},{0,0}},f_base2_line),
             color={0,127,0},
             lineThickness=0.5),
        Text(
          extent={{-150,290},{0,265}},
          lineColor={95,95,95},
          textString="n_harmonics"),
        Text(
          extent={{-130,245},{-10,215}},
          lineColor={0,0,0},
          textString="%n_harmonics"),
        Text(
          extent={{0,290},{150,265}},
          lineColor={95,95,95},
          textString="f_resolution"),
        Text(
          extent={{0,245},{150,215}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%f_resolution Hz"),
        Rectangle(
          extent={{160,260},{290,210}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{160,245},{290,215}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%THDmax"),
        Text(
          extent={{160,290},{290,265}},
          lineColor={95,95,95},
          textString="THDmax")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>MaxTotalHarmonicDistortion</b>(condition=..., u=..., f_resolution=..., f_base=...., n_harmonics=..., THDmax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Whenever the Boolean input <b>condition</b> has a rising edge,
the Real input <b>u</b> is sampled and stored in a buffer.
Once enough values of u are stored in the buffer
(depending on parameters <b>f_base</b>, <b>n_harmonics</b> and <b>f_resolution</b>)
a Fast Fourier Transform (FFT) of the buffer u-values is computed.
The amplitudes and frequencies of the computed FFT are stored on file and displayed in the icon.
The Total Harmonic Distortion (THD) of the amplitudes must be below the given limit <b>THDmax</b> (in [%]).
The theoretical THD is defined as:
</p>

<pre>   THD_theoretical = sqrt( sum( A(i*f_base)^2 ) ) / A(f_base);  i = 2,3,...</pre>

<p>
where parameter <b>f_base</b> is the base frequency and A(f) is the amplitude at frequency f.
The THD is computed within this block by using the maximum amplitude within a small interval
around the higher harmonic frequencies (i*f_base; i=2,3,...).
</p>

<p>
After the FFT computation has been performed it is checked that the THD value is within
the required limit:
</p>

<pre>   THD &le; THDmax </pre>

<p>
where <b>THDmax</b> is the maximum allowed THD value. The default value is 0.1 (so 10 %).
</p>

<p>
For more details, see the description of package
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>.
</p>


<h4>Example</h4>

<p>
This block is demonstrated with the following first
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion1\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black).
The amplitude of the base frequency is shown in green.
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
A plot of the FFT result file is shown in the next figure:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_FFT.png\">
</blockquote></p>

<p>
This block can be also used to compute several FFTs along a simulation as demonstrated with the following second
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion2\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion2_example.png\">
</blockquote></p>

<p>
Since in the second FFT calculation the THD value is larger as THDmax, the icon is displayed
in light red.
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion2_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion2_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the first FFT fulfills the check (THD &lt; THDmax), whereas the second FFT has a too large THD value.
</p>
</html>",   revisions="<html>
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
    <td valign=\"top\"> The whole evaluation at an FFT instant is one function call (<code>Internal.checkTHD</code>), for the reason given at <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a>. Results in Dymola and OpenModelica are unchanged (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "6ebe0b6c5e220a7e00e1e8766837541bfa9ffe567da13192167d4984bc65ae4d",
      effects = {
        __CMP_Effect(id = "spectrum-max-total-harmonic-distortion.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "spectrum-max-total-harmonic-distortion.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and 0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, hence the stated tolerance of 0.002 on the margin. With the base frequency 2 Hz the only harmonic is the third: THD = 0.2/1 = 20 %, 10 % after t = 2.5 s",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_base = 2; n_harmonics = 2, 4; THDmax = 0.3, 100, 0.15",
            evidence = "report sec 3.4; 4 tests in Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion"),
          __CMP_Claim(id = "spectrum-max-total-harmonic-distortion.verdict/end-of-run",
            referent = "closed-form",
            statement = "In the last event of a run that ends while a buffer is being filled, the verdict is Undecided unless the partly filled buffer violates the limit. Shown for the first case",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_base = 2; n_harmonics = 4; THDmax = 100",
            evidence = "report sec 3.4; Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion.EndsWhileFilling"),
          __CMP_Claim(id = "spectrum-max-total-harmonic-distortion.verdict/evaluation-time",
            referent = "closed-form",
            statement = "With useEvaluationTime = true in the inner printViolations, a buffer that is being filled at evaluationTime is evaluated there, with the verdict that the last event of a run gives; without an open buffer nothing is evaluated, and a buffer that starts later is not evaluated before it is full. This takes the place of the last event in a tool that has none",
            tolerance = "exact, checked in every establishing test, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_base = 2; n_harmonics = 4; THDmax = 100; evaluationTime = 2.5, 3.53",
            evidence = "report sec 3.4; 2 tests in Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion")}),
        __CMP_Effect(id = "spectrum-max-total-harmonic-distortion.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "spectrum-max-total-harmonic-distortion.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and 0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, hence the stated tolerance of 0.002 on the margin. With the base frequency 2 Hz the only harmonic is the third: THD = 0.2/1 = 20 %, 10 % after t = 2.5 s",
            tolerance = "1e-6 absolute; 2e-3 absolute, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_base = 2; n_harmonics = 2, 4; THDmax = 0.3, 100, 0.15",
            evidence = "report sec 3.4; 6 tests in Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "a line between two multiples of f_resolution leaks into its neighbours: exact amplitudes only for multiples of the resolution",
        "harmonics above f_max are not counted"}));
end MaxTotalHarmonicDistortion;
