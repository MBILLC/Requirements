within Testing.LinearAnalysis.EigenvaluesWithinRegion;
model ConjugateOutside "The region has no part below the real axis: the conjugate is 2 outside"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.EigenvaluesWithinRegion dut(
    nx=3,
    A=[-1, 0, 0; 0, -0.5, 2; 0, -2, -0.5],
    polygon=[-2, 0; 0, 0; 0, 3; -2, 3]) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={-2},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>The region has no part below the real axis: the conjugate is 2 outside.</p>
<p>MC/DC role: pairs with <code>Base</code> for the least of the mode and its conjugate</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-eigenvalues-within-region.margin/definition",
      "linear-eigenvalues-within-region.verdict/definition",
      "mode-functions.predicates/definition"}));
end ConjugateOutside;
