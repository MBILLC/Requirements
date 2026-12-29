within Testing.LinearAnalysis.EigenvalueCheck;
model BandHigh "Only the mode below 0.2 Hz is checked"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.EigenvalueCheck dut(
    nx=3,
    A=[-1, 0, 0; 0, -0.5, 2; 0, -2, -0.5],
    metric=Requirements.Types.EigenMetric.FrequencyMax,
    bound=0.3,
    fBandHi=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={0.3 - 1/(2*Modelica.Constants.pi)},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Only the mode below 0.2 Hz is checked.</p>
<p>MC/DC role: pairs with <code>FrequencyMaxExceeded</code> for <code>f &lt; fBandHi</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-eigenvalue-check.frequency-max/margin",
      "linear-eigenvalue-check.frequency-max/verdict",
      "mode-functions.predicates/definition"}));
end BandHigh;
