within Testing.SignalAnalysis.ApproximateDerivativeWithFilter;
model Base "A ramp through the second-order filter"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1},
    y0={0, 0},
    slope={0, 3}) "A ramp of slope 3 from 1 s on"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.SignalAnalysis.ApproximateDerivativeWithFilter dut(
    u=u_.y,
    f_cut=0.5,
    order=2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal yCheck(
    actual=dut.y,
    expected=if time < 1 then 0 else 3*(1 - (1 + (2*Modelica.Constants.pi*0.5/sqrt(10^(0.3/2) - 1))*(time - 1))*exp(-(2*Modelica.Constants.pi*0.5/sqrt(10^(0.3/2) - 1))*(time - 1))),
    tol=1e-5) "The output against the closed form"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>A ramp through the second-order filter.</p>
<p>MC/DC role: transient and steady part</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-approximate-derivative-with-filter.output/definition"}));
end Base;
