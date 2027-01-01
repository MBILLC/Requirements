within Testing.ControlResponse.TrackingResponse;
model Paths "All metrics at once: a path in space with its orientation, 0.5 s late, 0.3 and 0.4 beside it"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u1_(
    t={0, 1.5, 4.5},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0},
    y0={0.3},
    slope={0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal u3_(
    t={0},
    y0={0.4},
    slope={0}) "The response"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Testing.Utilities.RealSignal r2_(
    t={0},
    y0={0},
    slope={0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));
  Testing.Utilities.RealSignal r3_(
    t={0},
    y0={0},
    slope={0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-90},{-60,-70}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(
    n=3,
    u={u1_.y, u2_.y, u3_.y},
    r={r1_.y, r2_.y, r3_.y},
    speedMin=0.5,
    samplePeriod=0.01,
    T_end=2,
    band=0.2,
    computeOrientationError=true,
    T=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.3*time + 0.1) - skew({1, 2, 2}/3)*sin(0.3*time + 0.1),
    TRef=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.3*time) - skew({1, 2, 2}/3)*sin(0.3*time),
    lookBack=1,
    lookAhead=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal pathErrorCheck(
    actual=dut.pathError,
    y0={0.5},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of pathError"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal trackingErrorCheck(
    actual=dut.trackingError,
    y0={1.118033988749895},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of trackingError"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal timeLagCheck(
    actual=dut.timeLag,
    y0={0.5},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of timeLag"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal speedErrorCheck(
    actual=dut.speedError,
    y0={2},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of speedError"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal orientationErrorCheck(
    actual=dut.orientationError,
    y0={0.1},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of orientationError"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal endOvershootCheck(
    actual=dut.endOvershoot,
    y0={0},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of endOvershoot"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckReal endSettlingTimeCheck(
    actual=dut.endSettlingTime,
    y0={2},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of endSettlingTime"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckReal duringPathDistance(
    actual=dut.pathDistance,
    y0={0.5},
    tol=0.03,
    active=time > 1.3 and time < 6) "Running value of pathDistance"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckInteger nMovementsCheck(
    actual=dut.nMovements,
    t={0, 1},
    expected={0, 1}) "Output nMovements"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Testing.Utilities.CheckBoolean isMovingCheck(
    actual=dut.isMoving,
    t={0, 1, 4},
    expected={false, true, false}) "Output isMoving"
    annotation (Placement(transformation(extent={{40,-210},{60,-190}})));
  Testing.Utilities.CheckBoolean endActiveCheck(
    actual=dut.endActive,
    t={0, 4, 6},
    expected={false, true, false}) "Output endActive"
    annotation (Placement(transformation(extent={{40,-240},{60,-220}})));
  Boolean passed = pathErrorCheck.passed and trackingErrorCheck.passed and timeLagCheck.passed and speedErrorCheck.passed and orientationErrorCheck.passed and endOvershootCheck.passed and endSettlingTimeCheck.passed and duringPathDistance.passed and nMovementsCheck.passed and isMovingCheck.passed and endActiveCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>All metrics at once: a path in space with its orientation, 0.5 s late, 0.3 and 0.4 beside it.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>n = 3</code> and both options</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-active/definition",
      "control-tracking-response.end-overshoot/definition",
      "control-tracking-response.end-settling-time/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.orientation-error/definition",
      "control-tracking-response.path-distance/definition",
      "control-tracking-response.path-error/definition",
      "control-tracking-response.speed-error/definition",
      "control-tracking-response.time-lag/definition",
      "control-tracking-response.tracking-error/definition"}));
end Paths;
