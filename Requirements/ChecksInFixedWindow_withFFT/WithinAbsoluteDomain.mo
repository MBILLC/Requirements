within Requirements.ChecksInFixedWindow_withFFT;
model WithinAbsoluteDomain
  "A rising condition input triggers an FFT calculation. The amplitudes of the FFTs must be below a frequency dependent limit"
  extends Internal.PartialFFT;

  parameter Real maxAmplitude[:,2]
    "Maximum allowed amplitude: Real[:,2] array with [frequency in Hz, amplitude]";
  final parameter Real A_max_plot = 1.2*max(maxAmplitude[:,2])
    "Amplitude at the top of the icon plot (= 1.2*largest allowed amplitude)";
  final parameter Real maxAmplitudePlot[:,2] = Internal.maxAmplitudeCurveForIcon(maxAmplitude,A_max_plot,f_max_plot)
    "Limit curve maxAmplitude in icon coordinates (red line in the icon)";
  final Real fA_plot[3*np,2](each start=0, each fixed=true)
    "[frequency, amplitude] matrix used for plotting in icon";

equation
  when {iTick == ns, (if printViolations.useEvaluationTime then edge(evaluationTimeReached) else terminal()) and time < nextTime} then
     fA_plot             = Internal.amplitudeFrequencyCurveForIcon(A_buf,A_max_plot);
     (yFFT, scaledDistance) = Internal.checkDomain(A_buf, f_max_plot, maxAmplitude, periods_ok);
  end when;

  annotation (defaultComponentName="fft_absoluteDomain1",Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-300,-300},{300,300}})),           Icon(coordinateSystem(preserveAspectRatio=false,
          extent={{-300,-300},{300,300}}), graphics={
        Rectangle(
          extent={{-290,258},{-100,208}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Line(
          points=DynamicSelect({{-260,-230},{260,-230}},fA_plot), lineColor={0,0,0}),
        Line(
          points=DynamicSelect({{-260,140},{260,140}},maxAmplitudePlot), color={255,0,0}),
        Text(
          extent={{-252,-215},{-22,-245}},
          textColor={0,0,255},
          horizontalAlignment=TextAlignment.Left,
          textString="0 Hz"),
        Text(
          extent={{50,-215},{280,-245}},
          textColor={0,0,255},
          horizontalAlignment=TextAlignment.Right,
          textString=DynamicSelect("???", String(f_max_plot)) + " Hz"),
        Text(
          extent={{-240,185},{-15,155}},
          textColor={0,0,255},
          horizontalAlignment=TextAlignment.Left,
          textString=DynamicSelect("???", String(A_max_plot))),
        Text(
          extent={{50,185},{280,155}},
          textColor={0,0,255},
          horizontalAlignment=TextAlignment.Right,
          textString=DynamicSelect("???", String(time)) + " s"),
        Text(
          extent={{-290,288},{-100,263}},
          textColor={95,95,95},
          textString="f_max"),
        Text(
          extent={{-290,243},{-100,213}},
          textColor={0,0,0},
          textString="%f_max Hz"),
        Text(
          extent={{-90,288},{100,263}},
          textColor={95,95,95},
          textString="f_resolution"),
        Rectangle(
          extent={{-90,258},{100,208}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,243},{100,213}},
          textColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%f_resolution Hz")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WithinAbsoluteFFTdomain</b>(condition=..., u=..., f_max=..., f_resolution=..., maxAmplitude=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Whenever the Boolean input <b>condition</b> has a rising edge,
the Real input <b>u</b> is sampled and stored in a buffer.
Once enough values of u are stored in the buffer
(depending on parameters <b>f_max</b> and <b>f_resolution</b>)
a Fast Fourier Transform (FFT) of the buffer u-values is computed.
The amplitudes and frequencies of the computed FFT are stored on file and displayed in the icon.
The ampltiudes must be below the polygon defined by parameter <b>maxAmplitude</b> (maxAmplitude[fi,Ai] defines
the maximum amplitude Ai at frequency point fi in [Hz]. fi &ge; 0 required). The check is performed in the range:
maxAmplitude[1,1] &le; f &le; min(f_max, maxAmplitude[end,1]) and the maxAmplitude values are linearly interpolated for this check.
Below the first frequency point of maxAmplitude nothing is checked. The interpolated limits are enlarged by 0.1 %, to tolerate rounding.
</p>

<p>
For more details, see the description of package
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>.
</p>


<h4>Example</h4>

<p>
This block is demonstrated with the following first
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain1\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red).
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_result.png\"></td>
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
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_FFT.png\">
</blockquote></p>

<p>
This block can be also used to compute several FFTs along a simulation as demonstrated with the following second
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain2\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain2_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red). At the end of the simulation, one of the amplitudes
is larger as allowed:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain2_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain2_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the first FFT fulfills the check (scaledDistance slightly above 0), whereas the second FFT has amplitudes that are larger than allowed (scaledDistance = -0.083).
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
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "dc18d2779eb57bcbbe561fc65a92291deaae30e4c6e5587ee7c0226068f1f9a0",
      effects = {
        __CMP_Effect(id = "spectrum-within-absolute-domain.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "spectrum-within-absolute-domain.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and 0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, hence the stated tolerance of 0.002 on the margin",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1, 0.5; f_max = 10",
            evidence = "report sec 3.4; 7 tests in Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain"),
          __CMP_Claim(id = "spectrum-within-absolute-domain.verdict/end-of-run",
            referent = "closed-form",
            statement = "In the last event of a run that ends while a buffer is being filled, the verdict is Undecided unless the partly filled buffer violates the limit. Shown for the first case",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_max = 10",
            evidence = "report sec 3.4; Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain.EndsWhileFilling"),
          __CMP_Claim(id = "spectrum-within-absolute-domain.verdict/evaluation-time",
            referent = "closed-form",
            statement = "With useEvaluationTime = true in the inner printViolations, a buffer that is being filled at evaluationTime is evaluated there, with the verdict that the last event of a run gives; without an open buffer nothing is evaluated, and a buffer that starts later is not evaluated before it is full. This takes the place of the last event in a tool that has none",
            tolerance = "exact, checked in every establishing test, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1; f_max = 10; evaluationTime = 2.5, 3.53",
            evidence = "report sec 3.4; 2 tests in Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain")}),
        __CMP_Effect(id = "spectrum-within-absolute-domain.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "spectrum-within-absolute-domain.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and 0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, hence the stated tolerance of 0.002 on the margin",
            tolerance = "2e-3 absolute; 4e-3 absolute, checked in every establishing test",
            domain = "as run: f_resolution = 1; storeFFTonFile = false; scale = 1, 0.5; f_max = 10",
            evidence = "report sec 3.4; 9 tests in Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "a line between two multiples of f_resolution leaks into its neighbours: exact amplitudes only for multiples of the resolution",
        "the limit curve is raised by 0.1 percent before it is compared"}));
end WithinAbsoluteDomain;
