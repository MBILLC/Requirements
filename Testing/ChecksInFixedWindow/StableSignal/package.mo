within Testing.ChecksInFixedWindow;
package StableSignal "Tests of Requirements.ChecksInFixedWindow.StableSignal"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">Requirements.ChecksInFixedWindow.StableSignal</a>. Referent: the total variation of a piecewise linear u over the last window, divided by the window. The block approximates du/dt with a filter of time constant Td = 1 ms; its error is at most 2*Td/window = 0.001 for slopes up to 1, the stated tolerance is 0.002.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>unstable</td><td>pre(unstable)</td><td><code>Hysteresis</code>, t = 5</td><td><code>Base</code>, t = 3.2</td></tr>
<tr><td>unstable</td><td>rateAverage &gt; upperLimit</td><td><code>Base</code>, t = 4</td><td><code>Base</code>, t = 3.2; at the limit itself: <code>AtLimit</code></td></tr>
<tr><td>unstable</td><td>rateAverage &gt; upperLimit - h</td><td><code>Hysteresis</code>, t = 5</td><td><code>Hysteresis</code>, t = 5.5</td></tr>
<tr><td>y</td><td>active</td><td><code>Base</code>, t = 2</td><td><code>Delay</code>, t = 2</td></tr>
<tr><td>y</td><td>windowFilled</td><td><code>Base</code>, t = 14.5</td><td><code>ShortPhase</code>, t = 13.4</td></tr>
<tr><td>y</td><td>check</td><td><code>Base</code>, t = 3.2</td><td><code>Base</code>, t = 4</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end StableSignal;
