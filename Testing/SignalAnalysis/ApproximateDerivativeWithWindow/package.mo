within Testing.SignalAnalysis;
package ApproximateDerivativeWithWindow "Tests of Requirements.SignalAnalysis.ApproximateDerivativeWithWindow"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithWindow\">Requirements.SignalAnalysis.ApproximateDerivativeWithWindow</a>. Referent: <code>(u(t) - u(t - dt))/dt</code> of a piecewise linear u. The block <code>anyState</code> gives the tests a continuous state. Without one, Modelon Impact (seen on 2026-12-29) returns the value of <code>delay()</code> late, by up to one output interval, and the tests fail; Dymola and OpenModelica are exact either way. A plant model has states and does not need this.</p>

<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ApproximateDerivativeWithWindow;
