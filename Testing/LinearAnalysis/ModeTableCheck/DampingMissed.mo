within Testing.LinearAnalysis.ModeTableCheck;
model DampingMissed "Not every damping ratio reaches 0.2"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.ModeTableCheck dut(
    nModes=2,
    f={1, 3},
    zeta={0.1, 0.3},
    metric=Requirements.Types.EigenMetric.Damping,
    bound=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={-0.1},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Not every damping ratio reaches 0.2.</p>
<p>MC/DC role: pairs with <code>Base</code> for the bound</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-mode-table-check.damping/margin",
      "linear-mode-table-check.damping/verdict",
      "mode-functions.predicates/definition"}));
end DampingMissed;
