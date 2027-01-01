within Testing.ControlResponse.TrackingResponse;
model Staircase "Ten steps of 0.2 every 0.1 s with a detection window of 0.1 s"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.3, 2.3},
    y0={0, 0, 0, 2},
    slope={0, 0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9},
    y0={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(
    u={u_.y},
    r={r_.y},
    speedMin=0.5,
    samplePeriod=0.01,
    T_end=2,
    band=0.2,
    detectionWindow=0.1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal trackingErrorCheck(
    actual=dut.trackingError,
    y0={0.8},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of trackingError"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal timeLagCheck(
    actual=dut.timeLag,
    y0={0.4},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of timeLag"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal endOvershootCheck(
    actual=dut.endOvershoot,
    y0={0},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of endOvershoot"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal endSettlingTimeCheck(
    actual=dut.endSettlingTime,
    y0={0.3},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of endSettlingTime"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal tStartCheck(
    actual=dut.tStart,
    y0={1},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of tStart"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal tEndCheck(
    actual=dut.tEnd,
    y0={1.9},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of tEnd"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckInteger nMovementsCheck(
    actual=dut.nMovements,
    t={0, 1},
    expected={0, 1}) "Output nMovements"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckBoolean isMovingCheck(
    actual=dut.isMoving,
    t={0, 1, 2},
    expected={false, true, false}) "Output isMoving"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckBoolean endActiveCheck(
    actual=dut.endActive,
    t={0, 2, 3.9},
    expected={false, true, false}) "Output endActive"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Boolean passed = trackingErrorCheck.passed and timeLagCheck.passed and endOvershootCheck.passed and endSettlingTimeCheck.passed and tStartCheck.passed and tEndCheck.passed and nMovementsCheck.passed and isMovingCheck.passed and endActiveCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>Ten steps of 0.2 every 0.1 s with a detection window of 0.1 s.</p>
<p>MC/DC role: pairs with <code>StaircaseNoWindow</code>: one movement, from the first to the last step</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-active/definition",
      "control-tracking-response.end-overshoot/definition",
      "control-tracking-response.end-settling-time/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.t-end/definition",
      "control-tracking-response.t-start/definition",
      "control-tracking-response.time-lag/definition",
      "control-tracking-response.tracking-error/definition"}));
end Staircase;
