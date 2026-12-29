within Testing.LinearAnalysis.ModeTableCheck;
model MassFilter "The mode of 3 Hz carries too little mass to be checked"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.ModeTableCheck dut(
    nModes=2,
    f={1, 3},
    zeta={0.1, 0.3},
    metric=Requirements.Types.EigenMetric.FrequencyMax,
    bound=2,
    meff={0.6, 0.05},
    meffMin=0.1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={1},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>The mode of 3 Hz carries too little mass to be checked.</p>
<p>MC/DC role: pairs with <code>FrequencyMax</code> for <code>meff &gt;= meffMin</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-mode-table-check.frequency-max/margin",
      "linear-mode-table-check.frequency-max/verdict",
      "mode-functions.predicates/definition"}));
end MassFilter;
