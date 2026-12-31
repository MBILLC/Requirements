within Requirements.ChecksInFixedWindow_withFFT;
package Internal
  "Library of internal components used by FFT blocks (should not be directly used)"
   extends Modelica.Icons.InternalPackage;

    partial model PartialFFT
    "Partial model containing the common part of the FFT blocks"
      import Requirements.Types.Property;

      parameter Boolean storeFFTonFile=true
      "= true, if FFT results shall be stored on file <modelName>/FFT.<instanceName>.<index>.mat"
                                                                                     annotation(Evaluate=true, choices(checkBox=true));
    parameter SI.Frequency f_max
      "Maximum frequency of interest (sampling frequency >= 10*f_max)";
    parameter SI.Frequency f_resolution
      "Frequency resolution (frequency axis points are an integer multiple of f_resolution)";

      Modelica.Blocks.Interfaces.BooleanInput condition
      "Boolean input condition signal (a rising edge signals to store u-values in a buffer; if there are enough values in the buffer, an FFT is computed)"
                                                                                                          annotation (Placement(transformation(extent={{-340,180},{-300,220}})));
      Modelica.Blocks.Interfaces.RealInput u
      "Signal on which an FFT is performed"                                        annotation (Placement(
          transformation(extent={{-340,-20},{-300,20}})));

      Requirements.Interfaces.PropertyOutput y
      "Property output signal (= Satisfied, if FFT Amplitudes of u are within maxAmplitude)"   annotation (Placement(transformation(extent={{300,-10},{320,10}})));
      Modelica.Blocks.Interfaces.BooleanOutput FFT_computation
      "= true, when u is stored in buffer for FFT computation"    annotation (Placement(transformation(extent={{300,190},{320,210}})));

      Modelica.Blocks.Interfaces.RealOutput scaledDistance
      "Minimum distance of FFT Amplitudes of u to maxAmplitude (>= 0 if inside, otherwise outside of maxAmplitude)"
                                                                                                        annotation (Placement(transformation(extent={{300,-210},{320,-190}})));
      parameter Real scale(min=Modelica.Constants.eps) = 1
        "Scale of the margin: margin = scaledDistance/scale, with scale the requirement's tolerance (1 = the scaled distance itself)"
        annotation(Dialog(tab="Margin"));
      parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
        annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
      Requirements.Interfaces.MarginOutput margin = scaledDistance/scale if computeMargin
        "Normalized margin of the last FFT check: >= 0 exactly when it holds, in units of scale"
        annotation (Placement(transformation(extent={{300,-260},{320,-240}})));

      final parameter Integer ns = Internal.get_ns(f_max, f_resolution)
      "Number of FFT sample points (is even and can be expressed as ns = 2^i*3^j*5^k)";
    final parameter SI.Frequency f_max_FFT=f_resolution*div(ns,
        2) "Maximum frequency used by FFT";
      final parameter Integer nf = div(ns,2) + 1 "Number of frequency points";
    final parameter SI.Time Ts=1/(2*f_max_FFT) "Sample period";
    final parameter SI.Time T=(ns - 1)*Ts
      "Simulation time for one FFT calculation";
      Boolean periods_ok
      "= true, if all periods for FFT computations have been long enough";

      final parameter Integer np = max(1,min(integer(ceil(f_max/f_resolution))+1,nf))
      "Number of frequency points used for plotting (only up to interested frequency)";
    final parameter SI.Frequency f_max_plot=(np - 1)*
        f_resolution "Largest frequency shown in the icon plot and stored on file";
      Integer fillColor[3] = if scaledDistance >= 0 then {245,245,245} else {255,218,213}
      "Fill colour of the icon's plot area (grey if satisfied, light red if violated)";
      final Real fA_plot[3*np,2](each start=0, each fixed=true)
      "[frequency, amplitude] matrix used for plotting in icon";
    protected
      outer Requirements.Verify.PrintViolations printViolations
      "Gives the instant that takes the place of the end of the run (useEvaluationTime, evaluationTime)";
      Boolean evaluationTimeReached = printViolations.useEvaluationTime and time >= printViolations.evaluationTime
      "= true from evaluationTime on, if useEvaluationTime = true";
      constant String instanceName =    getInstanceName()
      "Full instance name of this block";
      constant String resultDirectory = Requirements.Internal.getFirstName(instanceName)
      "Directory for the FFT result files (= name of the top-level model)";
      constant String filePrefix =      "FFT." + Requirements.Internal.removeFirstName(instanceName) + "."
      "Prefix of the FFT result file names (FFT.<instance path without model name>.)";

      Real u_buf[ns](each start=0, each fixed=true)
      "Buffer of the sampled values of u for the next FFT";
      Real A_buf[np](each start=0, each fixed=true)
      "Amplitudes of the last FFT at the np plotted frequency points (A_buf[1] = mean value of u)";

      Real Tstart
      "Start time when condition became true and first value of u needs to be stored";
      Real nextTime "Next time to store u value";
      Integer iTick "Number of stored frequency value; starts at iTick=1";
      Boolean startFFT
      "First time instant where u shall be stored in buffer for FFT computation";
      Integer fileIndex "Index of file name (= i-th FFT calculation)";
      Requirements.Types.Property yFFT
      "Property of the last computed FFT (= y once an FFT has been computed)";
    initial equation
      pre(condition)  = false;
      pre(Tstart)     = time - 1;
      pre(nextTime)   = time - 1;
      pre(iTick)      = -1;
      pre(periods_ok) = true;
      yFFT            = Property.Undefined;
      scaledDistance  = 1;
      fileIndex       = 0;
    equation
      // Undefined (not applicable) before the first rising edge of condition,
      // Undecided while the first buffer is being filled, then the verdict of
      // the last computed FFT (fileIndex counts the FFT computations).
      y = if fileIndex > 0 then yFFT else
          (if iTick >= 1 then Property.Undecided else Property.Undefined);

      // Remove previous result files
      when initial() then
         Internal.removeFFTresultFiles(resultDirectory);
      end when;

      // Store u in internal buffer u_buf, if condition becomes true.
      // A condition that is already true at initialization starts the FFT
      // too: the initial equation pre(condition) = false above is meant to
      // make that happen through the edge, but a tool that initializes
      // pre(condition) to condition's own value (Modelon Impact, measured
      // 2026-09-14) never sees the edge, iTick then starts at 0 and the
      // block is dead for the whole run. Saying it explicitly costs nothing
      // where the edge works (Dymola, OpenModelica: identical results).
      startFFT = (condition and not pre(condition)) or (initial() and condition);
      when {initial(), condition, time >= pre(nextTime)} then
         Tstart   = if startFFT then time else pre(Tstart);
         iTick    = if startFFT then 1 else pre(iTick) + 1;
         nextTime = if iTick >= 1 and iTick < ns then Tstart+iTick*Ts else time-1;
         FFT_computation = iTick>=1 and iTick < ns;
      end when;

    algorithm

      // Store actual value of u in buffer
      when {condition, time >= pre(nextTime)} then
        u_buf[iTick] := u;
      end when;

      // After the value of u is stored at the last sample point or when
      // the simulation is terminated and one or more u-values already stored,
      // perform an FFT computation. A tool without terminal() (Modelon Impact)
      // does this at evaluationTime of the inner printViolations instead
      // (useEvaluationTime = true, as for the requirement models). Only the
      // instant itself counts (edge): a buffer that starts later is evaluated
      // when it is full.
      when {iTick == ns, (if printViolations.useEvaluationTime then edge(evaluationTimeReached) else terminal()) and time < nextTime} then
         (A_buf, periods_ok) := Internal.fftScaled(u_buf, np, iTick, Ts, pre(periods_ok), instanceName);
         fileIndex           := pre(fileIndex) + 1;
         if storeFFTonFile and iTick > 1 then
            Internal.saveFFTonFile(resultDirectory, filePrefix, fileIndex, f_max_plot, A_buf, iTick);
         end if;
      end when;

      annotation(Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-300,-300},{300,300}})),
                  Icon(coordinateSystem(preserveAspectRatio=false,
              extent={{-300,-300},{300,300}}), graphics={
            Rectangle(
              extent={{-300,300},{300,-300}},
              lineColor={0,0,0},
              lineThickness=5.0,
              fillColor={210,210,210},
              fillPattern=FillPattern.Solid,
              borderPattern=BorderPattern.Raised),
            Rectangle(
              extent={{-290,200},{290,-290}},
              lineColor={0,0,0},
              lineThickness=5.0,
              fillColor=DynamicSelect({245,245,245},fillColor),
              fillPattern=FillPattern.Solid,
              borderPattern=BorderPattern.Sunken),
            Text(
              extent={{-350,310},{350,350}},
              lineColor={175,175,175},
              textString="%name"),
           Line(points={{-270,-260},{260,-260}}, color={195,195,195}),
           Polygon(
              points={{270,-260},{245,-250},{245,-270},{270,-260}},
              lineColor={195,195,195},
              fillColor={195,195,195},
              fillPattern=FillPattern.Solid),
            Polygon(
              points={{-260,180},{-270,155},{-250,155},{-260,180}},
              lineColor={195,195,195},
              fillColor={195,195,195},
              fillPattern=FillPattern.Solid),
            Line(points={{-260,-270},{-260,170}}, color={195,195,195})}),
        Documentation(info="<html>
<p>
Partial model with the common part of the FFT check blocks
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">WithinAbsoluteDomain</a>,
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a> and
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a>:
the interfaces, the sampling of input <code>u</code> into a buffer, the FFT computation, the storage of
the FFT on file, and the property output <code>y</code>.
</p>
<p>
From <code>f_max</code> and <code>f_resolution</code> the number of sample points <code>ns</code> is
computed with <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.get_ns\">get_ns</a> (even, <code>ns = 2^i*3^j*5^k</code>, maximum FFT
frequency <code>f_max_FFT &ge; 5*f_max</code>), together with the sample period
<code>Ts = 1/(2*f_max_FFT)</code> and the period <code>T = (ns-1)*Ts</code> one FFT needs.
At a rising edge of <code>condition</code> (or if <code>condition</code> is true at initialization),
<code>u</code> is sampled every <code>Ts</code> and stored in buffer <code>u_buf</code>;
<code>FFT_computation</code> is true while the buffer is filled. When <code>ns</code> samples are stored, or the
simulation terminates with a partially filled buffer (<code>terminal()</code>, or <code>evaluationTime</code> of the inner
<a href=\"modelica://Requirements.Verify.PrintViolations\">printViolations</a> when its <code>useEvaluationTime</code> is set), <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.fftScaled\">fftScaled</a> computes the
amplitudes <code>A_buf</code> of the first <code>np</code> frequency points (up to <code>f_max_plot</code>);
if <code>storeFFTonFile = true</code> they are stored with <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.saveFFTonFile\">saveFFTonFile</a>
in file <code>&lt;modelName&gt;/FFT.&lt;instanceName&gt;.&lt;index&gt;.mat</code>. Files of previous runs are removed
at initialization with <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.removeFFTresultFiles\">removeFFTresultFiles</a>.
</p>
<p>
An extending block must compute <code>yFFT</code> and <code>scaledDistance</code> (and may set
<code>fA_plot</code>) in a when-clause with the same condition as the FFT computation. Output <code>y</code> is
Undefined before the first rising edge of <code>condition</code>, Undecided while the first buffer is filled and
<code>yFFT</code> once an FFT has been computed. The optional output <code>margin = scaledDistance/scale</code>
is the normalized margin (&ge; 0 exactly when the check holds).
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
    <td valign=\"top\"> A condition that is already true at initialization starts the FFT explicitly (<code>initial() and condition</code>): a tool that initializes <code>pre(condition)</code> to the condition's own value instead of honouring the initial equation <code>pre(condition) = false</code> (Modelon Impact) never saw the edge and the block stayed dead for the whole run (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Dec. 31, 2026 </td>
    <td valign=\"top\"> A partly filled buffer is also evaluated at <code>evaluationTime</code> of the inner PrintViolations when its <code>useEvaluationTime</code> is set, for tools without <code>terminal()</code> (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
    end PartialFFT;

  function amplitudeFrequencyCurveForIcon
    "Return amplitude = f(frequency) for icon animation"
     extends Modelica.Icons.Function;
     input Real A[:] "Amplitude to plot";
     input Real A_max "Maximum value to be shown";
     output Real line[3*size(A,1),2] "Line to be shown in icon";
  protected
     constant Real x_min = -260 "Minimum x-coordinate in icon";
     constant Real x_max =  260 "Maximum x-coordinate in icon";
     constant Real y_min = -260 "Minimum y-coordinate in icon";
     constant Real y_max =  160 "Maximum y-coordinate in icon";
     Integer nA = size(A,1) "Number of amplitude values";
     Real t "x-coordinate of the current amplitude line in the icon";
     Real y "y-coordinate of the top of the current amplitude line in the icon";
  algorithm
     for i in 1:nA loop
        t := x_min + (x_max-x_min)*(i-1)/(nA-1);
        y := y_min + (y_max-y_min)*min(A[i],A_max)/A_max;
        line[1+3*(i-1):1+3*(i-1)+2,:] :=[t,y_min; t,y; t,y_min];
     end for;
    annotation (Documentation(info="<html>
<p>
Converts the amplitude spectrum <code>A</code> of an FFT into a polyline in the coordinates of the
icon of the FFT blocks (x from -260 to 260, y from -260 to 160). Every amplitude
<code>A[i]</code> becomes a vertical line from the frequency axis up to the scaled amplitude, drawn as the
three points <code>[t,y_min; t,y; t,y_min]</code>, so the result has <code>3*size(A,1)</code> rows.
The frequency points are spread evenly over the x-range; amplitudes are scaled by
<code>A_max</code> and clipped at <code>A_max</code>. The result is shown with <code>DynamicSelect</code>
in the icons of <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">WithinAbsoluteDomain</a>, <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a> and
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a>.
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
</html>"));
  end amplitudeFrequencyCurveForIcon;

  function checkRelativeDomain
    "WithinRelativeDomain's whole evaluation in one call: base frequency, scaled limit curve, check, icon curves"
    import Requirements.Types.Property;
    extends Modelica.Icons.Function;
    input Real A_buf[:] "Amplitudes";
    input SI.Frequency f_resolution "Frequency resolution of A_buf";
    input SI.Frequency f_base "Nominal base frequency";
    input Real searchInterval "in [%] of f_base";
    input Real maxAmplitude[:,2] "[frequency in Hz, amplitude in %]";
    input SI.Frequency f_max_plot "Frequency of the last element of A_buf";
    input Boolean periods_ok "= true, if all FFTs so far covered the required period";
    output SI.Frequency f_base2 "Real base frequency";
    output Real A_base2 "Amplitude at the real base frequency";
    output Real maxAmplitude2[size(maxAmplitude,1),2] "[frequency in Hz, amplitude]";
    output Real A_max_plot "Amplitude at the top of the icon plot";
    output Real A_max_plot_perCent "A_max_plot in [%] of A_base2";
    output Real maxAmplitudePlot[size(maxAmplitude,1),2] "Scaled limit curve in icon coordinates";
    output Real f_base2_line[2,2] "Vertical line at f_base2 in icon coordinates";
    output Real fA_plot[3*size(A_buf,1),2] "Amplitude spectrum in icon coordinates";
    output Property property "Result of the check";
    output Real scaledDistance "Minimum distance of A_buf to the scaled limit curve, divided by its maximum";
  algorithm
    (f_base2, A_base2)  := findBaseFrequency(f_resolution, f_base, searchInterval, A_buf);
    maxAmplitude2       := [maxAmplitude[:,1], maxAmplitude[:,2]*(A_base2/100)];
    A_max_plot          := max(maxAmplitude2[:,2]) + 0.1*A_base2;
    A_max_plot_perCent  := if A_base2 > 0 then A_max_plot*100/A_base2 else 0;
    maxAmplitudePlot    := maxAmplitudeCurveForIcon(maxAmplitude2, A_max_plot, f_max_plot);
    f_base2_line        := baseAmplitudeForIcon(f_base2, f_max_plot, A_base2, A_max_plot);
    fA_plot             := amplitudeFrequencyCurveForIcon(A_buf, A_max_plot);
    (property, scaledDistance) := checkDomain(A_buf, f_max_plot, maxAmplitude2, periods_ok);
    annotation (Documentation(info="<html>
<p>
Performs the complete evaluation of block
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a>
after an FFT has been computed, in one call:
</p>
<ol>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.findBaseFrequency\">findBaseFrequency</a>
     determines the real base frequency <code>f_base2</code> (largest amplitude <code>A_base2</code>
     within <code>searchInterval</code> [%] around <code>f_base</code>).</li>
<li> The relative limit curve <code>maxAmplitude</code> (amplitudes in [%]) is scaled to absolute
     amplitudes: <code>maxAmplitude2 = [maxAmplitude[:,1], maxAmplitude[:,2]*A_base2/100]</code>.</li>
<li> The icon curves <code>maxAmplitudePlot</code>, <code>f_base2_line</code> and <code>fA_plot</code>
     are computed with <code>A_max_plot = max(maxAmplitude2[:,2]) + 0.1*A_base2</code> as top of the plot.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkDomain\">checkDomain</a>
     checks <code>A_buf</code> against <code>maxAmplitude2</code> and returns
     <code>property</code> and <code>scaledDistance</code>.</li>
</ol>
<p>See <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a>
for why this is one function rather than several equations in a when-clause.</p>
</html>"));
  end checkRelativeDomain;

  function checkTHD
    "MaxTotalHarmonicDistortion's whole evaluation in one call: base frequency, THD, check, icon curves"
    import Requirements.Types.Property;
    extends Modelica.Icons.Function;
    input Real A_buf[:] "Amplitudes";
    input SI.Frequency f_resolution "Frequency resolution of A_buf";
    input SI.Frequency f_base "Nominal base frequency";
    input Real searchInterval "in [%] of f_base";
    input Integer n_harmonics "Number of harmonics to take into account";
    input Real THDmax "Total harmonic distortion limit";
    input SI.Frequency f_max_plot "Frequency of the last element of A_buf";
    input Boolean periods_ok "= true, if all FFTs so far covered the required period";
    output SI.Frequency f_base2 "Real base frequency";
    output Real A_base2 "Amplitude at the real base frequency";
    output Integer index_base2 "Index of f_base2 in A_buf";
    output Real A_max_plot "Amplitude at the top of the icon plot (= max(A_buf))";
    output Real f_base2_line[2,2] "Vertical line at f_base2 in icon coordinates";
    output Real fA_plot[3*size(A_buf,1),2] "Amplitude spectrum in icon coordinates";
    output Real THD "Total harmonic distortion";
    output Real scaledDistance "= THDmax - THD";
    output Property property "Result of the check";
  algorithm
    (f_base2, A_base2, index_base2) := findBaseFrequency(f_resolution, f_base, searchInterval, A_buf);
    A_max_plot     := max(A_buf);
    f_base2_line   := baseAmplitudeForIcon(f_base2, f_max_plot, A_base2, A_max_plot);
    fA_plot        := amplitudeFrequencyCurveForIcon(A_buf, A_max_plot);
    THD            := calculateTHD(index_base2, n_harmonics, A_buf);
    scaledDistance := THDmax - THD;
    property       := if scaledDistance >= 0 then
                         (if periods_ok then Property.Satisfied else Property.Undecided) else Property.Violated;
    annotation (Documentation(info="<html>
<p>
Performs the complete evaluation of block
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a>
after an FFT has been computed, in one call:
</p>
<ol>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.findBaseFrequency\">findBaseFrequency</a>
     determines the real base frequency <code>f_base2</code>, its amplitude <code>A_base2</code> and
     its index <code>index_base2</code> in <code>A_buf</code>.</li>
<li> The icon curves <code>f_base2_line</code> and <code>fA_plot</code> are computed with
     <code>A_max_plot = max(A_buf)</code> as top of the plot.</li>
<li> <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.calculateTHD\">calculateTHD</a>
     computes the total harmonic distortion <code>THD</code> from harmonics 2 .. <code>n_harmonics</code>.</li>
<li> <code>scaledDistance = THDmax - THD</code>; <code>property</code> is Violated if
     <code>scaledDistance &lt; 0</code>, otherwise Satisfied if <code>periods_ok</code>
     and Undecided if not.</li>
</ol>
<p>See <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a>
for why this is one function rather than several equations in a when-clause.</p>
</html>"));
  end checkTHD;

  function checkDomain "Check whether FFT is in required domain"
    import Requirements.Types.Property;

    extends Modelica.Icons.Function;
    input Real A[:] "Amplitudes";
    input SI.Frequency f_max "Frequency value of A[n]";
    input Real maxAmplitude[:,2] "Maximum amplitude";
    input Boolean periods_ok "= true, if all FFTs so far covered the required period";
    output Requirements.Types.Property property "Result of the check";
    output Real scaledDistance
      "Minimum distance of A to maxAmplitude in the checked band, divided by the largest value of maxAmplitude";
  protected
    Integer nA=size(A,1) "Number of amplitude values";
    Real    fMin "Lowest frequency of the checked band", fMax "Highest frequency of the checked band";
    Real    df = f_max/(nA-1) "Frequency step of A";
    // Sized by the input A, not "[:]": a function's local arrays need a size
    // that follows from its inputs (Modelon Impact refuses an undefined size
    // outright, "Using variables with undefined size is not supported"). The
    // checked band is the slice 1:n of each, with n = iMax - iMin + 1 <= nA.
    Real    diff[size(A,1)] "Limit minus amplitude in the checked band (elements 1:n)";
    Integer iMin "Index of the first checked frequency point", iMax "Index of the last checked frequency point", n "Number of checked frequency points";
    Real f[size(A,1)] "Frequencies of the checked band (elements 1:n)";
  algorithm
    // Determine frequency domain that must be checked
    fMin :=max(0, maxAmplitude[1, 1]);
    fMax :=min(f_max, maxAmplitude[size(maxAmplitude,1), 1]);

    // Find points of frequency axis
    iMin :=max(integer(ceil(fMin/df))+1, 1);
    iMax :=min(integer(floor(fMax/df))+1, nA);
    n :=iMax - iMin + 1;

    // Compute difference over the checked band
    // (f is limited to the band, because (i-1)*df can lie outside of it by rounding;
    // the factor 1.001 enlarges the amplitudes only, not the frequencies)
    for i in 1:n loop
       f[i] := min(max((iMin + i - 2)*df, fMin), fMax);
    end for;
    diff[1:n] := 1.001*interpolate(maxAmplitude, f[1:n]) - A[iMin:iMax];

    // Compute scaled distance
    // guarded: a limit curve that is still all zeros (the relative domain
    // before its first FFT) must not divide by zero if a tool evaluates
    // this speculatively at initialization
    scaledDistance :=min(diff[1:n])/max(max(maxAmplitude[:, 2]), Modelica.Constants.small);
    property :=if scaledDistance >= 0 then
                  (if periods_ok then Property.Satisfied else Property.Undecided) else Property.Violated;
    annotation (Documentation(info="<html>
<p>
Checks whether the FFT amplitudes <code>A</code> (equidistant frequency points from 0 to <code>f_max</code>)
lie below the limit curve <code>maxAmplitude</code> (a polygon [frequency in Hz, amplitude]).
Only the frequency band covered by both the FFT and the limit curve is checked, that is from
<code>max(0, maxAmplitude[1,1])</code> to <code>min(f_max, maxAmplitude[end,1])</code>.
The limit curve is linearly interpolated with
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.interpolate\">interpolate</a> at the frequency points of this band, and the interpolated amplitudes are enlarged by 0.1 %
to tolerate rounding.
</p>
<p>
<code>scaledDistance</code> is the smallest difference \"limit minus amplitude\" in the band, divided by the
largest value of the limit curve (guarded against a curve that is all zeros). <code>property</code> is
Violated if <code>scaledDistance &lt; 0</code>; otherwise Satisfied if <code>periods_ok</code> and Undecided
if not (the FFT was computed from a partially filled buffer).
Used by <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">WithinAbsoluteDomain</a> and <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkRelativeDomain\">checkRelativeDomain</a>.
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
    <td valign=\"top\"> Local arrays <code>diff</code> and <code>f</code> sized by the input <code>A</code> instead of <code>[:]</code>, the checked band as the slice <code>1:n</code>; division by the limit curve's maximum guarded against an all-zero curve. Modelon Impact refuses a local array of undefined size (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Dec. 29, 2026 </td>
    <td valign=\"top\"> The factor 1.001 enlarges the amplitudes of the limit curve only; before, it also scaled the frequencies, and a limit curve that starts above 0 Hz stopped the simulation (\"u out of range\")</td></tr>
</table>
</html>"));
  end checkDomain;

  function get_ns "Return number of sample points"
    extends Modelica.Icons.Function;
    input SI.Frequency f_max "Maximum frequency of interest";
    input SI.Frequency f_resolution "Frequency resolution";
     input Integer f_max_factor(min=1)=5
      "Maximum FFT frequency >= f_max*f_max_factor (sample frequency = 2*Maximum FFT Frequency)";
     output Integer ns
      "Number of sample points that can be expressed as ns = 2^i*3^j*5^k and ns is even";
  protected
     Integer ns1 "Candidate number of sample points, then its remainder after removing factors 2, 3, 5";
  algorithm
     // Check input arguments
     assert(f_resolution > 0, "f_resolution > 0 required");
     assert(f_max > f_resolution, "f_max > f_resolution required");

     // Compute best ns according to f_max*f_max_factor and f_resolution = roundAgainstInfinity(2*f_max*f_max_factor/f_resolution)
     ns1 :=2*integer(ceil(f_max*f_max_factor/f_resolution));

     // If necessary, enlarge ns1 so that it is even and can be expressed as 2^i*3^j*5^k
     ns :=if mod(ns1, 2) == 0 then ns1 else ns1 + 1;

     while true loop
        ns1 :=ns;
        while mod(ns1,2) == 0 loop ns1 :=div(ns1, 2);end while;
        while mod(ns1,3) == 0 loop ns1 :=div(ns1, 3);end while;
        while mod(ns1,5) == 0 loop ns1 :=div(ns1, 5);end while;

        if ns1 <= 1 then
           break;
        end if;
        ns :=ns + 2;
     end while;
    annotation (Documentation(info="<html>
<p>
Returns the number of sample points <code>ns</code> of the FFT buffer for a maximum frequency of interest
<code>f_max</code> and a frequency resolution <code>f_resolution</code>. Starting from
<code>2*ceil(f_max*f_max_factor/f_resolution)</code> (so that the maximum FFT frequency is at least
<code>f_max_factor*f_max</code>), <code>ns</code> is increased in steps of 2 until it is even and can be
written as <code>ns = 2^i*3^j*5^k</code>, which is the size the FFT of the Modelica Standard Library
computes efficiently. Requires <code>f_resolution &gt; 0</code> and <code>f_max &gt; f_resolution</code>
(asserted). Used to set parameter <code>ns</code> of <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.PartialFFT\">PartialFFT</a>.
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
</html>"));
  end get_ns;

  function interpolate
    "Interpolate polygon (abscissa values must be within polygon values)"
     extends Modelica.Icons.Function;
     input Real polygon[:,2] "Polygon [abscissa, ordinate] with increasing abscissa values";
     input Real u[:] "Evaluate polygon at u";
     output Real y[size(u,1)] "Interpolated value";
  protected
     Integer np = size(polygon,1) "Number of polygon points";
     Integer nu = size(u,1) "Number of abscissa values to evaluate";
     Real u1 "Abscissa of left interval point", u2 "Abscissa of right interval point",
          y1 "Ordinate of left interval point", y2 "Ordinate of right interval point";
     Integer j "Index of left interval point";
  algorithm
     j :=1;
     for i in 1:nu loop
        // Check input argument
        assert(u[i] >= polygon[1,1] and u[i] <= polygon[np,1], "u out of range");

        // Interpolate all u values (assuming polygon and u are monotonically increasing)
        for k in j+1:np loop
           if u[i] < polygon[k,1] or k == np then
              j:= k - 1;
              break;
           end if;
        end for;

        // Get interpolation data
        u1 := polygon[j,   1];
        u2 := polygon[j+1, 1];
        y1 := polygon[j,   2];
        y2 := polygon[j+1, 2];

        // Interpolate
        assert(u2 > u1, "Table index must be increasing");
        y[i] := y1 + (y2 - y1)*(u[i] - u1)/(u2 - u1);
     end for;
    annotation (Documentation(info="<html>
<p>
Linear interpolation of the polygon <code>polygon[:,2]</code> (columns abscissa and ordinate) at the
abscissa values <code>u</code>. The abscissa values of the polygon must be strictly increasing, and
<code>u</code> must be increasing and lie within the first and last abscissa value of the polygon; both
conditions are checked with <code>assert</code>. Since <code>u</code> is increasing, the search for
the interval of <code>u[i]</code> starts at the interval found for <code>u[i-1]</code>.
Used by <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkDomain\">checkDomain</a> to evaluate the limit curve at the FFT frequency points.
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
<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> Unused protected variable <code>k</code> removed (shadowed by the for-loop index) (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end interpolate;

  function maxAmplitudeCurveForIcon
    "Return maxAmplitude = f(frequency) for icon animation in defined icon area"
     extends Modelica.Icons.Function;
     input Real A[:,2] "Amplitude to plot";
     input Real A_max "Maximum value to be shown";
     input Real f_max "Maximum frequency to be shown";
     output Real line[size(A,1),2] "Line to be shown in icon";

  protected
     constant Real x_min = -260 "Minimum x-coordinate in icon";
     constant Real x_max =  260 "Maximum x-coordinate in icon";
     constant Real y_min = -260 "Minimum y-coordinate in icon";
     constant Real y_max =  160 "Maximum y-coordinate in icon";

     Integer nA = size(A,1) "Number of points of the limit curve";
     Real f1 "Frequency of the last point below f_max";
     Real f2 "Frequency of the first point above f_max";
     Real Af "Limit curve interpolated at f_max";
  algorithm
     for i in 1:nA loop
        if A[i,1] <= f_max then
           line[i,1] := x_min + (x_max-x_min)*A[i,1]/f_max;
           line[i,2] := y_min + (y_max-y_min)*min(A[i,2],A_max)/A_max;
        elseif i > 1 then
           if A[i-1,1] < f_max then
              f1 :=A[i - 1, 1];
              f2 :=A[i, 1];
              Af :=A[i - 1, 2] + (A[i, 2] - A[i - 1, 2])*(f_max - f1)/(f2 - f1);
              line[i,1] := x_max;
              line[i,2] := y_min + (y_max-y_min)*min(Af,A_max)/A_max;
           else
              line[i,1] := line[i-1,1];
              line[i,2] := line[i-1,2];
           end if;
        else
           line[1,1] := x_max;
           line[1,2] := y_min + (y_max-y_min)*min(A[1,2],A_max)/A_max;
        end if;
     end for;
    annotation (Documentation(info="<html>
<p>
Converts the limit curve <code>A</code> ([frequency in Hz, amplitude]) into icon coordinates of the FFT
blocks (x from -260 to 260 for frequencies 0 .. <code>f_max</code>, y from -260 to 160 for amplitudes
0 .. <code>A_max</code>, amplitudes clipped at <code>A_max</code>). A point beyond <code>f_max</code>
that follows a point below <code>f_max</code> is replaced by the curve interpolated at <code>f_max</code>
at the right border of the plot; further points repeat the previous point. If already the first point
lies beyond <code>f_max</code>, it is drawn at the right border at its own (clipped) amplitude. The result is the red
limit line in the icons of <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">WithinAbsoluteDomain</a> and <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a>.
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
<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> If the first point of the limit curve lies beyond <code>f_max</code>, it is now drawn at the right border of the plot in icon coordinates; before it was set to <code>{0, A_max}</code> in data units (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end maxAmplitudeCurveForIcon;

  impure function saveFFTonFile "Save FFT computation on file"
     import Modelica.Utilities.Streams.print;
     extends Modelica.Icons.Function;
     input String resultDirectory "Directory where results shall be stored";
     input String filePrefix
      "First part of file name (= FFT.<instanceName>.)";
     input Integer fileIndex "Index of FFT computation";
    input SI.Frequency f_max "Maximum frequency";
     input Real    A[:] "Amplitude";
     input Integer iTick "Number of stored sample points (nothing is stored if iTick <= 1)";
  protected
     Integer nA = size(A,1) "Number of amplitude values";
     Real fA[3*size(A,1),2] "[frequency, amplitude] matrix written on file (one vertical line per frequency)";
     Real f "Frequency of the current amplitude";
     String fileName "Full path name of the result file";
  algorithm
     if iTick > 1 then
        // Create directory (if it does not yet exist)
        Modelica.Utilities.Files.createDirectory(resultDirectory);

        // Construct full path name
        fileName :=Modelica.Utilities.Files.fullPathName(resultDirectory + "/" + filePrefix + String(fileIndex) + ".mat");

        // Remove file, if it exists
        Modelica.Utilities.Files.removeFile(fileName);

        // Construct output matrix
        for i in 1:nA loop
           f := f_max*(i-1)/(nA-1);
           fA[1+3*(i-1):1+3*(i-1)+2,:] :=[f,0; f,A[i]; f,0];
        end for;

        // Write matrix on file and print message
        Modelica.Utilities.Streams.writeRealMatrix(fileName, "FFT", fA);
        print("... FFT results stored on file: " + fileName);
     end if;
    annotation (Documentation(info="<html>
<p>
Stores the amplitudes <code>A</code> of one FFT computation in the MATLAB file
<code>resultDirectory/filePrefix&lt;fileIndex&gt;.mat</code> as matrix <code>FFT</code> and prints the file
name. The directory is created if needed and an existing file of the same name is removed first. Each
amplitude <code>A[i]</code> at frequency <code>f = f_max*(i-1)/(size(A,1)-1)</code> is written as the three
rows <code>[f,0; f,A[i]; f,0]</code>, so that plotting column 2 over column 1 shows the spectrum as vertical
lines. Nothing is stored if <code>iTick &le; 1</code>. Called by
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.PartialFFT\">PartialFFT</a> after every FFT when <code>storeFFTonFile = true</code>.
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
</html>"));
  end saveFFTonFile;

  impure function fftScaled "Compute scaled FFT"
    import Modelica.Utilities.Streams.print;

    extends Modelica.Icons.Function;
    input Real u_buf[:] "Signal for which FFT shall be computed; (size(u_buf,1) MUST be EVEN and should be an integer multiple of 2,3,5, that is size(u_buf,1) = 2^a*3^b*5^c, with a,b,c Integer >= 0)";
    input Integer nf(min=1) "Number of frequency points that shall be returned in amplitudes and phases (typically: nf = max(1,min(integer(ceil(f_max/f_resolution))+1,nf_max))); the maximal possible value is nf_Max=div(size(u_buf,1),2)+1)";
    input Integer iTick "Number of sample points that have been stored in u_buf";
    input SI.Time Ts "Sample period of FFT";
    input Boolean pre_periods_ok "Previous value of periods_ok";
    input String instanceName="???" "Instance name used in the warning message";
    output Real A_buf[nf] "Amplitudes at the first nf frequency points (A_buf[1] = mean value of u)";
    output Boolean periods_ok "= false, if this or a previous FFT was computed from a partially filled buffer";
  protected
    Real A[div(size(u_buf,1),2)+1] "Amplitudes of all frequency points";
    Integer ns = size(u_buf,1) "Size of the buffer";
    Real u_buf2[size(u_buf,1)] "Buffer with mean value removed (zero-padded if not completely filled)";
    Real u_DC "Mean value of the stored samples";
    SI.Time T_req=(ns - 1)*Ts
      "Required period for FFT computation";
    SI.Time T_act=(iTick - 1)*Ts
      "Actually used period for FFT computation";
    Integer info "Return code of the FFT (0 = success)";
  algorithm
    periods_ok :=pre_periods_ok;
    if iTick < ns then
       // Buffer was not completely filled
       u_DC                := sum(u_buf[1:iTick]) / iTick;
       u_buf2[1:iTick]     := u_buf[1:iTick] - fill(u_DC, iTick);
       u_buf2[iTick+1:end] := zeros(ns-iTick);
       periods_ok          := false;

       print("<html><p style=\"font-family:Arial; font-weight:bold; color:blue;\">FFT of " + instanceName + " probably wrong because simulation time too short for f_resolution<br>" +
             "&nbsp;&nbsp;&nbsp; Required period for FFT computation: " + String(T_req) + " s<br>" +
             "&nbsp;&nbsp;&nbsp; Actual period for FFT computation: " + String(T_act) + " s</p></html>");
       /*
     print("... FFT probably wrong because simulation time too short for f_resolution\n" +
           "    Required period for FFT computation: " + String(T_req) + " s\n" +
           "    Actual period for FFT computation  : " + String(T_act) + " s");
     */
    else
       // Buffer is completely filled
       u_DC   := sum(u_buf)/ns;
       u_buf2 := u_buf - fill(u_DC,ns);
    end if;
    (info,A) := Modelica.Math.FastFourierTransform.Internal.rawRealFFT(u_buf2);
    assert(info==0,"FFT not computed; info = " + String(info));
    // Correction for the Modelica Standard Library 4.1.0: ModelicaFFT_kiss_fftr
    // (Resources/C-Sources/ModelicaFFT.c, line 565) divides by the number of
    // frequency points ns/2+1. The amplitude of a sine is |X|/(ns/2), so all
    // amplitudes are too low by (ns/2)/(ns/2+1), 2 % at ns = 100. Remove the
    // factor when the Modelica Standard Library is corrected.
    // Mean value: replaced by u_DC, not affected. Nyquist frequency (A[ns/2+1]):
    // would need half of this factor, but the FFT blocks never use it, since
    // get_ns gives a maximum FFT frequency >= 5*f_max.
    A_buf    := A[1:nf]*((div(ns,2) + 1)/div(ns,2));
    A_buf[1] := u_DC;

    annotation (Documentation(info="<html>
<p>
Computes the amplitude spectrum of the samples <code>u_buf</code> (sample period <code>Ts</code>) with
<code>Modelica.Math.FastFourierTransform.Internal.rawRealFFT</code> and returns the amplitudes of the
first <code>nf</code> frequency points in <code>A_buf</code>; <code>A_buf[1]</code> is the mean value of
the samples. The mean value is removed from the samples before the FFT.
The amplitudes are multiplied by <code>(ns/2+1)/(ns/2)</code>, <code>ns = size(u_buf,1)</code>, because
version 4.1.0 of the Modelica Standard Library divides by <code>ns/2+1</code> instead of <code>ns/2</code>. At the
Nyquist frequency (<code>nf = ns/2+1</code>, not used by the FFT blocks) the returned value is twice the amplitude.
</p>
<p>
If the buffer is not completely filled (<code>iTick &lt; size(u_buf,1)</code>, e.g. because the simulation
ended), the stored samples are zero-padded, <code>periods_ok</code> is set to false and a message
with the required and the actual period is printed; otherwise <code>periods_ok</code> keeps the value
<code>pre_periods_ok</code>. The function asserts that the FFT succeeded. Called by
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.PartialFFT\">PartialFFT</a>.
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
<tr><td valign=\"top\"> Dec. 29, 2026 </td>
    <td valign=\"top\"> Amplitudes corrected by the factor <code>(ns/2+1)/(ns/2)</code>: the Modelica Standard Library 4.1.0 returns them too low by <code>(ns/2)/(ns/2+1)</code></td></tr>
</table>
</html>"));
  end fftScaled;

  impure function removeFFTresultFiles
    "Remove FFT results files of previous simulation runs of the current model (if they exist)"
    import Modelica.Utilities.Internal.FileSystem;
    import Modelica.Utilities.Strings;
    import Modelica.Utilities.Streams.print;

    extends Modelica.Icons.Function;
    input String resultDirectory
      "Existing directory where the results are stored";
  protected
    impure function removeFFTresultFiles2
      "Remove all files starting with \"FFT.\" in directory"
       extends Modelica.Icons.Function;
       input String directory
        "Existing directory where the results are stored";
    protected
       Integer nFiles = FileSystem.getNumberOfFiles(directory) "Number of files in directory";
       String files[nFiles] = FileSystem.readDirectory(directory,nFiles) "Names of the files in directory";
    algorithm
       for i in 1:nFiles loop
          // Determine whether file starts with "FFT."
          if Strings.length(files[i]) > 4 then
             if Strings.substring(files[i],1,4) == "FFT." then
                // Remove file
                Modelica.Utilities.Files.removeFile(directory + "/" + files[i]);
             end if;
          end if;
       end for;
      annotation (Documentation(info="<html>
<p>
Deletes all files in the existing directory <code>directory</code> whose name starts with
<code>\"FFT.\"</code> (and is longer than four characters). The directory listing is read with
<code>Modelica.Utilities.Internal.FileSystem</code>; other files and sub-directories are not touched.
Helper of removeFFTresultFiles, which checks first that the directory exists.
</p>
</html>"));
    end removeFFTresultFiles2;

  algorithm
    if Modelica.Utilities.Files.exist(resultDirectory) then
       print("... Files FFT.* are removed in directory " +
             Modelica.Utilities.Files.fullPathName(resultDirectory));
       removeFFTresultFiles2(resultDirectory);
    end if;
    annotation (Documentation(info="<html>
<p>
Removes the result files <code>FFT.*</code> of previous simulation runs from directory
<code>resultDirectory</code>, if this directory exists, and prints a message. The files are found by the
protected function <code>removeFFTresultFiles2</code>, which deletes all files whose name starts with
<code>\"FFT.\"</code>. Called once at initialization by
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.PartialFFT\">PartialFFT</a> with the name of the simulated model as directory, so that the
result files of a new run (see <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.saveFFTonFile\">saveFFTonFile</a>) are not mixed with old ones.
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
</html>"));
  end removeFFTresultFiles;

  function findBaseFrequency
    "Find real base frequency (search around an interval of f_base for the largest amplitude"
    import Modelica.Utilities.Streams.print;
    extends Modelica.Icons.Function;
    input SI.Frequency f_resolution "Frequency resolution of A_buf";
    input SI.Frequency f_base "Nominal base frequency";
    input Real searchInterval "in [%] of f_base";
    input Real A_buf[:] "Amplitudes (A_buf[i] at frequency (i-1)*f_resolution)";
    output SI.Frequency f_baseReal "Real base frequency (largest amplitude in the search range)";
    output Real A_baseReal "Amplitude at f_baseReal";
    output Integer index_baseReal "Index of f_baseReal in A_buf";
  protected
    Integer nf = size(A_buf,1) "Number of frequency points";
    SI.Frequency f1 "Lower end of the search interval";
    SI.Frequency f2 "Upper end of the search interval";
    Integer i1 "First index of the search range";
    Integer i2 "Last index of the search range";
    Integer j "Index of the largest amplitude found so far";
    Real Aj "Largest amplitude found so far";
  algorithm
    f1 := (100 - searchInterval)/100*f_base;
    f2 := (100 + searchInterval)/100*f_base;
    i1 := min(nf, max(1,integer(floor(f1/f_resolution)) + 1));
    i2 := min(nf,integer(ceil(f2/f_resolution)) + 1);
    if i1 == i2 then
       i1 := max(1, i1 - 1);
       i2 := min(nf, i2 + 1);
    end if;

    j  := i1;
    Aj := A_buf[j];
    for i in i1+1:i2 loop
       if A_buf[i] > Aj then
          j  := i;
          Aj := A_buf[i];
       end if;
    end for;

    f_baseReal   := f_resolution*(j - 1);
    A_baseReal := Aj;
    index_baseReal := j;
    annotation (Documentation(info="<html>
<p>
Searches the amplitude spectrum <code>A_buf</code> (<code>A_buf[i]</code> at frequency
<code>(i-1)*f_resolution</code>) for the largest amplitude near the nominal base frequency
<code>f_base</code> and returns this real base frequency <code>f_baseReal</code>, its amplitude
<code>A_baseReal</code> and its index <code>index_baseReal</code>. The search interval is meant to be
<code>f_base</code> &plusmn; <code>searchInterval</code> [%], that is the indices from
<code>floor(f1/f_resolution)+1</code> to <code>ceil(f2/f_resolution)+1</code> with
<code>f1 = (1 - searchInterval/100)*f_base</code> and <code>f2 = (1 + searchInterval/100)*f_base</code>,
limited to <code>1 .. size(A_buf,1)</code>. If both indices coincide, the range is widened by one
frequency point on each side (again limited to <code>1 .. size(A_buf,1)</code>).
</p>
<p>
Used by <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkRelativeDomain\">checkRelativeDomain</a> and
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkTHD\">checkTHD</a>.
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
<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> Upper search index computed from <code>f2</code> instead of <code>f1</code> (the range above <code>f_base</code> was never searched); if both indices coincide, the range is widened by one point on each side instead of to the whole spectrum (which also gave index 0 or <code>nf+1</code>, out of range); the lower index is limited to <code>nf</code> (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end findBaseFrequency;

  function calculateTHD
    "Compute Total Harmonic Distortion from amplitude of FFT"
    import Modelica.Utilities.Streams.print;
    extends Modelica.Icons.Function;
    input Integer iBase "A_buf[iBase] is computed base frequency";
    input Integer n_harmonics "Number of harmonics to take into account";
    input Real A_buf[:] "Amplitudes (A_buf[i] at frequency (i-1)*f_resolution)";
    output Real thd "Total harmonic distortion";
  protected
    Integer nf = size(A_buf,1) "Number of frequency points";
    Integer di "Half width of the search window around a harmonic, from the base index";
    Integer dj "Half width of the search window around a harmonic, from the harmonic number";
    Integer j0 "Zero-based index of the current harmonic";
    Integer j1 "First index of the search window of the current harmonic";
    Integer j2 "Last index of the search window of the current harmonic";
  algorithm
    thd := 0;
    di  := max(1, div(iBase,4));
    for i in 2:n_harmonics loop
       j0  := i*(iBase-1) "Index of higher harmonics frequency";
       dj  := div(i,2);
       j1  := max(1, 1 + max(j0-dj, j0-di));
       j2  := min(nf, 1 + min(j0+dj, j0+di));
       if j1 <= j2 then
          thd := thd + max(A_buf[j1:j2])^2;
       end if;
    end for;
    thd := if A_buf[iBase] > 0 then sqrt(thd)/A_buf[iBase] else
             (if thd > 0 then Modelica.Constants.inf else 0);

    annotation (Documentation(info="<html>
<p>
Computes the total harmonic distortion of the amplitude spectrum <code>A_buf</code> with base frequency at
index <code>iBase</code>:
</p>
<blockquote><pre>
thd = sqrt(A_2^2 + A_3^2 + ... + A_n^2) / A_buf[iBase],   n = n_harmonics
</pre></blockquote>
<p>
<code>A_i</code> is the largest amplitude in a small window around the frequency index of the
<code>i</code>-th harmonic, <code>1 + i*(iBase-1)</code>, of half width <code>min(div(i,2), max(1,div(iBase,4)))</code>,
which tolerates a base frequency that is not exactly on the frequency grid. The window is cut at both ends
of <code>A_buf</code>; a harmonic whose window lies completely beyond the end of <code>A_buf</code> is
ignored (it is outside the computed frequency band). If <code>A_buf[iBase] = 0</code>, <code>thd</code> is
<code>Modelica.Constants.inf</code> if a harmonic is present and 0 otherwise. Used by <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkTHD\">checkTHD</a> for block
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a>.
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
<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> Search window of a harmonic limited to <code>1 .. size(A_buf,1)</code> and a harmonic beyond the end of <code>A_buf</code> ignored (before, <code>max</code> was taken over an empty array); guarded against <code>A_buf[iBase] = 0</code> (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end calculateTHD;

  function baseAmplitudeForIcon
    "Determine amplitude line of base frequency for icon"
    extends Modelica.Icons.Function;
    input SI.Frequency f_baseReal "Real base frequency";
    input SI.Frequency f_max_plot "Frequency at the right end of the icon plot";
    input Real A_f_baseReal "Amplitude at f_baseReal";
    input Real A_max_plot "Maximum amplitude in %";
    output Real line[2,2] "Vertical line from the frequency axis to A_f_baseReal in icon coordinates";
  protected
    constant Real x_min = -260 "Minimum x-coordinate in icon";
    constant Real x_max =  260 "Maximum x-coordinate in icon";
    constant Real y_min = -260 "Minimum y-coordinate in icon";
    constant Real y_max =  160 "Maximum y-coordinate in icon";
    Real x "x-coordinate of f_baseReal in the icon";
    Real y "y-coordinate of A_f_baseReal in the icon";
  algorithm
    x    := x_min + (x_max - x_min)*f_baseReal/f_max_plot;
    y    := y_min + (y_max - y_min)*A_f_baseReal/A_max_plot;
    line := {{x,y_min},{x,y}};
    annotation (Documentation(info="<html>
<p>
Returns a vertical line in the icon coordinates of the FFT blocks (x from -260 to 260 for frequencies
0 .. <code>f_max_plot</code>, y from -260 to 160 for amplitudes 0 .. <code>A_max_plot</code>) from the
frequency axis at <code>f_baseReal</code> up to amplitude <code>A_f_baseReal</code>. It marks the real base
frequency found by <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.findBaseFrequency\">findBaseFrequency</a> in the icons of
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a> and <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a>.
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
</html>"));
  end baseAmplitudeForIcon;

  annotation (Documentation(info="<html>
<p>
Internal components of the FFT check blocks of package
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>; they should not be
used directly. The package contains:
</p>
<ul>
<li> the partial model <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.PartialFFT\">PartialFFT</a> with the sampling of the input signal,
     the FFT computation and the interfaces common to all FFT blocks;</li>
<li> the functions <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkDomain\">checkDomain</a>,
     <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkRelativeDomain\">checkRelativeDomain</a> and
     <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.checkTHD\">checkTHD</a> that evaluate the checks after an FFT has been computed;</li>
<li> numerical helpers (<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.get_ns\">get_ns</a>, <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.fftScaled\">fftScaled</a>,
     <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.findBaseFrequency\">findBaseFrequency</a>, <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.calculateTHD\">calculateTHD</a>,
     <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.Internal.interpolate\">interpolate</a>, ...);</li>
<li> functions that compute the curves animated in the icons and that store or remove the FFT result files.</li>
</ul>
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
    <td valign=\"top\"> Functions <code>checkRelativeDomain</code> and <code>checkTHD</code> added (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Runs in Modelon Impact; see the <a href=\"modelica://Requirements.UsersGuide.ReleaseNotes.Version_0_7_1\">release notes of version 0.7.1</a> for the four changes and the comparison with Dymola and OpenModelica (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.3", updated = "2026-12-31T06:47:28Z",
      semanticHash = "018b141ea1c8074548fd184a81b7de14919b3bfd6d85aea163dbb07f1b632c0c",
      effects = {
        __CMP_Effect(id = "spectrum-functions.through-the-blocks", provides = {"fftScaled",
          "checkDomain",
          "calculateTHD"},
          covers = {"get_ns",
            "fftScaled",
            "interpolate",
            "checkDomain",
            "checkRelativeDomain",
            "checkTHD",
            "findBaseFrequency",
            "calculateTHD"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "spectrum-functions.through-the-blocks/definition",
            referent = "closed-form",
            statement = "Seen through the three check blocks that call them: the scaled amplitudes, the limit curve and the distortion give the verdict and the margin of the exact line spectrum",
            tolerance = "2e-3 absolute on the margin, checked in every establishing test",
            domain = "as run: arguments = lines at 0, 2 and 6 Hz, resolution 1 Hz, 100 samples",
            evidence = "report sec 3.4; 20 tests in Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion, Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain, Testing.ChecksInFixedWindow_withFFT.WithinRelativeDomain")})},
      limitations = {"a direct call of fftScaled returns twice the amplitude of a line at half the sampling frequency"},
      explained = {__CMP_Explained(name = "amplitudeFrequencyCurveForIcon", reason = "draws the icon; no result uses it"),
        __CMP_Explained(name = "maxAmplitudeCurveForIcon", reason = "draws the icon; no result uses it"),
        __CMP_Explained(name = "baseAmplitudeForIcon", reason = "draws the icon; no result uses it"),
        __CMP_Explained(name = "saveFFTonFile", reason = "writes the spectrum to a file for plotting; no verdict uses it"),
        __CMP_Explained(name = "removeFFTresultFiles", reason = "removes the files of an earlier run; no verdict uses it")}));
end Internal;
