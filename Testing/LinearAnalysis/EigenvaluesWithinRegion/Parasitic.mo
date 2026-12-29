within Testing.LinearAnalysis.EigenvaluesWithinRegion;
model Parasitic "The pair is outside but faster than tauFast = 0.8 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.EigenvaluesWithinRegion dut(
    nx=3,
    A=[-1, 0, 0; 0, -0.5, 2; 0, -2, -0.5],
    polygon=[-2, -3; -0.7, -3; -0.7, 3; -2, 3],
    tauFast=0.8) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={0.3},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>The pair is outside but faster than tauFast = 0.8 s.</p>
<p>MC/DC role: pairs with <code>Outside</code> for the modes kept</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-eigenvalues-within-region.margin/definition",
      "linear-eigenvalues-within-region.verdict/definition",
      "mode-functions.predicates/definition"}));
end Parasitic;
