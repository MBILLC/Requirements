within Testing.ControlResponse.OrientationError;
model SmallAngle "Angles of 1e-7 rad"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.OrientationError dut(
    T=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.7*time + 1e-7) - skew({1, 2, 2}/3)*sin(0.7*time + 1e-7),
    TRef=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.7*time) - skew({1, 2, 2}/3)*sin(0.7*time)) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal angleCheck(
    actual=dut.angle,
    y0={0},
    tol=1e-14,
    expected=1e-7) "Closed form of angle"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = angleCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=2, Tolerance=1e-8),
    Documentation(info="<html>
<p>Angles of 1e-7 rad.</p>
<p>MC/DC role: pairs with <code>Base</code> for the accuracy: the arc cosine of the trace would give 0 or 1.5e-8 steps</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-orientation-error.angle/definition"}));
end SmallAngle;
