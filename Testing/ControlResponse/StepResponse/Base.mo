within Testing.ControlResponse.StepResponse;
model Base "Every metric of an oscillating response"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.2, 2, 2.4, 3.2, 3.6, 4},
    y0={0, 0, -0.2, 1, 1.4, 0.8, 1.1, 1},
    slope={0, -1, 1.5, 1, -0.75, 0.75, -0.25, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The stepping signal"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponse dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    T_window=4,
    band=0.05) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal y0Check(
    actual=dut.y0,
    y0={0},
    tol=0.02,
    active=time > 5.02) "Closed form of y0"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal yInfCheck(
    actual=dut.yInf,
    y0={1},
    tol=0.02,
    active=time > 5.02) "Closed form of yInf"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal deltaYCheck(
    actual=dut.deltaY,
    y0={1},
    tol=0.02,
    active=time > 5.02) "Closed form of deltaY"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal overshootCheck(
    actual=dut.overshoot,
    y0={0.4},
    tol=0.02,
    active=time > 5.02) "Closed form of overshoot"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal undershootCheck(
    actual=dut.undershoot,
    y0={0.2},
    tol=0.02,
    active=time > 5.02) "Closed form of undershoot"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal tPeakCheck(
    actual=dut.tPeak,
    y0={2.4},
    tol=0.02,
    active=time > 5.02) "Closed form of tPeak"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckReal tLevel1Check(
    actual=dut.tLevel1,
    y0={1.4},
    tol=0.02,
    active=time > 5.02) "Closed form of tLevel1"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckReal tHalfCheck(
    actual=dut.tHalf,
    y0={1.666667},
    tol=0.02,
    active=time > 5.02) "Closed form of tHalf"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckReal tLevel2Check(
    actual=dut.tLevel2,
    y0={1.933333},
    tol=0.02,
    active=time > 5.02) "Closed form of tLevel2"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Testing.Utilities.CheckReal riseTimeCheck(
    actual=dut.riseTime,
    y0={0.533333},
    tol=0.02,
    active=time > 5.02) "Closed form of riseTime"
    annotation (Placement(transformation(extent={{40,-210},{60,-190}})));
  Testing.Utilities.CheckReal delayTimeCheck(
    actual=dut.delayTime,
    y0={0.666667},
    tol=0.02,
    active=time > 5.02) "Closed form of delayTime"
    annotation (Placement(transformation(extent={{40,-240},{60,-220}})));
  Testing.Utilities.CheckReal settlingTimeCheck(
    actual=dut.settlingTime,
    y0={2.8},
    tol=0.02,
    active=time > 5.02) "Closed form of settlingTime"
    annotation (Placement(transformation(extent={{40,-270},{60,-250}})));
  Testing.Utilities.CheckReal errorCheck(
    actual=dut.error,
    y0={0},
    tol=0.02,
    active=time > 5.02) "Closed form of error"
    annotation (Placement(transformation(extent={{40,-300},{60,-280}})));
  Testing.Utilities.CheckReal a1Check(
    actual=dut.a1,
    y0={0.4},
    tol=0.02,
    active=time > 5.02) "Closed form of a1"
    annotation (Placement(transformation(extent={{40,-330},{60,-310}})));
  Testing.Utilities.CheckReal a2Check(
    actual=dut.a2,
    y0={0.2},
    tol=0.02,
    active=time > 5.02) "Closed form of a2"
    annotation (Placement(transformation(extent={{40,-360},{60,-340}})));
  Testing.Utilities.CheckReal a3Check(
    actual=dut.a3,
    y0={0.1},
    tol=0.02,
    active=time > 5.02) "Closed form of a3"
    annotation (Placement(transformation(extent={{40,-390},{60,-370}})));
  Testing.Utilities.CheckReal zetaCheck(
    actual=dut.zeta,
    y0={0.2154537619662468},
    tol=0.02,
    active=time > 5.02) "Closed form of zeta"
    annotation (Placement(transformation(extent={{40,-420},{60,-400}})));
  Testing.Utilities.CheckReal decayRatioCheck(
    actual=dut.decayRatio,
    y0={0.25},
    tol=0.02,
    active=time > 5.02) "Closed form of decayRatio"
    annotation (Placement(transformation(extent={{40,-450},{60,-430}})));
  Testing.Utilities.CheckInteger nStepsCheck(
    actual=dut.nSteps,
    t={0, 1},
    expected={0, 1}) "Output nSteps"
    annotation (Placement(transformation(extent={{40,-480},{60,-460}})));
  Testing.Utilities.CheckInteger nExtremaCheck(
    actual=dut.nExtrema,
    t={0, 2.9, 3.5, 5},
    expected={0, 1, 2, 3}) "Output nExtrema"
    annotation (Placement(transformation(extent={{40,-510},{60,-490}})));
  Testing.Utilities.CheckBoolean activeCheck(
    actual=dut.active,
    t={0, 1, 5},
    expected={false, true, false}) "The window"
    annotation (Placement(transformation(extent={{40,-540},{60,-520}})));
  Testing.Utilities.CheckBoolean disturbanceCheck(
    actual=dut.disturbance,
    t={0},
    expected={false}) "Only r stepped"
    annotation (Placement(transformation(extent={{40,-570},{60,-550}})));
  Boolean passed = y0Check.passed and yInfCheck.passed and deltaYCheck.passed and overshootCheck.passed and undershootCheck.passed and tPeakCheck.passed and tLevel1Check.passed and tHalfCheck.passed and tLevel2Check.passed and riseTimeCheck.passed and delayTimeCheck.passed and settlingTimeCheck.passed and errorCheck.passed and a1Check.passed and a2Check.passed and a3Check.passed and zetaCheck.passed and decayRatioCheck.passed and nStepsCheck.passed and nExtremaCheck.passed and activeCheck.passed and disturbanceCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>Every metric of an oscillating response.</p>
<p>MC/DC role: all metrics in one window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-step-response.a1/definition",
      "signal-step-response.a2/definition",
      "signal-step-response.a3/definition",
      "signal-step-response.active/definition",
      "signal-step-response.decay-ratio/definition",
      "signal-step-response.delay-time/definition",
      "signal-step-response.delta-y/definition",
      "signal-step-response.disturbance/definition",
      "signal-step-response.error/definition",
      "signal-step-response.n-extrema/definition",
      "signal-step-response.n-steps/definition",
      "signal-step-response.overshoot/definition",
      "signal-step-response.rise-time/definition",
      "signal-step-response.settling-time/definition",
      "signal-step-response.t-half/definition",
      "signal-step-response.t-level1/definition",
      "signal-step-response.t-level2/definition",
      "signal-step-response.t-peak/definition",
      "signal-step-response.undershoot/definition",
      "signal-step-response.y-inf/definition",
      "signal-step-response.y0/definition",
      "signal-step-response.zeta/definition"}));
end Base;
