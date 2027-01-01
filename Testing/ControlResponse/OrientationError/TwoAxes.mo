within Testing.ControlResponse.OrientationError;
model TwoAxes "Turned about x by 90 degrees and about y by 90 degrees"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.OrientationError dut(
    T=[1, 0, 0; 0, 0, 1; 0, -1, 0],
    TRef=[0, 0, -1; 0, 1, 0; 1, 0, 0]) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal angleCheck(
    actual=dut.angle,
    y0={0},
    tol=1e-12,
    expected=2*Modelica.Constants.pi/3) "Closed form of angle"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = angleCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=2, Tolerance=1e-8),
    Documentation(info="<html>
<p>Turned about x by 90 degrees and about y by 90 degrees.</p>
<p>MC/DC role: pairs with <code>Base</code> for two different axes: one rotation by 120 degrees takes one to the other</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-orientation-error.angle/definition"}));
end TwoAxes;
