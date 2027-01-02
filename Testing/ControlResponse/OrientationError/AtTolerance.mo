within Testing.ControlResponse.OrientationError;
model AtTolerance "The rows of T deviate from a right angle by exactly the 1e-4 that are allowed"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.OrientationError dut(
    T=[1, if time < 1 then 0 else 1e-4, 0; 0, 1, 0; 0, 0, 1],
    TRef=[1, 0, 0; 0, 1, 0; 0, 0, 1]) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal angleCheck(
    actual=dut.angle,
    y0={0},
    tol=1e-12,
    expected=if time < 1 then 0 else 2*asin(1e-4/(2*sqrt(2)))) "Closed form of angle"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = angleCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=2, Tolerance=1e-8),
    Documentation(info="<html>
<p>The rows of T deviate from a right angle by exactly the 1e-4 that are allowed.</p>
<p>MC/DC role: pairs with the refusal case <code>OrientationError_NotARotation</code> for the limit itself: the matrix is accepted</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-orientation-error.angle/definition"}));
end AtTolerance;
