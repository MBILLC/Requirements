within Testing.ControlResponse.TrackingResponse;
model CutShort "The next movement starts 1 s after the first has ended"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 4.7, 4.9, 5, 8},
    y0={0, 0, 1, 6.4, 6.2, 6, 12},
    slope={0, 1, 2, -1, -2, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 4, 5, 8},
    y0={0, 0, 6, 6, 12},
    slope={0, 2, 0, 2, 0}) "The reference"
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
    y0={0},
    tol=0.03,
    active=time > 5.1 + 0.03) "Closed form of trackingError"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal timeLagCheck(
    actual=dut.timeLag,
    y0={0},
    tol=0.03,
    active=time > 5.1 + 0.03) "Closed form of timeLag"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal endOvershootCheck(
    actual=dut.endOvershoot,
    y0={0.4},
    tol=0.03,
    active=time > 5.1 + 0.03) "Closed form of endOvershoot"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal endSettlingTimeCheck(
    actual=dut.endSettlingTime,
    y0={0.9},
    tol=0.03,
    active=time > 5.1 + 0.03) "Closed form of endSettlingTime"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckInteger nMovementsCheck(
    actual=dut.nMovements,
    t={0, 1, 5},
    expected={0, 1, 2}) "Output nMovements"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckBoolean isMovingCheck(
    actual=dut.isMoving,
    t={0, 1, 4, 5},
    expected={false, true, false, true}) "Output isMoving"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckBoolean endActiveCheck(
    actual=dut.endActive,
    t={0, 4, 5},
    expected={false, true, false}) "Output endActive"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckBoolean cutShortCheck(
    actual=dut.cutShort,
    t={0, 5},
    expected={false, true}) "Output cutShort"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Boolean passed = trackingErrorCheck.passed and timeLagCheck.passed and endOvershootCheck.passed and endSettlingTimeCheck.passed and nMovementsCheck.passed and isMovingCheck.passed and endActiveCheck.passed and cutShortCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The next movement starts 1 s after the first has ended.</p>
<p>MC/DC role: pairs with <code>Base</code> for the end of the window: the metrics of the movement start again, those of the end point hold until the next end</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.cut-short/definition",
      "control-tracking-response.end-active/definition",
      "control-tracking-response.end-overshoot/definition",
      "control-tracking-response.end-settling-time/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.time-lag/definition",
      "control-tracking-response.tracking-error/definition"}));
end CutShort;
