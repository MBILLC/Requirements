within Requirements;
package SignalAnalysis
  "Library of signal analysis blocks to compute properties from Real signals"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}),
                   graphics={Line(
          points={{-90,-56},{-40,-28},{-32,64},{-6,64},{4,-54},{30,34},{42,-68},
              {62,-30},{86,62}},
          color={135,135,135},
          smooth=Smooth.Bezier)}),
    Documentation(info="<html>
<p>
This library provides blocks that compute properties of Real (and Boolean) signals, such as
derivatives, integrals, averages, durations and step-response metrics. They do not decide a requirement
themselves; their outputs are inputs to the check blocks of the library (for example of
<a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a> or
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>), or are used
to formulate the condition of a requirement directly.
</p>
<ul>
<li> Derivatives: <a href=\"modelica://Requirements.SignalAnalysis.ExactDerivative\">ExactDerivative</a> (analytic, with <code>der()</code>),
     <a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithFilter\">ApproximateDerivativeWithFilter</a> (low pass filter, then analytic derivative) and
     <a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithWindow\">ApproximateDerivativeWithWindow</a> (backwards finite difference).</li>
<li> <a href=\"modelica://Requirements.SignalAnalysis.TriggeredIntegrator\">TriggeredIntegrator</a>: integral of the input while a Boolean input is true, reset at its rising edge.</li>
<li> <a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">MovingAverage</a>: continuous moving average over a time window while a Boolean input is true.</li>
<li> <a href=\"modelica://Requirements.SignalAnalysis.TimeMonitoring\">TimeMonitoring</a>: duration since a Boolean input became true.</li>
<li> <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">CrossingMonitoring</a>: Boolean output that follows the crossings of a threshold during the simulation; it is not the state above or below the threshold.</li>
<li> <a href=\"modelica://Requirements.SignalAnalysis.StepResponse\">StepResponse</a>: sampled running metrics of a step response (overshoot, rise, delay and
     settling time, extrema, damping ratio), evaluated by
     <a href=\"modelica://Requirements.ChecksInFixedWindow.StepResponseCheck\">ChecksInFixedWindow.StepResponseCheck</a>.</li>
</ul>
<p>
Examples are in <a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis\">Examples.Elementary.SignalAnalysis</a>.
</p>
</html>"));
end SignalAnalysis;
