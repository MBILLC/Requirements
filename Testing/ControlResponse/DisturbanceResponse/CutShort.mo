within Testing.ControlResponse.DisturbanceResponse;
model CutShort "The next disturbance at 2 s starts a new window: every metric starts again"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.4, 2.2, 2.5, 3.1, 3.2},
    y0={1, 1, 0.2, 1, 1.3, 1, 0.98},
    slope={0, -2, 1, 1, -0.5, -0.2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal d_(
    t={0, 1, 2},
    y0={0, 2, 1},
    slope={0, 0, 0}) "The disturbance"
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
    y0={0.3},
    tol=0.025,
    active=time > 6.02) "Closed form of peakDeviation"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal recoveryTimeCheck(
    actual=dut.recoveryTime,
    y0={0.9},
    tol=0.025,
    active=time > 6.02) "Closed form of recoveryTime"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal residualDeviationCheck(
    actual=dut.residualDeviation,
    y0={0.02},
    tol=0.025,
    active=time > 6.02) "Closed form of residualDeviation"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal returnOvershootCheck(
    actual=dut.returnOvershoot,
    y0={0.3},
    tol=0.025,
    active=time > 6.02) "Closed form of returnOvershoot"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal stepSizeCheck(
    actual=dut.stepSize,
    y0={-1},
    tol=0.025,
    active=time > 6.02) "Closed form of stepSize"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal peakPerUnitCheck(
    actual=dut.peakPerUnit,
    y0={0.3},
    tol=0.025,
    active=time > 6.02) "Closed form of peakPerUnit"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckReal tEventCheck(
    actual=dut.tEvent,
    y0={2},
    tol=0.025,
    active=time > 6.02) "Closed form of tEvent"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckInteger nEventsCheck(
    actual=dut.nEvents,
    t={0, 1, 2},
    expected={0, 1, 2}) "Output nEvents"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckBoolean activeCheck(
    actual=dut.active,
    t={0, 1, 6},
    expected={false, true, false}) "Output active"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Testing.Utilities.CheckBoolean cutShortCheck(
    actual=dut.cutShort,
    t={0, 2, 6},
    expected={false, true, false}) "Output cutShort: how the last window closed"
    annotation (Placement(transformation(extent={{40,-210},{60,-190}})));
  Testing.Utilities.CheckBoolean outsideAtStartCheck(
    actual=dut.outsideAtStart,
    t={0, 2},
    expected={false, true}) "Output outsideAtStart"
    annotation (Placement(transformation(extent={{40,-240},{60,-220}})));
  Boolean passed = peakDeviationCheck.passed and recoveryTimeCheck.passed and residualDeviationCheck.passed and returnOvershootCheck.passed and stepSizeCheck.passed and peakPerUnitCheck.passed and tEventCheck.passed and nEventsCheck.passed and activeCheck.passed and cutShortCheck.passed and outsideAtStartCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The next disturbance at 2 s starts a new window: every metric starts again.</p>
<p>MC/DC role: pairs with <code>Base</code> for the end of the window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response.active/definition",
      "control-disturbance-response.cut-short/definition",
      "control-disturbance-response.n-events/definition",
      "control-disturbance-response.outside-at-start/definition",
      "control-disturbance-response.peak-deviation/definition",
      "control-disturbance-response.peak-per-unit/definition",
      "control-disturbance-response.recovery-time/definition",
      "control-disturbance-response.residual-deviation/definition",
      "control-disturbance-response.return-overshoot/definition",
      "control-disturbance-response.step-size/definition",
      "control-disturbance-response.t-event/definition"}));
end CutShort;
