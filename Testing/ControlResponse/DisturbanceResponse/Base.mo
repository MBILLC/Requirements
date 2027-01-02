within Testing.ControlResponse.DisturbanceResponse;
model Base "Every metric of a response that dips, returns past its reference and settles"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.4, 2.2, 2.5, 3.1, 3.2},
    y0={1, 1, 0.2, 1, 1.3, 1, 0.98},
    slope={0, -2, 1, 1, -0.5, -0.2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal d_(
    t={0, 1},
    y0={0, 2},
    slope={0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse dut(
    u=u_.y,
    yRef=1,
    d=d_.y,
    T_window=4,
    band=0.1,
    threshold=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal peakDeviationCheck(
    actual=dut.peakDeviation,
    y0={0.8},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of peakDeviation"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal recoveryTimeCheck(
    actual=dut.recoveryTime,
    y0={1.9},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of recoveryTime"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal residualDeviationCheck(
    actual=dut.residualDeviation,
    y0={0.02},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of residualDeviation"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal returnOvershootCheck(
    actual=dut.returnOvershoot,
    y0={0.3},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of returnOvershoot"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal peakPerUnitCheck(
    actual=dut.peakPerUnit,
    y0={0.4},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of peakPerUnit"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal stepSizeCheck(
    actual=dut.stepSize,
    y0={2},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of stepSize"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckReal deviationCheck(
    actual=dut.deviation,
    y0={-0.02},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of deviation"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckReal tEventCheck(
    actual=dut.tEvent,
    y0={1},
    tol=0.025,
    active=time > 5 + 0.02) "Closed form of tEvent"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckReal duringPeakDeviation(
    actual=dut.peakDeviation,
    y0={0.8},
    tol=0.025,
    active=time > 1.42 and time < 5) "Running value of peakDeviation"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Testing.Utilities.CheckReal duringRecoveryTime(
    actual=dut.recoveryTime,
    y0={1.05},
    tol=0.025,
    active=time > 2.0 and time < 2.1) "Running value of recoveryTime"
    annotation (Placement(transformation(extent={{40,-210},{60,-190}})));
  Testing.Utilities.CheckReal duringResidualDeviation(
    actual=dut.residualDeviation,
    y0={0.225},
    tol=0.025,
    active=time > 2.62 and time < 2.68) "Running value of residualDeviation"
    annotation (Placement(transformation(extent={{40,-240},{60,-220}})));
  Testing.Utilities.CheckReal duringReturnOvershoot(
    actual=dut.returnOvershoot,
    y0={0.25},
    tol=0.025,
    active=time > 2.42 and time < 2.48) "Running value of returnOvershoot"
    annotation (Placement(transformation(extent={{40,-270},{60,-250}})));
  Testing.Utilities.CheckInteger nEventsCheck(
    actual=dut.nEvents,
    t={0, 1},
    expected={0, 1}) "Output nEvents"
    annotation (Placement(transformation(extent={{40,-300},{60,-280}})));
  Testing.Utilities.CheckBoolean activeCheck(
    actual=dut.active,
    t={0, 1, 5},
    expected={false, true, false}) "Output active"
    annotation (Placement(transformation(extent={{40,-330},{60,-310}})));
  Testing.Utilities.CheckBoolean outsideAtStartCheck(
    actual=dut.outsideAtStart,
    t={0},
    expected={false}) "Output outsideAtStart"
    annotation (Placement(transformation(extent={{40,-360},{60,-340}})));
  Testing.Utilities.CheckBoolean cutShortCheck(
    actual=dut.cutShort,
    t={0},
    expected={false}) "Output cutShort"
    annotation (Placement(transformation(extent={{40,-390},{60,-370}})));
  Boolean passed = peakDeviationCheck.passed and recoveryTimeCheck.passed and residualDeviationCheck.passed and returnOvershootCheck.passed and peakPerUnitCheck.passed and stepSizeCheck.passed and deviationCheck.passed and tEventCheck.passed and duringPeakDeviation.passed and duringRecoveryTime.passed and duringResidualDeviation.passed and duringReturnOvershoot.passed and nEventsCheck.passed and activeCheck.passed and outsideAtStartCheck.passed and cutShortCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>Every metric of a response that dips, returns past its reference and settles.</p>
<p>MC/DC role: all metrics in one window; each also at one instant while the window is open</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response.active/definition",
      "control-disturbance-response.cut-short/definition",
      "control-disturbance-response.deviation/definition",
      "control-disturbance-response.n-events/definition",
      "control-disturbance-response.outside-at-start/definition",
      "control-disturbance-response.peak-deviation/definition",
      "control-disturbance-response.peak-per-unit/definition",
      "control-disturbance-response.recovery-time/definition",
      "control-disturbance-response.residual-deviation/definition",
      "control-disturbance-response.return-overshoot/definition",
      "control-disturbance-response.step-size/definition",
      "control-disturbance-response.t-event/definition"}));
end Base;
