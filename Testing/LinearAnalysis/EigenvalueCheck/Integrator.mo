within Testing.LinearAnalysis.EigenvalueCheck;
model Integrator "With tauSlow = 1.5 s the pair counts as undamped"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.EigenvalueCheck dut(
    nx=3,
    A=[-1, 0, 0; 0, -0.5, 2; 0, -2, -0.5],
    metric=Requirements.Types.EigenMetric.Damping,
    bound=0.2,
    tauSlow=1.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={-0.2},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>With tauSlow = 1.5 s the pair counts as undamped.</p>
<p>MC/DC role: pairs with <code>Damping</code> for the integrator rule: its real part is 0</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-eigenvalue-check.damping/margin",
      "linear-eigenvalue-check.damping/verdict",
      "mode-functions.predicates/definition"}));
end Integrator;
