within Testing.LogicalBlocks.PropertyToBoolean;
model Base "All four values, both options false"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal u_(
    t={0, 1, 2, 3, 4, 5, 6, 7},
    c={P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Satisfied, P.Violated, P.Undefined, P.Undecided}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.PropertyToBoolean dut(
    u=u_.y,
    undecided=false,
    undefined=false) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 2, 3, 4, 5},
    expected={false, true, false, true, false}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>All four values, both options false.</p>
<p>MC/DC role: all four values</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-property-to-boolean.output/definition"}));
end Base;
