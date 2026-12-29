within Testing.LinearAnalysis.EigenvalueCheck;
model NonDecaying "An eigenvalue of +0.3 has no time constant"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.EigenvalueCheck dut(
    nx=3,
    A=[0.3, 0, 0; 0, -0.5, 2; 0, -2, -0.5],
    metric=Requirements.Types.EigenMetric.TimeConstant,
    bound=3) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean infinite = dut.margin < -1e50 "= true, if there is no finite margin";
  Boolean passed = yCheck.passed and infinite "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>An eigenvalue of +0.3 has no time constant.</p>
<p>MC/DC role: pairs with <code>TimeConstant</code> for <code>re &lt; 0</code>: Violated without a finite margin</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-eigenvalue-check.time-constant/verdict",
      "mode-functions.predicates/definition"}));
end NonDecaying;
