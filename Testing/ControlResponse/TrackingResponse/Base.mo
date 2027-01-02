within Testing.ControlResponse.TrackingResponse;
model Base "Every metric of a ramp that is followed late and passed at its end"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 4.7, 5.2, 5.3, 7.2, 10.2},
    y0={0, 0, 1, 6.4, 5.9, 6, 6, 0},
    slope={0, 1, 2, -1, 1, 0, -2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(
    u={u_.y},
    r={r_.y},
    speedMin=0.5,
    samplePeriod=0.01,
    T_end=2,
    band=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal trackingErrorCheck(
    actual=dut.trackingError,
    y0={1},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of trackingError"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal rmsTrackingErrorCheck(
    actual=dut.rmsTrackingError,
    y0={0.8819171036881969},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of rmsTrackingError"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal timeLagCheck(
    actual=dut.timeLag,
    y0={0.5},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of timeLag"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal endOvershootCheck(
    actual=dut.endOvershoot,
    y0={0.4},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of endOvershoot"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal endSettlingTimeCheck(
    actual=dut.endSettlingTime,
    y0={0.9},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of endSettlingTime"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal tStartCheck(
    actual=dut.tStart,
    y0={1},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of tStart"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckReal tEndCheck(
    actual=dut.tEnd,
    y0={4},
    tol=0.03,
    active=time > 6 + 0.03) "Closed form of tEnd"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckReal duringTrackingError(
    actual=dut.trackingError,
    y0={0.55},
    tol=0.03,
    active=time > 1.52 and time < 1.58) "Running value of trackingError"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckReal duringError(
    actual=dut.error,
    y0={0.1},
    tol=0.03,
    active=time > 4.42 and time < 4.48) "Running value of error"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Testing.Utilities.CheckReal duringLag(
    actual=dut.lag,
    y0={0.5},
    tol=0.03,
    active=time > 2.1 and time < 3.9) "Running value of lag"
    annotation (Placement(transformation(extent={{40,-210},{60,-190}})));
  Testing.Utilities.CheckReal duringEndOvershoot(
    actual=dut.endOvershoot,
    y0={0.3},
    tol=0.03,
    active=time > 4.62 and time < 4.68) "Running value of endOvershoot"
    annotation (Placement(transformation(extent={{40,-240},{60,-220}})));
  Testing.Utilities.CheckReal duringEndSettlingTime(
    actual=dut.endSettlingTime,
    y0={0.4},
    tol=0.03,
    active=time > 4.5 and time < 4.6) "Running value of endSettlingTime"
    annotation (Placement(transformation(extent={{40,-270},{60,-250}})));
  Testing.Utilities.CheckInteger nMovementsCheck(
    actual=dut.nMovements,
    t={0, 1},
    expected={0, 1}) "Output nMovements"
    annotation (Placement(transformation(extent={{40,-300},{60,-280}})));
  Testing.Utilities.CheckBoolean isMovingCheck(
    actual=dut.isMoving,
    t={0, 1, 4},
    expected={false, true, false}) "Output isMoving"
    annotation (Placement(transformation(extent={{40,-330},{60,-310}})));
  Testing.Utilities.CheckBoolean endActiveCheck(
    actual=dut.endActive,
    t={0, 4, 6},
    expected={false, true, false}) "Output endActive"
    annotation (Placement(transformation(extent={{40,-360},{60,-340}})));
  Boolean passed = trackingErrorCheck.passed and rmsTrackingErrorCheck.passed and timeLagCheck.passed and endOvershootCheck.passed and endSettlingTimeCheck.passed and tStartCheck.passed and tEndCheck.passed and duringTrackingError.passed and duringError.passed and duringLag.passed and duringEndOvershoot.passed and duringEndSettlingTime.passed and nMovementsCheck.passed and isMovingCheck.passed and endActiveCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>Every metric of a ramp that is followed late and passed at its end.</p>
<p>MC/DC role: all metrics for one movement; each also at one instant before its final value</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-active/definition",
      "control-tracking-response.end-overshoot/definition",
      "control-tracking-response.end-settling-time/definition",
      "control-tracking-response.error/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.lag/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.rms-tracking-error/definition",
      "control-tracking-response.t-end/definition",
      "control-tracking-response.t-start/definition",
      "control-tracking-response.time-lag/definition",
      "control-tracking-response.tracking-error/definition"}));
end Base;
