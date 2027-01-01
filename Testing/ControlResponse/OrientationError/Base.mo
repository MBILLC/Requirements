within Testing.ControlResponse.OrientationError;
model Base "The angle grows from 0 to pi"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.OrientationError dut(
    T=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.7*time + Modelica.Constants.pi*time/2) - skew({1, 2, 2}/3)*sin(0.7*time + Modelica.Constants.pi*time/2),
    TRef=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.7*time) - skew({1, 2, 2}/3)*sin(0.7*time)) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal angleCheck(
    actual=dut.angle,
    y0={0},
    tol=1e-7,
    expected=Modelica.Constants.pi*time/2) "Closed form of angle"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = angleCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=2, Tolerance=1e-8),
    Documentation(info="<html>
<p>The angle grows from 0 to pi.</p>
<p>MC/DC role: every angle, against a reference that turns as well</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-orientation-error.angle/definition"}));
end Base;
