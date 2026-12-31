within Requirements;
package ChecksInFixedWindow_withFFT
  "Library of check blocks that inspect properties in a fixed time window using FFT (Fast Fourier Transform)"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Documentation(info="<html>
<p>
This library provides blocks that check properties based on 
<b>FFT</b> (Fast Fourier Transform) computations in <b>fixed time windows</b>.
An FFT determines the frequency content and amplitudes of a sampled, periodic signal,
and the blocks in this package check whether these frequencies and amplitudes fulfill
certain conditions.
The approach is to trigger the sampling of the periodic signal by a rising
edge of Boolean input variable <b>condition</b>, storing the
values in an internal buffer and computing the FFT once \"sufficient\"
values are available.
</p>

<p>
Other blocks performing checks in a <b>fixed time</b> window are provided in sublibrary
<a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>.<br>
Blocks performing checks in a <b>sliding time</b> window are provided in sublibrary
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>.
</p>

<p>
All blocks of this library have the following interfaces:
</p>

<ul>
<li> Real input <b>u</b>: The time signal on which the FFT computation is performed.
     This signal should be (at least approximately) periodic, after a rising
     edge of input <b>condition</b>.</li>

<li> Boolean input <b>condition</b>: Whenever condition has a <b>rising edge</b>
     an FFT computation is triggered. This means that the input signal u is
     sampled and the sampled values are stored in an internal buffer. Once 
     \"enough\" sample values are available, the FFT computation is performed.<br>
     If the simulation ends before enough samples values are stored,
     then the remaining buffer of the FFT computation is filled with
     zeros (\"zero-padding\"), an FFT computation is performed and a warning message
     is printed. A tool without <code>terminal()</code> (Modelon Impact) does this at
     <code>evaluationTime</code> of the inner
     <a href=\"modelica://Requirements.Verify.PrintViolations\">printViolations</a>, if its <code>useEvaluationTime = true</code>.
     Output y then shows the result, but a <a href=\"modelica://Requirements.Verify.Requirement\">Requirement</a> takes its
     verdict from the values before that instant (the same holds for <code>terminal()</code>).
     A model with an FFT block needs a printViolations component; without one the tool adds a default one, which
     writes its log files.
     If condition has a rising edge before the buffer of the previous FFT computation
     was filled, the buffer of the previous FFT computation is reset and no
     FFT computation takes place. Instead, u is newly sampled and stored in the internal
     buffer.<br>
     Whenever an FFT has been computed, the \"check\" of the respective block is evaluated.
     Note, condition is typically the output of a time locator from library
     <a href=\"modelica://Requirements.TimeLocators\">TimeLocators</a>.</li>
    
<li> <a href=\"modelica://Requirements.Types.Property\">Property</a> output <b>y</b>:
     If the check is successful, y = Property.Satisfied. If the check fails,
     y = Property.Violated. Before the first rising edge of input condition,
     y = Property.Undefined (the check is not applicable yet); from that edge until the first
     FFT has been computed, and when the FFT covered too few periods, y = Property.Undecided.</li>
     
<li> Real output <b>scaledDistance</b>: The (scaled) \"distance\" between the FFT
     and its allowed domain.<br>
     If y = Property.Undecided or Property.Undefined, scaledDistance = 1.<br>
     If y = Property.Satisfied, scaledDistance &ge; 0.<br>
     If y = Property.Violated, scaledDistance &lt; 0.<br>
     This signal can be used for example to formulate a constraint in 
     an optimization setup.</li>
          
<li> Boolean output <b>FFT_computation</b>: = true as long as input u is sampled
     and stored in an internal buffer. At the time instant where FFT_computation
     has a falling edge (changes from true to false), the FFT computation and 
     afterwards the check is performed. Property output y gets a new value and keeps
     it until a new FFT computation is performed. This output can for example be used
     to stop the simulation once the FFT computation is finished.
     It also gives an indication how long the sampling of the input u is performed,
     until enough values are available to compute the FFT in the required precision.
     </li>
</ul>

<p>
All blocks of this library have the following features:
</p>

<ul>
<li> The <b>maximum frequency</b> of interest <b>f_max</b> is either defined by
     a parameter, or is computed from other data. Internally, the FFT is computed
     with a frequency &ge; 10*f_max (more details see below).</li>
     
<li> The <b>frequency resolution f_resolution</b> is a parameter that defines
     the resolution of the frequency axis. In particular all frequency points are
     an integer multiple of f_resolution. For example if f_resolution = 0.1, then
     the frequency axis of the FFT is {0, 0.1, 0.2, 0.3, ...}. It is highly recommended
     that f_resolution is selected in such a way that the frequencies of interest
     (such as a base frequency of 50 Hz) can be expressed as an integer multiple of
     f_resolution. </li>

<li> The number of sample points of the FFT is not an input, but is computed as the smallest
     Integer number that fulfills the following conditions:
     <ul>
     <li> Maximum FFT frequency &ge; 10*f_max.</li>
     <li> Frequency axis resolution is f_resolution.</li>
     <li> The number of sample points can be expressed as 2^a*3^b*4^c*5^d
          (and a,b,c,d are appropriate Integers).</li>
     <li> The number of sample points is even.</li>
     </ul></li>
     Note, in the original publication about the efficient computation of FFT (Cooley and Tukey, 1965),
     the number of sample points must be 2^a. However, all newer FFT algorithms do not have
     this strong restriction and especially not the open source software
     <a href=\"http://sourceforge.net/projects/kissfft/\">KissFFT</a> from Mark Borgerding
    used in this package.</li>
</ul>

<p>
Before starting a simulation, the needed simulation time for the FFT is typically not known.
You can handle this in the following way:
</p>

<ul>
<li> If you just would like to determine an FFT of a signal, set the simulation time to a large value
     (say 100000 s) and terminate the simulation when output signal <b>FFT_computed</b>
     has a falling edge. You can use the block
     <a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">FallingEdgeTerminate</a>
     for this purpose.</li>

<li> Just use any simulation end time and inspect the result. If your simulation time is too short, 
     a warning message is printed (in the warning message the minimum needed simulation time is
     displayed). If your simulation time is too long, inspect signal <b>FFT_computed</b>
     (a falling edge indicates when the FFT was computed).</li>

<li> Use function <a href=\"modelica://Modelica.Math.FastFourierTransform.realFFTinfo\">realFFTinfo</a>
     to determine the minimum simulation time and other characteristics of the desired FFT computation
     beforehand. For example calling this function as:
     <pre>  realFFTinfo(f_max = 170, f_resolution = 0.3)</pre>
     results in the following output:
<pre>   ... Calculate FFT properties   
   Desired:
      f_max         = 170 Hz
      f_resolution  = 0.3 Hz
      f_max_factor  = 5
   Calculated:
      Number of sample points    = 5760 (= 2^7*3^2*5^1)
      Sampling frequency         = 1728 Hz (= 0.3*5760)
      Sampling period            = 0.000578704 s (= 1/1728)
      Maximum FFT frequency      = 864 Hz (= 0.3*5760/2; f={0,0.3,0.6,...,864} Hz)
      Number of frequency points = 2881 (= 5760/2+1)
      Simulation time            = 3.33275 s
</pre>
</li>
</ul>

<p>
In the icon of the blocks the last computed FFT is shown, see example in the next figure:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/IconAnimation.png\">
</blockquote></p>

<p>
The Boolean parameter <b>storeFFTonFile</b> defines whether the result of every
FFT computation is also stored on file (storeFFTonFile = true) or not.
By default, every FFT computation is stored on a separate file in MATLAB 4 binary
format. For example, if the FFT computation is performed in a model with the instance
name \"MyModel.Requirements.Rectifier.R2\", then in the current directoy the following
files will be stored (during initialization, all files FFT.* in directory MyModel are deleted
in order to remove potentially old results. If directory MyModel does not exist, it is created):
</p>

<pre>   MyModel
     FFT.Requirements.Rectifier.R2.1.mat   // first FFT
     FFT.Requirements.Rectifier.R2.2.mat   // second FFT
       ...
</pre>

<p>
All files consist of a matrix FFT[f,A] where the first column are the frequency values in [Hz]
and the second column are the amplitudes at the corresponding frequency.
The FFTs can be plotted with functions 
<a href=\"modelica://Modelica_LinearSystems2.Utilities.Plot.plot_FFT_fromFile\">plot_FFT_fromFile</a>,
<a href=\"modelica://Modelica_LinearSystems2.Utilities.Plot.plot_FFTs_of_model\">plot_FFTs_of_model</a>,
<a href=\"modelica://Modelica_LinearSystems2.Utilities.Plot.plot_FFTs_from_directory\">plot_FFTs_from_directory</a>.
For example, all FFTs of the last simulation run can be plotted by calling
function <a href=\"modelica://Modelica_LinearSystems2.Utilities.Plot.plot_FFTs_of_model\">plot_FFTs_of_model</a>.
The FFT plot of signal 
</p>
<pre>     y = 5 + 3*sin(2*pi*2) + 1.5*sin(2*pi*3)
</pre>
<p>
is shown in the next figure:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_FFT.png\">
</blockquote></p>

<p>
As can be seen, the mean value = 5 of y is present at f = 0 Hz. The amplitudes and frequencies of the two sin-functions are precisely reported in the plot.
This FFT was computed with f_resolution = 0.2 Hz.
</p>

<p>
Version 4.1.0 of the Modelica Standard Library returns FFT amplitudes that are too low by the factor (ns/2)/(ns/2+1),
with ns the number of sample points (2 % at ns = 100). Since version 0.24.0 the blocks correct this.
</p>

<h4>References</h4>

<dl>
<dt>Mark Borgerding (2010):</dt>
<dd> <b>KissFFT, version 1.3.0</b>.
     <a href=\"http://sourceforge.net/projects/kissfft/\">http://sourceforge.net/projects/kissfft/</a>.
     <br>&nbsp;
     </dd>
     
<dt>James W. Cooley, John W. Tukey (1965):</dt>
<dd> <b>An algorithm for the machine calculation of complex Fourier series</b>.
     Math. Comput. 19: 297–301. doi:10.2307/2003354.
     <br>&nbsp;
     </dd>

<dt>Martin R. Kuhn (2011):</dt>
<dd> <b>Advanced generator design using pareto-optimization</b>.
     2011 IEEE Ninth International Conference on
     Power Electronics and Drive Systems (PEDS),
     pp. 1061 –1067, Dec. DOI: 10.1109/PEDS.2011.6147391.
     <br>&nbsp;
     </dd>

<dt>Martin R. Kuhn, Martin Otter, Tim Giese (2015):</dt>
<dd> <b>Model Based Specifications in Aircraft Systems Design</b>.
     Modelica 2015 Conference, Versailles, France,
     pp. 491-500, Sept.23-25, 2015.
     Download from:
     <a href=\"http://www.ep.liu.se/ecp/118/053/ecp15118491.pdf\">http://www.ep.liu.se/ecp/118/053/ecp15118491.pdf</a>
     </dd>
</dl>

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
</html>"), Icon(graphics={
        Line(points={{-40,-26},{-40,-80}},color={175,175,175}),
        Line(points={{-2,42},{-2,-80}},   color={175,175,175}),
        Line(points={{38,0},{38,-80}},  color={175,175,175}),
        Line(
          points={{-90,-80},{-66,-80},{-66,66},{62,66},{62,-80},{88,-80}},
          color={0,0,0},
          smooth=Smooth.None)}));
end ChecksInFixedWindow_withFFT;
