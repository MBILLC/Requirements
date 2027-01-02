within Testing.ControlResponse.TrackingResponse;
model PathsExtra "Beside the path by 0.3 after the movement only, with T_path = 1 s"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u1_(
    t={0, 1.5, 4.5},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0, 4.1, 4.11, 4.4, 4.41},
    y0={0, 0, 0.3, 0.3, 0},
    slope={0, 30, 0, -30, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal r2_(
    t={0},
    y0={0},
    slope={0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(
    n=2,
    u={u1_.y, u2_.y},
    r={r1_.y, r2_.y},
    speedMin=0.5,
    samplePeriod=0.01,
    T_end=2,
    band=0.2,
    T_path=1,
    lookBack=1,
    lookAhead=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal pathErrorCheck(
    actual=dut.pathError,
    y0={0.3},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of pathError"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal trackingErrorCheck(
    actual=dut.trackingError,
    y0={1},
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
  Testing.Utilities.CheckReal tStartCheck(
    actual=dut.tStart,
    y0={1},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of tStart"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal tEndCheck(
    actual=dut.tEnd,
    y0={4},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of tEnd"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckReal duringPathError(
    actual=dut.pathError,
    y0={0},
    tol=0.03,
    active=time > 1.3 and time < 4.2) "Running value of pathError"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckInteger nMovementsCheck(
    actual=dut.nMovements,
    t={0, 1},
    expected={0, 1}) "Output nMovements"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckBoolean isMovingCheck(
    actual=dut.isMoving,
    t={0, 1, 4},
    expected={false, true, false}) "Output isMoving"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Testing.Utilities.CheckBoolean endActiveCheck(
    actual=dut.endActive,
    t={0, 4, 6},
    expected={false, true, false}) "Output endActive"
    annotation (Placement(transformation(extent={{40,-210},{60,-190}})));
  Boolean passed = pathErrorCheck.passed and trackingErrorCheck.passed and timeLagCheck.passed and speedErrorCheck.passed and tStartCheck.passed and tEndCheck.passed and duringPathError.passed and nMovementsCheck.passed and isMovingCheck.passed and endActiveCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>Beside the path by 0.3 after the movement only, with T_path = 1 s.</p>
<p>MC/DC role: pairs with <code>Paths</code>: only the path error sees it, the other metrics and both windows stay</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-active/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.path-error/definition",
      "control-tracking-response.speed-error/definition",
      "control-tracking-response.t-end/definition",
      "control-tracking-response.t-start/definition",
      "control-tracking-response.time-lag/definition",
      "control-tracking-response.tracking-error/definition"}));
end PathsExtra;
