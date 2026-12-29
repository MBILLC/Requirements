within Testing.LinearAnalysis.ModesWithinRegion;
model Outside "The region ends at a real part of -1: the slow mode is outside"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.ModesWithinRegion dut(
    nModes=2,
    f={1, 3},
    zeta={0.1, 0.3},
    polygon=[-20, -30; -1, -30; -1, 30; -20, 30]) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={0.1*2*Modelica.Constants.pi - 1},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>The region ends at a real part of -1: the slow mode is outside.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>m &gt;= 0</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-modes-within-region.margin/definition",
      "linear-modes-within-region.verdict/definition",
      "mode-functions.predicates/definition"}));
end Outside;
